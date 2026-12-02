import CoreMotion
import Foundation

/// The altitude a workout records with each GPS point, for one tracking session.
///
/// GPS altitude alone wanders by metres between fixes, which reads as climbing on
/// flat ground, so the barometer leads: its relative altitude, available at once
/// and precise for changes, anchored to the first GPS fix with a good vertical
/// accuracy. A session without a barometer, or whose barometer has given no
/// reading by that first good fix, uses GPS altitude with a good vertical
/// accuracy instead. Sources never mix once an altitude has been
/// recorded, since switching would read as a climb. A point without a
/// trustworthy altitude gets none.
///
/// The altimeter shares the Motion & Fitness permission the pedometer asks for.
/// It is only started once that is granted, so it never raises a prompt of its
/// own; without it the session uses GPS altitude.
final class WorkoutAltitudeSource: @unchecked Sendable {
    /// The worst vertical accuracy, in metres, an altitude may have to count.
    static let maxVerticalAccuracy: Double = 15

    private enum Mode {
        case relative
        case gps
        /// The altimeter failed after its altitudes were recorded: none for the
        /// rest of the session.
        case unavailable
    }

    private let altimeter = CMAltimeter()
    /// Runs every start, stop and altimeter call, and the altimeter's readings,
    /// in the order they were made.
    private let queue: OperationQueue = {
        let queue = OperationQueue()
        queue.maxConcurrentOperationCount = 1
        queue.name = "rolla.workout.altitude"
        return queue
    }()
    private let lock = NSLock()
    private var running = false
    private var mode: Mode = .gps
    private var barometerAltitude: Double?
    private var anchor: Double?
    private var recorded = false

    /// Starts the session's source; a no-op while one is running, so a repeated
    /// start of the same tracking session keeps its mode and anchor.
    func start() {
        queue.addOperation { [self] in
            guard !running else { return }
            running = true
            setMode(.gps)
            guard CMAltimeter.authorizationStatus() == .authorized,
                  CMAltimeter.isRelativeAltitudeAvailable() else { return }
            setMode(.relative)
            altimeter.startRelativeAltitudeUpdates(to: queue) { [weak self] data, error in
                self?.onReading(data?.relativeAltitude.doubleValue, failed: error != nil)
            }
        }
    }

    func stop() {
        queue.addOperation { [self] in
            stopAltimeter()
            running = false
            setMode(.gps)
        }
    }

    /// The altitude to record with a fix at `gpsAltitude` (vertical accuracy
    /// `verticalAccuracy`, negative when invalid), or nil when there is none to trust.
    func altitude(gpsAltitude: Double, verticalAccuracy: Double) -> Double? {
        let gps: Double? =
            verticalAccuracy > 0 && verticalAccuracy <= Self.maxVerticalAccuracy ? gpsAltitude : nil
        lock.lock()
        defer { lock.unlock() }
        let value: Double?
        switch mode {
        case .gps:
            value = gps
        case .unavailable:
            value = nil
        case .relative:
            if anchor == nil, let gps, let relative = barometerAltitude {
                anchor = gps - relative
            }
            let barometer: Double? = anchor.flatMap { a in barometerAltitude.map { a + $0 } }
            if barometer == nil, !recorded, gps != nil {
                // Nothing from the barometer by the first good fix: GPS it is.
                mode = .gps
                queue.addOperation { [self] in stopAltimeter() }
                value = gps
            } else {
                value = barometer
            }
        }
        if value != nil { recorded = true }
        return value
    }

    private func stopAltimeter() {
        altimeter.stopRelativeAltitudeUpdates()
    }

    private func setMode(_ newMode: Mode) {
        lock.lock()
        mode = newMode
        barometerAltitude = nil
        anchor = nil
        recorded = false
        lock.unlock()
    }

    private func onReading(_ value: Double?, failed: Bool) {
        lock.lock()
        defer { lock.unlock() }
        guard mode == .relative else { return }
        if failed {
            // The altimeter gave up (e.g. the permission was revoked). Before
            // anything was recorded GPS can take over; after, it would mix sources.
            stopAltimeter()
            mode = recorded ? .unavailable : .gps
            barometerAltitude = nil
            anchor = nil
            return
        }
        guard let value else { return }
        barometerAltitude = value
    }
}
