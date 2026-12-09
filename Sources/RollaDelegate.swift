import Foundation

public protocol RollaDelegate: AnyObject {
    func rollaDidClose(_ rolla: Rolla, reason: RollaCloseReason)
    func rollaDidFailWithError(_ rolla: Rolla, error: RollaError)

    /// Called when the SDK successfully refreshes tokens internally.
    ///
    /// Use this to sync your app's token storage with the SDK's refreshed tokens.
    ///
    /// - Parameters:
    ///   - rolla: The Rolla instance that refreshed the token.
    ///   - token: The new access token.
    ///   - refreshToken: The new refresh token, if provided.
    ///   - expiresIn: Time interval in seconds until the new access token expires, if known.
    func rollaDidRefreshToken(_ rolla: Rolla, token: String, refreshToken: String?, expiresIn: TimeInterval?)

    /// Called when the SDK's internal token refresh fails and the host app needs to provide new tokens.
    ///
    /// When this is called, the host app should obtain fresh tokens from its own auth backend
    /// and push them to the SDK via ``Rolla/updateToken(token:refreshToken:expiresIn:completion:)``.
    ///
    /// - Parameter rolla: The Rolla instance that needs fresh tokens.
    func rollaDidRequestTokenRefresh(_ rolla: Rolla)

    /// Called when a headless ``Rolla/syncHealthData(includeSamples:completion:)``
    /// reaches a terminal outcome.
    ///
    /// Delivers the same ``RollaSyncResult`` the `syncHealthData` completion
    /// handler receives, giving a host one central place to observe sync results
    /// — for example, to refresh its own UI. It fires only for a terminal
    /// outcome: transport failures (e.g. the engine could not start) come back
    /// through the completion handler as `.failure` and do not fire this method.
    ///
    /// - Parameters:
    ///   - rolla: The Rolla instance that ran the sync.
    ///   - result: The terminal sync result.
    func rollaDidCompleteHealthDataSync(_ rolla: Rolla, result: RollaSyncResult)

    /// Called when an activity completed inside the SDK UI reaches a lifecycle
    /// phase: `finished` (saved in-SDK — instant), then `uploaded` (confirmed
    /// by the backend) or `uploadFailed` (the upload gave up permanently).
    ///
    /// ``RollaCompletedActivity/source`` distinguishes live-tracked activities
    /// from manually logged ones. Key idempotency on `(activityId, phase)` —
    /// `uploaded`/`uploadFailed` can re-fire across retries. Distinct from
    /// ``rollaDidClose(_:reason:)``: it fires whether or not the user then
    /// closes the SDK UI, and `uploaded` can arrive after close (uploads
    /// finish in the background while the engine is alive).
    ///
    /// - Parameters:
    ///   - rolla: The Rolla instance delivering the event.
    ///   - activity: The activity payload, including its lifecycle phase.
    func rollaDidCompleteActivity(_ rolla: Rolla, activity: RollaCompletedActivity)

    /// Called when a live tracking session starts running inside the SDK — a
    /// fresh start or a crash-recovery resume
    /// (``RollaStartedActivity/origin`` says which; key on `activityId` to
    /// dedupe the crash-recovery re-fire). Manual activities never fire this
    /// (they enter the lifecycle at `finished`), and pausing/resuming inside a
    /// session fires nothing.
    ///
    /// Every started activity terminates in
    /// ``rollaDidCompleteActivity(_:activity:)`` (phase `finished`) or
    /// ``rollaDidRemoveActivity(_:activity:)`` — possibly in a **different app
    /// session** when the app dies in between. Two exceptions are cleaned up
    /// silently, without an event: a session abandoned mid-tracking for over
    /// a day, and an interrupted session neither resumed nor discarded before
    /// the user starts their next activity.
    ///
    /// - Parameters:
    ///   - rolla: The Rolla instance delivering the event.
    ///   - activity: The started activity (id, type, start time, origin).
    func rollaDidStartActivity(_ rolla: Rolla, activity: RollaStartedActivity)

    /// Called when an activity's record is removed without a kept result —
    /// ``RollaRemovedActivity/reason`` says why: `canceled` (a session that was
    /// never saved — discarded from the dashboard on stop or from the
    /// crash-recovery prompt; the commonly expected "activity canceled" case)
    /// or `deleted` (the user deleted a saved activity from the review screen,
    /// backend-confirmed).
    ///
    /// - Parameters:
    ///   - rolla: The Rolla instance delivering the event.
    ///   - activity: The removed activity (id, reason).
    func rollaDidRemoveActivity(_ rolla: Rolla, activity: RollaRemovedActivity)

    /// Called when a sync completes inside the SDK UI: the auto-sync on open,
    /// the sync on return from background while the SDK is showing, and the
    /// in-app manual refresh.
    ///
    /// Distinct from ``rollaDidCompleteHealthDataSync(_:result:)``, which fires only for
    /// host-initiated headless ``Rolla/syncHealthData(includeSamples:completion:)``
    /// calls — the payload type is shared so a host reads one result shape for
    /// both directions. On a successful or partial band / Apple Health /
    /// Health Connect UI sync, ``RollaSyncResult/syncedData`` carries the same
    /// per-stream summary breakdown as the headless result (samples are never
    /// included on UI syncs). It is `nil` when there is nothing attributable to report:
    /// failure and skipped events, Garmin/Oura content-only refreshes, syncs
    /// that recorded no data, and syncs that overlapped another sync
    /// (concurrent UI syncs or a concurrent headless sync) — never wrong or
    /// double-reported data.
    ///
    /// ``RollaSyncResult/streamResults`` and the outcome follow the same rules
    /// as the headless result, so a UI sync where a stream failed is reported
    /// as `.partial` while new data still reached the server (or `.failure`
    /// when none did), even while the SDK UI itself shows the sync as complete.
    ///
    /// - Parameters:
    ///   - rolla: The Rolla instance delivering the event.
    ///   - result: The terminal result of the UI sync.
    func rollaDidCompleteUISync(_ rolla: Rolla, result: RollaSyncResult)

    /// Called when the user pairs a band inside the SDK UI — the band is
    /// persisted locally and registered with the backend at this moment.
    /// Auto-reconnects and login restores do not fire this.
    ///
    /// - Parameters:
    ///   - rolla: The Rolla instance delivering the event.
    ///   - band: The paired band (name, MAC, device type, RSSI).
    func rollaDidPairBand(_ rolla: Rolla, band: RollaBandInfo)

    /// Called when the user unpairs the band inside the SDK UI (confirmed by
    /// the backend). A band unpaired remotely — from another device — is
    /// reconciled silently and does not fire this.
    ///
    /// - Parameters:
    ///   - rolla: The Rolla instance delivering the event.
    ///   - band: The unpaired band (MAC plus last cached battery/firmware/serial).
    func rollaDidUnpairBand(_ rolla: Rolla, band: RollaBandInfo)

    /// Called when the user's band establishes a live BLE link — the first
    /// connect of an engine session and every reconnect after a reported
    /// disconnect. Repeated "connected" updates fire it once, and a momentary
    /// drop that recovers inside the disconnect debounce fires nothing on
    /// either method.
    ///
    /// Delivery is engine-scoped, NOT an OS proximity push: nothing fires
    /// while the engine is cold. Link events are orthogonal to
    /// paired/unpaired — use ``Rolla/getPairedBandInfo(completion:)`` for the
    /// pairing state.
    ///
    /// - Parameters:
    ///   - rolla: The Rolla instance delivering the event.
    ///   - band: The band (MAC plus last cached battery/firmware/serial).
    func rollaDidConnectBand(_ rolla: Rolla, band: RollaBandInfo)

    /// Called when the user's band loses its live BLE link — debounced a few
    /// seconds so a momentary drop with an immediate reconnect reports
    /// nothing, and arriving only after the BLE supervision timeout, i.e.
    /// seconds after physical range loss. Not a proximity/geofencing signal.
    ///
    /// An unpair or logout drops the physical link too, so this event
    /// legitimately accompanies those flows. Nothing fires while the engine is
    /// cold — a disconnect that happens with the app terminated is never
    /// reported retroactively.
    ///
    /// - Parameters:
    ///   - rolla: The Rolla instance delivering the event.
    ///   - band: The band (MAC plus last cached battery/firmware/serial).
    func rollaDidDisconnectBand(_ rolla: Rolla, band: RollaBandInfo)

    /// Called when the SDK observes the user's primary data source change —
    /// committed inside the SDK UI, or discovered on a profile/connections
    /// refresh (changes made server-side or on another device surface on the
    /// next refresh, not instantly).
    ///
    /// - Parameters:
    ///   - rolla: The Rolla instance delivering the event.
    ///   - change: The previous and current primary source.
    func rollaDidChangePrimarySource(_ rolla: Rolla, change: RollaPrimarySourceChanged)

    /// Called when the user saves goal changes inside the SDK UI (each toggle
    /// backend-confirmed). One call per save, carrying both the toggled goals
    /// and the resulting enabled set.
    ///
    /// - Parameters:
    ///   - rolla: The Rolla instance delivering the event.
    ///   - change: The toggled goals and the enabled set after the save.
    func rollaDidChangeGoals(_ rolla: Rolla, change: RollaGoalsChanged)

    /// Called when the user updates profile data inside the SDK UI — a profile
    /// details edit, a weight log, or a blood-pressure log — with only the
    /// changed fields. See ``RollaProfileUpdated`` for the key vocabulary.
    ///
    /// - Parameters:
    ///   - rolla: The Rolla instance delivering the event.
    ///   - update: The sparse map of changed fields.
    func rollaDidUpdateProfile(_ rolla: Rolla, update: RollaProfileUpdated)

    /// Called with the user's access status when the SDK first loads it and on
    /// every change after, in order — a lock from a `403 access_required`
    /// refusal, the access end date or a status refresh, and an unlock after a
    /// redeemed code or a partner-side restore. The SDK never reports an
    /// unlock without a backend answer.
    ///
    /// A lock that lands while a workout is recording in the SDK UI is
    /// delivered once the workout is finished or discarded, so the user can
    /// complete it (a newer lock replaces the held one); an unlock is never
    /// held. Delivered for the engine's lifetime, UI shown or not, and
    /// presenter-first like every host event: while the SDK UI is shown, to
    /// the instance presenting it; otherwise to the instance that most
    /// recently called the SDK — so set the delegate on every instance that calls the SDK,
    /// or keep one instance: a status that reaches an instance without a
    /// delegate is not repeated. A headless
    /// ``Rolla/syncHealthData(includeSamples:completion:)`` that learns of a
    /// lock answers `skipped` with `accessRequired` — or `partial`, with the
    /// lock as its error, when data landed before the backend stated it
    /// mid-sync — and reports the lock here, possibly after its completion
    /// handler.
    ///
    /// A host that gates its own screens shows or lifts its lock from
    /// ``RollaAccessStatus/isLocked``; a host that presents the SDK can leave
    /// the lock to it — the SDK's own lock screen handles code entry, the help
    /// link and logout while locked. Partners whose gate is off hear one
    /// status with ``RollaAccessStatus/gateEnabled`` `false` per SDK session
    /// (each engine start or user switch), and again only when it changes.
    ///
    /// - Parameters:
    ///   - rolla: The Rolla instance delivering the event.
    ///   - status: The user's access status.
    func rollaDidChangeAccess(_ rolla: Rolla, status: RollaAccessStatus)

    /// Called when a ``Rolla/connectDataSource(_:setAsPrimary:completion:)``
    /// call finishes, with the same result its completion gets. Lets a screen
    /// other than the one that started the connect follow it.
    ///
    /// Also called once, when the engine next starts for the same member, for
    /// a Garmin or Oura connect whose app was terminated during the sign-in:
    /// the SDK reads the backend, applies `setAsPrimary` and reports
    /// `connected`, or `cancelled` when the source did not connect. Set the
    /// delegate before the engine starts to hear it.
    ///
    /// - Parameters:
    ///   - rolla: The Rolla instance delivering the event.
    ///   - result: How the connect ended.
    func rollaDidFinishConnectingDataSource(_ rolla: Rolla, result: RollaConnectResult)

    /// Called for every step of a historical import, whether your app or the
    /// SDK's own offer started it: the accepted window, each stage and window
    /// of an Apple Health import with an overall fraction, and the terminal
    /// step (completed, failed, skipped, or cloud started for Garmin and Oura).
    ///
    /// Apple Health imports run in the foreground, with the screen kept on;
    /// one the app is closed during continues on the next
    /// ``Rolla/startHistoricalImport(_:completion:)``.
    ///
    /// - Parameters:
    ///   - rolla: The Rolla instance delivering the event.
    ///   - progress: The step.
    func rollaDidUpdateHistoricalImport(_ rolla: Rolla, progress: RollaHistoricalImportProgress)
}

public extension RollaDelegate {
    func rollaDidClose(_ rolla: Rolla, reason: RollaCloseReason) {}
    func rollaDidFailWithError(_ rolla: Rolla, error: RollaError) {}
    func rollaDidRefreshToken(_ rolla: Rolla, token: String, refreshToken: String?, expiresIn: TimeInterval?) {}
    func rollaDidRequestTokenRefresh(_ rolla: Rolla) {}
    func rollaDidCompleteHealthDataSync(_ rolla: Rolla, result: RollaSyncResult) {}
    func rollaDidCompleteActivity(_ rolla: Rolla, activity: RollaCompletedActivity) {}
    func rollaDidStartActivity(_ rolla: Rolla, activity: RollaStartedActivity) {}
    func rollaDidRemoveActivity(_ rolla: Rolla, activity: RollaRemovedActivity) {}
    func rollaDidCompleteUISync(_ rolla: Rolla, result: RollaSyncResult) {}
    func rollaDidPairBand(_ rolla: Rolla, band: RollaBandInfo) {}
    func rollaDidUnpairBand(_ rolla: Rolla, band: RollaBandInfo) {}
    func rollaDidConnectBand(_ rolla: Rolla, band: RollaBandInfo) {}
    func rollaDidDisconnectBand(_ rolla: Rolla, band: RollaBandInfo) {}
    func rollaDidChangePrimarySource(_ rolla: Rolla, change: RollaPrimarySourceChanged) {}
    func rollaDidChangeGoals(_ rolla: Rolla, change: RollaGoalsChanged) {}
    func rollaDidUpdateProfile(_ rolla: Rolla, update: RollaProfileUpdated) {}
    func rollaDidChangeAccess(_ rolla: Rolla, status: RollaAccessStatus) {}
    func rollaDidFinishConnectingDataSource(_ rolla: Rolla, result: RollaConnectResult) {}
    func rollaDidUpdateHistoricalImport(_ rolla: Rolla, progress: RollaHistoricalImportProgress) {}
}
