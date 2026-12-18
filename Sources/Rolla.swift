import UIKit
import Flutter

public final class Rolla {

    public let configuration: RollaConfiguration
    public weak var delegate: RollaDelegate?

    public var isPresenting: Bool {
        engineManager.isPresenting
    }

    private var flutterViewController: RollaFlutterViewController?
    private var pendingCloseReason: RollaCloseReason?
    private var engineManager: RollaEngineManager { RollaEngineManager.shared }

    /// With the `com.apple.developer.healthkit.background-delivery` entitlement,
    /// the latest instance also syncs Apple Health whenever iOS wakes the app in
    /// the background for new data, as
    /// ``syncHealthData(includeSamples:requestPermissions:completion:)`` does,
    /// with the result in ``RollaDelegate/rollaDidCompleteHealthDataSync(_:result:)``.
    /// Create the signed-in member's instance in
    /// `application(_:didFinishLaunchingWithOptions:)` so a wake that has to
    /// launch your app finds it.
    public init(configuration: RollaConfiguration) {
        self.configuration = configuration
        DispatchQueue.main.async { [weak self] in
            HealthBackgroundDelivery.shared.hostHandler = { done in
                guard let self else {
                    // This instance is gone: the wake goes to the running engine, if any,
                    // so a host that releases its instance still gets this sync.
                    let delivery = HealthBackgroundDelivery.shared
                    delivery.hostHandler = nil
                    if let engineHandler = delivery.engineHandler {
                        engineHandler(done)
                    } else {
                        done()
                    }
                    return
                }
                self.syncHealthData { _ in done() }
            }
            HealthBackgroundDelivery.shared.resume()
        }
    }

    public func show(from viewController: UIViewController, transition: RollaTransition = .default) {
        DispatchQueue.main.async {
            guard !self.engineManager.isPresenting else {
                self.delegate?.rollaDidFailWithError(self, error: .alreadyPresenting)
                return
            }

            guard Self.canPresent(from: viewController) else {
                self.delegate?.rollaDidFailWithError(self, error: .invalidPresentationContext)
                return
            }

            self.engineManager.setPresenting(true)

            self.prepareAndShow { [weak self] result in
                guard let self else { return }

                switch result {
                case .success(let vc):
                    // The configure round-trip can outlive the host's
                    // presentation context; a present UIKit refuses (detached,
                    // or already presenting) would strand the slot.
                    guard Self.canPresent(from: viewController) else {
                        self.cleanup()
                        self.delegate?.rollaDidFailWithError(self, error: .invalidPresentationContext)
                        return
                    }
                    self.engineManager.markPresentationLaunched()
                    vc.setupPresentation(transition: transition)
                    viewController.present(vc, animated: true)

                case .failure(let error):
                    self.cleanup()
                    self.delegate?.rollaDidFailWithError(self, error: error)
                }
            }
        }
    }

    /// Clear all persisted session data (tokens, auth metadata) from secure storage.
    ///
    /// Call this when your app logs out the user and you want the SDK to forget
    /// all credentials for that user. This does **not** dismiss the SDK UI or
    /// destroy the Flutter engine — it only purges stored tokens.
    ///
    /// The engine must be initialized (i.e. `show()` must have been called at
    /// least once) for the method channel to be available.
    public func clearSession(completion: ((Result<Void, RollaError>) -> Void)? = nil) {
        DispatchQueue.main.async {
            self.engineManager.clearSession { result in
                completion?(result)
            }
        }
    }

    /// Push fresh tokens to the SDK.
    ///
    /// Call this after receiving a ``RollaDelegate/rollaDidRequestTokenRefresh(_:)``
    /// callback, once your app has obtained new tokens from its own auth backend.
    ///
    /// - Parameters:
    ///   - token: The new access token.
    ///   - refreshToken: An optional new refresh token.
    ///   - expiresIn: Optional time interval in seconds until the new token expires.
    ///   - completion: Called when the SDK has accepted or rejected the token update.
    public func updateToken(
        token: String,
        refreshToken: String? = nil,
        expiresIn: TimeInterval? = nil,
        completion: ((Result<Void, RollaError>) -> Void)? = nil
    ) {
        DispatchQueue.main.async {
            self.engineManager.updateToken(
                token: token,
                refreshToken: refreshToken,
                expiresIn: expiresIn
            ) { result in
                completion?(result)
            }
        }
    }

    /// Start and configure the Flutter engine ahead of time, WITHOUT presenting
    /// any UI.
    ///
    /// This is an optional performance optimization. ``show(from:)``,
    /// ``openScreen(_:from:completion:)``, ``getBandBatteryLevel(completion:)``,
    /// ``getPairedBandInfo(completion:)``, and
    /// ``syncHealthData(includeSamples:completion:)`` all start the engine
    /// themselves on first use, so none of them require a prior warm-up — calling
    /// this simply moves that one-time start-up cost off the first call. A common
    /// pattern is to warm up right after login so the first ``show(from:)``
    /// presents instantly.
    ///
    /// A later ``show(from:)`` reuses the running engine and presents immediately.
    /// Safe to call repeatedly: a repeat call for the same user is a no-op that
    /// preserves the existing session.
    ///
    /// The warmed engine holds memory for the lifetime of the session; release it
    /// with ``destroyEngine()`` once you no longer need the SDK.
    ///
    /// - Parameter completion: Called when the engine is configured and ready,
    ///   or with an error if start-up failed.
    public func warmUpEngine(completion: ((Result<Void, RollaError>) -> Void)? = nil) {
        DispatchQueue.main.async {
            // Warm-up runs headless, so it must not wire up the onClose/onError
            // callbacks. Another Rolla instance may be presenting right now, and
            // those callbacks belong to it; show() wires them when this instance
            // presents. The host-EVENT callbacks are different: they are
            // engine-scoped, not presentation-scoped, so a headless warm-up
            // wires them when nothing is presented — events must flow without
            // the SDK UI ever opening. While another instance presents the UI
            // they stay with it (see wireHostEventCallbacks).
            self.wireHostEventCallbacks()
            self.engineManager.ensureConfigured(with: self.configuration) { result in
                completion?(result)
            }
        }
    }

    /// Read the connected Rolla band's current battery level.
    ///
    /// This is a **live BLE read from a Rolla band** — the user must have a Rolla
    /// band paired and reachable for a value to come back.
    ///
    /// Works on its own: the engine starts automatically on first use (no UI is
    /// shown) — a prior ``warmUpEngine(completion:)`` or ``show(from:)`` only
    /// removes the one-time start-up latency.
    ///
    /// The result is always a typed ``RollaBatteryResult``. Cases where no live
    /// value is available (no band paired, band not reachable, not a Rolla band,
    /// Bluetooth off or missing permission) resolve as `.success` with a
    /// non-`.available` status, never as a thrown error and never as a stale
    /// value reported as live. `.failure` is reserved for transport problems,
    /// such as the engine failing to start.
    ///
    /// - Parameter completion: Delivers the battery result on the main thread.
    public func getBandBatteryLevel(completion: @escaping (Result<RollaBatteryResult, RollaError>) -> Void) {
        DispatchQueue.main.async {
            // Headless read: don't wire presentation callbacks (see warmUpEngine).
            // Host-event callbacks are engine-scoped and wired here only when
            // nothing is presented; a presenter keeps them.
            self.wireHostEventCallbacks()
            //
            // Capture `self` STRONGLY through the configure round-trip. This is a
            // one-shot terminal completion and `engineManager` (a shared singleton)
            // never stores this Rolla instance, so there's no retain cycle — the
            // strong capture self-releases once the closure runs. A `[weak self]`
            // here would silently drop `completion` if the caller holds the Rolla
            // instance only for the duration of this call (as hosts typically do),
            // hanging an `await` forever and defeating the always-returns contract.
            self.engineManager.ensureConfigured(with: self.configuration) { configureResult in
                switch configureResult {
                case .success:
                    self.engineManager.getBandBatteryLevel(completion: completion)
                case .failure(let error):
                    completion(.failure(error))
                }
            }
        }
    }

    /// Answer "does this account currently have a Rolla band paired?" —
    /// with **zero Bluetooth**: no scan, no connect, no BLE permission; works
    /// with Bluetooth off.
    ///
    /// Works on its own: the engine starts automatically on first use (no UI is
    /// shown) — a prior ``warmUpEngine(completion:)`` or ``show(from:)`` only
    /// removes the one-time start-up latency.
    ///
    /// The result is always a typed ``RollaPairedBandResult``: `.bandPaired` with
    /// the band's MAC address (always present) plus the last cached
    /// battery/firmware/serial — each may be nil if the SDK hasn't read the band
    /// recently (for a live battery value use
    /// ``getBandBatteryLevel(completion:)``), `.noBandPaired` when the user's
    /// profile confirms no band, or `.unknown` when the state could not be
    /// determined (offline with no local record) — never a guess. `.failure` is
    /// reserved for transport problems, such as the engine failing to start.
    ///
    /// The lookup is network-first on purpose — the profile is the
    /// authoritative pairing record, so a band unpaired remotely from another
    /// device (which fires no event by design) is reported correctly; a local
    /// record only answers when the network can't.
    ///
    /// This is a pairing-state query, not a link-state one: live connect/
    /// disconnect transitions are reported by
    /// ``RollaDelegate/rollaDidConnectBand(_:band:)`` /
    /// ``RollaDelegate/rollaDidDisconnectBand(_:band:)`` instead.
    ///
    /// - Parameter completion: Delivers the paired-band result on the main thread.
    public func getPairedBandInfo(completion: @escaping (Result<RollaPairedBandResult, RollaError>) -> Void) {
        DispatchQueue.main.async {
            // Headless query: don't wire presentation callbacks (see warmUpEngine).
            // Host-event callbacks are engine-scoped and wired here only when
            // nothing is presented; a presenter keeps them.
            self.wireHostEventCallbacks()
            //
            // Capture `self` STRONGLY through the configure round-trip — a
            // `[weak self]` would silently drop `completion` and defeat the
            // always-returns contract. Full reasoning at
            // getBandBatteryLevel(completion:).
            self.engineManager.ensureConfigured(with: self.configuration) { configureResult in
                switch configureResult {
                case .success:
                    self.engineManager.getPairedBandInfo(completion: completion)
                case .failure(let error):
                    completion(.failure(error))
                }
            }
        }
    }

    /// Run a full sync of the user's primary health data source and upload
    /// anything new, WITHOUT showing any UI.
    ///
    /// Works on its own: the engine starts automatically on first use — a prior
    /// ``warmUpEngine(completion:)`` or ``show(from:)`` only removes the
    /// one-time start-up latency.
    ///
    /// The result is always a typed ``RollaSyncResult``. A sync that does nothing
    /// for an expected reason — no band paired, the band not reachable, a sync
    /// already running, a server-side source, or offline — resolves as `.success`
    /// with a `.skipped` outcome, never as a thrown error. `.failure` is reserved
    /// for transport problems, such as the engine failing to start.
    ///
    /// The same result is also delivered to
    /// ``RollaDelegate/rollaDidCompleteHealthDataSync(_:result:)`` once a sync
    /// reaches a terminal outcome.
    ///
    /// On a successful or partial sync, ``RollaSyncResult/syncedData``
    /// describes what was uploaded (the property documents the cases where it
    /// is nil, such as a sync that overlapped another one). A per-stream
    /// summary is always included in it;
    /// pass `includeSamples` `true` to also receive the raw sample arrays
    /// (``RollaSyncedHealthData/samples``). Samples are heavier — a band sync
    /// can be thousands of points — so they default to off.
    ///
    /// - Parameters:
    ///   - includeSamples: When `true`, also return the raw per-stream samples.
    ///     Defaults to `false` (summaries only).
    ///   - requestPermissions: When `true` and Apple Health is the primary
    ///     source but was never asked for read access, present Apple's sheet
    ///     first and sync once the member answers; without it that call ends as
    ///     skipped with `appleHealthPermissionRequired`. Defaults to `false`:
    ///     a sync started in the background cannot present the sheet.
    ///   - completion: Delivers the sync result on the main thread.
    public func syncHealthData(
        includeSamples: Bool = false,
        requestPermissions: Bool = false,
        completion: @escaping (Result<RollaSyncResult, RollaError>) -> Void
    ) {
        DispatchQueue.main.async {
            // Headless sync: don't wire presentation callbacks (see warmUpEngine).
            // Host-event callbacks are engine-scoped and wired here only when
            // nothing is presented; a presenter keeps them.
            self.wireHostEventCallbacks()
            //
            // Capture `self` STRONGLY through the configure round-trip — same
            // reasoning as getBandBatteryLevel(completion:). A `[weak self]` here
            // would silently drop `completion` (and the delegate callback) if
            // the caller holds the Rolla instance only for the duration of this
            // call, hanging an `await` forever and defeating the
            // always-returns contract.
            self.engineManager.ensureConfigured(with: self.configuration) { configureResult in
                switch configureResult {
                case .success:
                    self.engineManager.syncHealthData(
                        includeSamples: includeSamples,
                        requestPermissions: requestPermissions
                    ) { result in
                        if case .success(let syncResult) = result {
                            self.delegate?.rollaDidCompleteHealthDataSync(self, result: syncResult)
                        }
                        completion(result)
                    }
                case .failure(let error):
                    completion(.failure(error))
                }
            }
        }
    }

    // MARK: - Data sources

    /// Read the member's external data sources (Garmin, Oura, Apple Health),
    /// which one is primary, and where each one's historical import stands.
    ///
    /// Use it to build your own connections screen together with
    /// ``connectDataSource(_:setAsPrimary:completion:)`` and
    /// `RollaConfiguration.showDataSourceScreens` set to false. The engine
    /// starts on first use; no UI is shown.
    ///
    /// - Parameter completion: Delivers the status on the main thread. A read
    ///   the backend refused is a `.success` carrying
    ///   ``RollaDataSourcesStatus/error``; `.failure` means the engine did not start.
    public func getDataSources(completion: @escaping (Result<RollaDataSourcesStatus, RollaError>) -> Void) {
        runDataSourceCall("getDataSources", arguments: nil, parse: { RollaDataSourcesStatus.from($0) }, completion: completion)
    }

    /// Connect an external data source from your own UI: the provider's
    /// sign-in for Garmin and Oura (in-app when `oauthCallbackScheme` is
    /// set, else in the browser), the HealthKit permission sheet for Apple
    /// Health. The SDK registers the connection with the backend and, with
    /// `setAsPrimary`, makes it the member's primary source.
    ///
    /// Once connected, read ``getDataSources(completion:)``: a source whose
    /// ``RollaHistoricalImportInfo/state`` is `eligible` can be offered a
    /// historical import through ``startHistoricalImport(_:completion:)``.
    ///
    /// The result also goes to
    /// ``RollaDelegate/rollaDidFinishConnectingDataSource(_:result:)``. When
    /// the app is terminated while the Garmin or Oura sign-in is open, the
    /// completion never comes; the SDK finishes that connect when its engine
    /// next starts for the same member, within an hour, and reports it to the
    /// delegate only.
    ///
    /// - Parameters:
    ///   - source: The source. ``RollaDataSource/band`` is refused as
    ///     ``RollaDataSourceError/unsupportedSource``: pairing a Rolla band
    ///     stays in the SDK UI.
    ///   - setAsPrimary: Make it the primary source once connected. Default true.
    ///   - completion: Delivers the result on the main thread.
    public func connectDataSource(
        _ source: RollaDataSource,
        setAsPrimary: Bool = true,
        completion: @escaping (Result<RollaConnectResult, RollaError>) -> Void
    ) {
        runDataSourceCall(
            "connectDataSource",
            arguments: ["source": source.rawValue, "setAsPrimary": setAsPrimary],
            parse: { RollaConnectResult.from($0) },
            completion: completion
        )
    }

    /// Disconnect an external data source. When it was primary, the next
    /// connected external source becomes primary.
    public func disconnectDataSource(
        _ source: RollaDataSource,
        completion: @escaping (Result<RollaDataSourceActionResult, RollaError>) -> Void
    ) {
        runDataSourceCall(
            "disconnectDataSource",
            arguments: ["source": source.rawValue],
            parse: { RollaDataSourceActionResult.from($0) },
            completion: completion
        )
    }

    /// Make a connected source the member's primary source.
    public func setPrimaryDataSource(
        _ source: RollaDataSource,
        completion: @escaping (Result<RollaDataSourceActionResult, RollaError>) -> Void
    ) {
        runDataSourceCall(
            "setPrimaryDataSource",
            arguments: ["source": source.rawValue],
            parse: { RollaDataSourceActionResult.from($0) },
            completion: completion
        )
    }

    /// Start the historical import the backend offers for a connected source,
    /// after the member accepted your offer.
    ///
    /// Apple Health imports run on the device, in the foreground: keep your
    /// progress screen up until the terminal step. Each step goes to
    /// ``RollaDelegate/rollaDidUpdateHistoricalImport(_:progress:)``; the
    /// completion gets the terminal one. Garmin and Oura imports run on the
    /// server, so the completion gets ``RollaHistoricalImportPhase/cloudStarted``.
    ///
    /// Calling it while a run for the source is going joins that run. Calling
    /// it for a run the app was closed during continues it.
    public func startHistoricalImport(
        _ source: RollaDataSource,
        completion: @escaping (Result<RollaHistoricalImportProgress, RollaError>) -> Void
    ) {
        runDataSourceCall(
            "startHistoricalImport",
            arguments: ["source": source.rawValue],
            parse: { RollaHistoricalImportProgress.from($0) },
            completion: completion
        )
    }

    /// Decline the historical import offered for a source. It can be offered again.
    public func skipHistoricalImport(
        _ source: RollaDataSource,
        completion: @escaping (Result<RollaDataSourceActionResult, RollaError>) -> Void
    ) {
        runDataSourceCall(
            "skipHistoricalImport",
            arguments: ["source": source.rawValue],
            parse: { RollaDataSourceActionResult.from($0) },
            completion: completion
        )
    }

    /// Same engine path as ``syncHealthData(includeSamples:completion:)``:
    /// host events wired when nothing is presented, engine started headless,
    /// `self` held strongly through the round trip so the completion always runs.
    private func runDataSourceCall<T>(
        _ method: String,
        arguments: [String: Any]?,
        parse: @escaping (Any?) -> T?,
        completion: @escaping (Result<T, RollaError>) -> Void
    ) {
        DispatchQueue.main.async {
            self.wireHostEventCallbacks()
            self.engineManager.ensureConfigured(with: self.configuration) { configureResult in
                switch configureResult {
                case .success:
                    self.engineManager.invokeDataSourceMethod(method, arguments: arguments, parse: parse, completion: completion)
                case .failure(let error):
                    completion(.failure(error))
                }
            }
        }
    }

    /// Open a specific SDK screen (``RollaScreen``), presenting the SDK UI
    /// first when needed — an already-presented UI navigates in place.
    ///
    /// The opened screen is the root of the SDK UI: back returns the user to
    /// your app. Every outcome is a typed ``RollaOpenScreenStatus``, delivered
    /// on the main thread; presentation failures are also reported to
    /// ``RollaDelegate/rollaDidFailWithError(_:error:)``.
    ///
    /// Call ``warmUpEngine(completion:)`` before the first `openScreen`. A
    /// warm engine settles everything off screen and shows nothing unless the
    /// screen opened, whereas a cold engine must present first and lands on
    /// Home while it starts up. On a cold start, then, a status like
    /// ``RollaOpenScreenStatus/screenDisabled`` arrives with the SDK already
    /// open on Home; it describes what the user ended up seeing, not a no-op.
    ///
    /// - Parameters:
    ///   - screen: The SDK screen to open.
    ///   - viewController: The view controller to present the SDK UI from.
    ///   - transition: The presentation animation, same as
    ///     ``show(from:transition:)``. Ignored when already on screen.
    ///   - completion: Delivers the ``RollaOpenScreenStatus``.
    public func openScreen(
        _ screen: RollaScreen,
        from viewController: UIViewController,
        transition: RollaTransition = .default,
        completion: @escaping (RollaOpenScreenStatus) -> Void
    ) {
        open(RollaOpenTarget.screen(screen), from: viewController, transition: transition, completion: completion)
    }

    /// Open the review of one workout, presenting the SDK UI first when
    /// needed, exactly as ``openScreen(_:from:transition:completion:)`` does.
    /// The review is the root of the SDK UI: back returns the user to your app.
    ///
    /// The workout is looked up first, on the device and else on the backend.
    /// One that is not the user's, or cannot be loaded (offline and not on the
    /// device), resolves to ``RollaOpenScreenStatus/notFound`` and nothing is
    /// shown on a warm engine. Every other outcome is as for `openScreen`.
    ///
    /// - Parameters:
    ///   - activityId: The workout's backend id, as the Rolla API returns it.
    ///   - viewController: The view controller to present the SDK UI from.
    ///   - transition: The presentation animation. Ignored when already on screen.
    ///   - completion: Delivers the ``RollaOpenScreenStatus``.
    public func openActivityReview(
        activityId: String,
        from viewController: UIViewController,
        transition: RollaTransition = .default,
        completion: @escaping (RollaOpenScreenStatus) -> Void
    ) {
        open(RollaOpenTarget.activityReview(activityId), from: viewController, transition: transition, completion: completion)
    }

    /// Open the detail page of a health metric on `range`, presenting the SDK
    /// UI first when needed, exactly as
    /// ``openScreen(_:from:transition:completion:)`` does. The page is the root
    /// of the SDK UI: back returns the user to your app.
    ///
    /// - Parameters:
    ///   - metric: The metric to show.
    ///   - range: The period the page opens on; the user can switch it.
    ///   - viewController: The view controller to present the SDK UI from.
    ///   - transition: The presentation animation. Ignored when already on screen.
    ///   - completion: Delivers the ``RollaOpenScreenStatus``.
    public func openMetricDetail(
        _ metric: RollaMetric,
        range: RollaDetailRange = .day,
        from viewController: UIViewController,
        transition: RollaTransition = .default,
        completion: @escaping (RollaOpenScreenStatus) -> Void
    ) {
        open(RollaOpenTarget.metricDetail(metric, range: range), from: viewController, transition: transition, completion: completion)
    }

    /// Open the detail page of a score on `range`, presenting the SDK UI first
    /// when needed, exactly as ``openScreen(_:from:transition:completion:)``
    /// does. The page is the root of the SDK UI: back returns the user to your
    /// app.
    ///
    /// - Parameters:
    ///   - score: The score to show.
    ///   - range: The period the page opens on; the user can switch it.
    ///   - viewController: The view controller to present the SDK UI from.
    ///   - transition: The presentation animation. Ignored when already on screen.
    ///   - completion: Delivers the ``RollaOpenScreenStatus``.
    public func openScoreDetail(
        _ score: RollaScore,
        range: RollaDetailRange = .day,
        from viewController: UIViewController,
        transition: RollaTransition = .default,
        completion: @escaping (RollaOpenScreenStatus) -> Void
    ) {
        open(RollaOpenTarget.scoreDetail(score, range: range), from: viewController, transition: transition, completion: completion)
    }

    /// Shared body of the open entry points: `target` is the channel's
    /// `openScreen` argument map.
    private func open(
        _ target: [String: Any],
        from viewController: UIViewController,
        transition: RollaTransition,
        completion: @escaping (RollaOpenScreenStatus) -> Void
    ) {
        DispatchQueue.main.async {
            // SDK UI already on screen: navigate in place, keeping whichever
            // instance presented it in charge of the presentation callbacks —
            // this call owns only its completion. show() dispatches the
            // channel `initialize` in the same main-queue turn that sets
            // isPresenting, so the invoke below is sequenced behind it.
            if self.engineManager.isPresenting {
                self.engineManager.openScreen(target, completion: completion)
                return
            }

            guard Self.canPresent(from: viewController) else {
                self.delegate?.rollaDidFailWithError(self, error: .invalidPresentationContext)
                completion(.uiUnavailable)
                return
            }

            // Warm engine: navigate first, reveal second. The target screen
            // settles offscreen, so the host's presentation animation uncovers
            // the final screen — Flutter tickers don't advance while hidden,
            // so a post-present navigation would visibly replay its
            // transition — and a request that doesn't resolve as `.opened`
            // (e.g. screenDisabled) never flashes the SDK UI open.
            if self.engineManager.engine != nil {
                self.openScreenOnWarmEngine(target, from: viewController, transition: transition, completion: completion)
                return
            }

            // Cold engine: present first — the SDK's loader covers engine
            // start-up while the queued navigation settles behind it.
            self.engineManager.setPresenting(true)

            // Capture `self` STRONGLY through the presentation round-trip —
            // same reasoning as getBandBatteryLevel(completion:): a weak
            // capture would silently drop `completion` if the caller holds
            // the Rolla instance only for the duration of this call.
            self.prepareAndShow { result in
                switch result {
                case .success(let vc):
                    guard Self.canPresent(from: viewController) else {
                        self.cleanup()
                        self.delegate?.rollaDidFailWithError(self, error: .invalidPresentationContext)
                        completion(.uiUnavailable)
                        return
                    }
                    self.engineManager.markPresentationLaunched()
                    vc.setupPresentation(transition: transition)
                    viewController.present(vc, animated: true)
                    // Invoked only now, after configure's `initialize` has
                    // been dispatched AND answered — the Dart side queues the
                    // navigation until its home widget settles.
                    self.engineManager.openScreen(target, completion: completion)

                case .failure(let error):
                    self.cleanup()
                    // Presentation failures surface through the delegate
                    // exactly as a failed show() would report them; the
                    // completion additionally carries the typed status.
                    self.delegate?.rollaDidFailWithError(self, error: error)
                    if case .invalidPresentationContext = error {
                        completion(.uiUnavailable)
                    } else {
                        completion(.unknownError)
                    }
                }
            }
        }
    }

    /// Warm-engine half of ``openScreen(_:from:transition:completion:)``:
    /// configure, navigate over the channel, and present only when the
    /// navigation resolved as ``RollaOpenScreenStatus/opened`` — any other
    /// status completes without the SDK UI ever appearing.
    private func openScreenOnWarmEngine(
        _ target: [String: Any],
        from viewController: UIViewController,
        transition: RollaTransition,
        completion: @escaping (RollaOpenScreenStatus) -> Void
    ) {
        // Reserve the presentation slot up front, exactly like show(), so a
        // concurrent show()/openScreen() can't start a second presentation
        // while this one is in flight. Every non-presenting exit releases it.
        engineManager.setPresenting(true)

        // Engine-scoped host events must flow regardless of presentation —
        // same discipline as the headless APIs (see warmUpEngine). They and
        // the token callbacks are claimed now rather than in setupCallbacks()
        // after the open: this instance holds the presenting slot, so no
        // headless call from another instance rewires them from here on, and
        // an event, a rotation or a failed refresh during the
        // configure/navigate round-trip must reach ITS delegate — not the
        // instance that wired them last, which may be a throwaway warm-up
        // instance with none (a rotated refresh token is single-use, so a
        // delivery to nobody loses it for good).
        wireHostEventCallbacks(presenting: true)

        // `self` is captured strongly through the round-trips — same
        // reasoning as getBandBatteryLevel(completion:).
        engineManager.ensureConfigured(with: configuration) { configureResult in
            switch configureResult {
            case .failure(let error):
                self.engineManager.releasePresentation()
                self.delegate?.rollaDidFailWithError(self, error: error)
                completion(.unknownError)

            case .success:
                // Sequenced behind configure's `initialize` — the Dart side
                // queues the navigation until its home widget settles.
                self.engineManager.openScreen(target) { status in
                    guard status == .opened else {
                        self.engineManager.releasePresentation()
                        completion(status)
                        return
                    }

                    guard let engine = self.engineManager.engine else {
                        self.engineManager.releasePresentation()
                        self.delegate?.rollaDidFailWithError(self, error: .engineFailedToStart)
                        completion(.unknownError)
                        return
                    }

                    // The async round-trips above can outlive the host's
                    // presentation context — re-validate before presenting,
                    // like show() does at call time. A present UIKit refuses
                    // (detached, or already presenting) no-ops silently and
                    // would strand the slot.
                    guard Self.canPresent(from: viewController) else {
                        self.engineManager.releasePresentation()
                        self.delegate?.rollaDidFailWithError(self, error: .invalidPresentationContext)
                        completion(.uiUnavailable)
                        return
                    }

                    self.setupCallbacks()
                    let vc = self.makePresentableViewController(engine: engine)
                    self.engineManager.markPresentationLaunched()
                    vc.setupPresentation(transition: transition)
                    viewController.present(vc, animated: true)
                    completion(.opened)
                }
            }
        }
    }

    /// Destroy the Flutter engine and free its resources from memory.
    ///
    /// Call this when the host app wants to reclaim the memory used by the
    /// Flutter engine. Unlike ``dismiss()``, which keeps the engine alive for
    /// fast re-presentation, this method fully tears it down.
    ///
    /// The next call to ``show(from:)`` or ``warmUpEngine(completion:)`` will
    /// create a fresh engine automatically.
    public static func destroyEngine() {
        RollaEngineManager.shared.destroy()
    }

    public func dismiss() {
        DispatchQueue.main.async {
            guard self.engineManager.isPresenting, let vc = self.flutterViewController else { return }
            if self.pendingCloseReason == nil {
                self.pendingCloseReason = .programmatic
            }
            vc.dismiss(animated: true)
        }
    }

    private func prepareAndShow(completion: @escaping (Result<RollaFlutterViewController, RollaError>) -> Void) {
        do {
            try engineManager.initialize()
        } catch let error as RollaError {
            completion(.failure(error))
            return
        } catch {
            completion(.failure(.unknown))
            return
        }

        guard let engine = engineManager.engine else {
            completion(.failure(.engineFailedToStart))
            return
        }

        setupCallbacks()

        engineManager.configure(with: configuration, isModal: true, showBackButton: true) { [weak self] result in
            guard let self else { return }

            switch result {
            case .success:
                completion(.success(self.makePresentableViewController(engine: engine)))

            case .failure(let error):
                completion(.failure(error))
            }
        }
    }

    /// Create the SDK's Flutter view controller, wire its dismiss handling to
    /// this instance, and remember it for ``dismiss()``.
    private func makePresentableViewController(engine: FlutterEngine) -> RollaFlutterViewController {
        let vc = RollaFlutterViewController(engine: engine, nibName: nil, bundle: nil)
        vc.onDismiss = { [weak self] reason in
            // The presenter can be gone by now (destroyEngine() under a
            // presented UI releases the closures that kept it alive); the
            // slot is still released exactly as cleanup() would, or every
            // later caller would find the UI "presented" and wire nothing.
            guard let self else {
                RollaEngineManager.shared.releasePresentation()
                return
            }
            let finalReason = self.pendingCloseReason ?? reason
            self.cleanup()
            self.delegate?.rollaDidClose(self, reason: finalReason)
        }
        flutterViewController = vc
        return vc
    }

    /// Wire the engine-scoped closures — the twelve host events and the token
    /// pair — to THIS instance's delegate. Unlike the presentation callbacks
    /// (wired in ``setupCallbacks()``, cleared in ``cleanup()`` on dismiss),
    /// all fourteen survive a dismiss and are cleared only by
    /// ``destroyEngine()``: a late `uploaded` activity phase must still reach
    /// the host, a host that only ever runs headless calls still gets events,
    /// and a headless call can rotate or lose the session with no UI shown.
    ///
    /// Ownership is presenter-first. While the SDK UI is presented, or being
    /// opened, the closures belong to the presenting instance, and a headless call from
    /// another instance — typically a throwaway with no delegate — wires
    /// nothing, so it cannot swallow the open UI's events. Should that
    /// reservation end without presenting, the caller turned away takes the
    /// closures then (``RollaEngineManager/releasePresentation()``). A refresh token is
    /// single-use, so a rotation delivered to an instance without a delegate
    /// would leave the host holding a dead pair. With nothing presented the
    /// most recent caller takes all fourteen. ``setupCallbacks()`` and the
    /// warm ``openScreen(_:from:transition:completion:)`` path pass
    /// `presenting: true`; every headless entry point keeps the default.
    ///
    /// - Parameter presenting: `true` when this instance is presenting (or
    ///   about to present) the SDK UI and so takes the closures even though
    ///   ``RollaEngineManager/isPresenting`` is already set.
    ///
    /// `self` is captured strongly on purpose: hosts often create a Rolla
    /// instance per call and drop it; a weak capture would silently end event
    /// delivery the moment that instance deallocates. The engine manager is a
    /// singleton and `Rolla` holds no strong reference back to it, so this is
    /// a cycle-free lifetime extension until destroy/rewire. The delegate
    /// property itself stays weak — the host controls its listener's lifetime.
    private func wireHostEventCallbacks(presenting: Bool = false) {
        guard presenting || !engineManager.isPresenting else {
            // Turned away while another instance holds the presentation slot.
            // Only a reservation still in flight can end without presenting,
            // so only then is this caller recorded as the hand-back that runs
            // if it does; once the UI is on screen the presenter keeps the
            // closures through the dismiss and nothing is retained for
            // nothing. `self` is captured strongly for the same reason the
            // closures capture it.
            if !engineManager.presentationLaunched {
                engineManager.deferredHostEventWiring = { self.wireHostEventCallbacks() }
            }
            return
        }

        engineManager.onActivityCompleted = { activity in
            self.delegate?.rollaDidCompleteActivity(self, activity: activity)
        }

        engineManager.onActivityStarted = { activity in
            self.delegate?.rollaDidStartActivity(self, activity: activity)
        }

        engineManager.onActivityRemoved = { activity in
            self.delegate?.rollaDidRemoveActivity(self, activity: activity)
        }

        engineManager.onUiSyncCompleted = { result in
            self.delegate?.rollaDidCompleteUISync(self, result: result)
        }

        engineManager.onBandPaired = { band in
            self.delegate?.rollaDidPairBand(self, band: band)
        }

        engineManager.onBandUnpaired = { band in
            self.delegate?.rollaDidUnpairBand(self, band: band)
        }

        engineManager.onBandConnected = { band in
            self.delegate?.rollaDidConnectBand(self, band: band)
        }

        engineManager.onBandDisconnected = { band in
            self.delegate?.rollaDidDisconnectBand(self, band: band)
        }

        engineManager.onPrimarySourceChanged = { change in
            self.delegate?.rollaDidChangePrimarySource(self, change: change)
        }

        engineManager.onGoalsChanged = { change in
            self.delegate?.rollaDidChangeGoals(self, change: change)
        }

        engineManager.onProfileUpdated = { update in
            self.delegate?.rollaDidUpdateProfile(self, update: update)
        }

        engineManager.onAccessChanged = { status in
            self.delegate?.rollaDidChangeAccess(self, status: status)
        }

        engineManager.onDataSourceConnectFinished = { result in
            self.delegate?.rollaDidFinishConnectingDataSource(self, result: result)
        }

        engineManager.onHistoricalImportProgress = { progress in
            self.delegate?.rollaDidUpdateHistoricalImport(self, progress: progress)
        }

        // A refresh token is single-use, so a rotation delivered to an
        // instance without a delegate leaves the host holding a dead pair —
        // the guard above keeps a presenter's pair from moving.
        // `onTokenExpired` answers whether a delegate was there to receive
        // the request; without one the Dart side fails fast instead of
        // waiting for an `updateToken` push that can never come.
        engineManager.onTokenRefreshed = { token, refreshToken, expiresIn in
            self.delegate?.rollaDidRefreshToken(
                self, token: token, refreshToken: refreshToken, expiresIn: expiresIn
            )
        }

        engineManager.onTokenExpired = {
            guard let delegate = self.delegate else { return false }
            delegate.rollaDidRequestTokenRefresh(self)
            return true
        }
    }

    private func setupCallbacks() {
        wireHostEventCallbacks(presenting: true)

        engineManager.onClose = { [weak self] reason in
            guard let self else { return }
            self.pendingCloseReason = .flutterRequested(reason: reason)
            self.dismiss()
        }

        engineManager.onError = { [weak self] code, message in
            guard let self else { return }
            self.delegate?.rollaDidFailWithError(self, error: .flutterError(code: code, message: message))
        }
    }

    /// Whether UIKit would actually present from [viewController]: it must be
    /// on screen and not already presenting something else — either way
    /// `present(_:animated:)` is a silent no-op that would strand the
    /// presentation slot.
    private static func canPresent(from viewController: UIViewController) -> Bool {
        viewController.viewIfLoaded?.window != nil && viewController.presentedViewController == nil
    }

    private func cleanup() {
        pendingCloseReason = nil
        flutterViewController = nil
        // Whether the UI ever launched, and so whether a turned-away caller
        // takes the closures now, is the engine manager's call.
        engineManager.releasePresentation()
    }
}
