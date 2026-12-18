import HealthKit
import UIKit

/// Has HealthKit wake the app when another app or a watch writes data, and hands each wake to
/// whoever runs the sync.
///
/// HealthKit only delivers to observer queries that exist when the app finishes launching, so
/// `resume()` runs on every launch and the on/off choice is kept in `UserDefaults`. Without the
/// `com.apple.developer.healthkit.background-delivery` entitlement HealthKit refuses the
/// delivery and nothing here ever fires in the background.
///
/// Main queue only.
final class HealthBackgroundDelivery {
    static let shared = HealthBackgroundDelivery()

    /// Syncs, then calls `done`.
    typealias Handler = (_ done: @escaping () -> Void) -> Void

    /// HealthKit stops delivering to an app that keeps its completion handlers, and iOS allows
    /// about 30 s per wake: a wake nobody answered by then is answered anyway. What it would
    /// have synced is read by the next sync.
    static let timeout: TimeInterval = 25

    /// One workout from a watch arrives as several types within moments; they share one sync.
    static let settle: TimeInterval = 2

    /// Every wake runs the whole sync, so the list only has to cover the moments worth a wake:
    /// the events a member waits for, and steps as the hourly one that carries heart rate, HRV
    /// and resting heart rate along. Each type files its own launch request, and iOS holds an
    /// app's launches back for 30 minutes once more than six are filed within half an hour.
    private static let observed: [(DataType, HKUpdateFrequency)] = [
        (.workout, .immediate),
        (.sleepAnalysis, .immediate),
        (.weight, .immediate),
        (.bloodPressure, .immediate),
        (.steps, .hourly),
    ]

    private static let enabledKey = "rolla_sdk.apple_health.background_delivery"

    /// A native host's sync, set by its latest `Rolla` before any engine runs. It wins over
    /// `engineHandler`.
    var hostHandler: Handler? { didSet { runIfIdle() } }

    /// The running engine's sync, set once its Dart side listens.
    var engineHandler: Handler? { didSet { runIfIdle() } }

    private let healthStore = HKHealthStore()
    private var queries: [HKObserverQuery] = []
    private var waiting: [Wake] = []
    private var running = false

    /// Starts the observers when delivery was on at the last launch.
    func resume() {
        if UserDefaults.standard.bool(forKey: Self.enabledKey) { start() }
    }

    func setEnabled(_ enabled: Bool) {
        UserDefaults.standard.set(enabled, forKey: Self.enabledKey)
        if enabled { start() } else { stop() }
    }

    private func start() {
        guard queries.isEmpty, HKHealthStore.isHealthDataAvailable() else { return }
        for (dataType, frequency) in Self.observed {
            guard let sampleType = dataType.hkChangeTrackingType else { continue }
            let query = HKObserverQuery(sampleType: sampleType, predicate: nil) { [weak self] _, completion, error in
                guard let self else {
                    completion()
                    return
                }
                DispatchQueue.main.async { error == nil ? self.changed(completion) : self.failed(completion) }
            }
            healthStore.execute(query)
            queries.append(query)
            healthStore.enableBackgroundDelivery(for: sampleType, frequency: frequency) { enabled, error in
                if !enabled {
                    NSLog("[RollaSync] Apple Health background delivery of \(dataType.rawValue) is off: \(error?.localizedDescription ?? "unknown")")
                }
            }
        }
    }

    private func stop() {
        stopQueries()
        healthStore.disableAllBackgroundDelivery { _, _ in }
    }

    private func stopQueries() {
        queries.forEach(healthStore.stop)
        queries = []
    }

    /// HealthKit ends a query it reports an error for, as it does for every observer started
    /// before the member answered the permission sheet. The observers are dropped so the next
    /// `resume()`, which follows that sheet, starts them again.
    private func failed(_ completion: HKObserverQueryCompletionHandler) {
        completion()
        stopQueries()
    }

    /// An observer fired. In the foreground the app's own sync reads the data, and a sync
    /// started here would run behind the screen the member is looking at.
    private func changed(_ completion: @escaping HKObserverQueryCompletionHandler) {
        guard UIApplication.shared.applicationState == .background else {
            completion()
            return
        }
        let wake = Wake(completion)
        waiting.append(wake)
        DispatchQueue.main.asyncAfter(deadline: .now() + Self.settle) { self.runIfIdle() }
        DispatchQueue.main.asyncAfter(deadline: .now() + Self.timeout) {
            self.waiting.removeAll { $0 === wake }
            wake.answer()
        }
    }

    /// Hands the waiting wakes to the handler as one sync. Wakes that arrive while it runs wait
    /// for the next one, so every wake is answered by a sync that started after it.
    private func runIfIdle() {
        guard !running, !waiting.isEmpty, let handler = hostHandler ?? engineHandler else { return }
        running = true
        let wakes = waiting
        waiting = []
        var finished = false
        let finish = {
            guard !finished else { return }
            finished = true
            wakes.forEach { $0.answer() }
            self.running = false
            self.runIfIdle()
        }
        handler { DispatchQueue.main.async(execute: finish) }
        DispatchQueue.main.asyncAfter(deadline: .now() + Self.timeout, execute: finish)
    }
}

/// One observer firing; HealthKit's completion handler is called exactly once.
private final class Wake {
    private var completion: HKObserverQueryCompletionHandler?

    init(_ completion: @escaping HKObserverQueryCompletionHandler) {
        self.completion = completion
    }

    func answer() {
        completion?()
        completion = nil
    }
}
