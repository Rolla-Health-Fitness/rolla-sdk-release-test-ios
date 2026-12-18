import CoreLocation
import Foundation
import UIKit

final class LocationHostApiHandler: @unchecked Sendable {
    private let flutterApi: RollaBandGpsApi
    private let dependencies: LocationDependencies
    private var streamingTask: Task<Void, Never>?
    private let altitudeSource = WorkoutAltitudeSource()
    
    init(
        flutterApi: RollaBandGpsApi,
        dependencies: LocationDependencies
    ) {
        self.flutterApi = flutterApi
        self.dependencies = dependencies
    }
}

extension LocationHostApiHandler: LocationHostApi {
    func startLocationTracking(type: BandActivityType, completion: @escaping (Result<Void, any Error>) -> Void) {

        let completionResolver = CompletionResolver(completion)
        // Queued here, in call order, rather than from the Task below: a stop
        // that overtook a start would leave the altimeter running.
        altitudeSource.start()

        Task {
            do {
                let locationActivityType = convertToLocationActivityType(type)
                try await dependencies.locationTrackingUseCase.startLocationTracking(for: locationActivityType)
                
                let processedLocationStream = await dependencies.locationTrackingUseCase.getLocationStream()
                
                await startLocationStreaming(processedLocationStream)
                
                await MainActor.run {
                    completionResolver.resolve(.success(()))
                }
            } catch {
                altitudeSource.stop()
                await MainActor.run {
                    completionResolver.resolve(.failure(error))
                }
            }
        }
    }
    
    func stopLocationTracking(completion: @escaping (Result<Void, Error>) -> Void) {
        let completionResolver = CompletionResolver(completion)
        altitudeSource.stop()
        
        Task {
            await dependencies.locationTrackingUseCase.stopLocationTracking()
            await stopLocationStreaming()
            
            await MainActor.run {
                completionResolver.resolve(.success(()))
            }
        }
    }
    
    func requestAlwaysLocationPermission(completion: @escaping (Result<Void, any Error>) -> Void) {
        let completionResolver = CompletionResolver(completion)

        Task {
            do {
                try await dependencies.locationPermissionUseCase.requestAlwaysLocationPermission()

                await MainActor.run {
                    completionResolver.resolve(.success(()))
                }
            } catch {
                await MainActor.run {
                    completionResolver.resolve(.failure(error))
                }
            }
        }
    }
    
    func isLocationServiceEnabled(completion: @escaping (Result<Bool, any Error>) -> Void) {
        // locationServicesEnabled() blocks, so it is read off the main thread.
        DispatchQueue.global(qos: .userInitiated).async {
            let enabled = CLLocationManager.locationServicesEnabled()
            DispatchQueue.main.async { completion(.success(enabled)) }
        }
    }

    func openLocationSettings() throws {
        // iOS has no public link to the Location Services page; the app's own
        // settings page is the closest one.
        Task { @MainActor in
            if let url = URL(string: UIApplication.openSettingsURLString) {
                UIApplication.shared.open(url)
            }
        }
    }

    func getDisplayLocationFix(completion: @escaping (Result<GpsData?, any Error>) -> Void) {
        DisplayLocationFix.request { location in
            let gpsData = location.map {
                GpsData(
                    latitude: $0.coordinate.latitude,
                    longitude: $0.coordinate.longitude,
                    altitude: nil,
                    timestamp: Int64($0.timestamp.timeIntervalSince1970),
                    isSegmentStart: false
                )
            }
            completion(.success(gpsData))
        }
    }

    private func startLocationStreaming(_ locationStream: AsyncStream<LocationData>) async {
        streamingTask = Task {
            do {
                for await locationData in locationStream {
                    try Task.checkCancellation()

                    if locationData.isStationary {
                        let timestamp = Int64(locationData.timestamp.timeIntervalSince1970)
                        await MainActor.run {
                            flutterApi.onGpsStationary(timestamp: timestamp) { _ in }
                        }
                        continue
                    }

                    let gpsData = GpsData(
                        latitude: locationData.coordinate.latitude,
                        longitude: locationData.coordinate.longitude,
                        altitude: altitudeSource.altitude(
                            gpsAltitude: locationData.altitude,
                            verticalAccuracy: locationData.verticalAccuracy
                        ),
                        timestamp: Int64(locationData.timestamp.timeIntervalSince1970),
                        isSegmentStart: locationData.isSegmentStart
                    )
                    
                    await MainActor.run {
                        flutterApi.onGpsDataReceived(data: gpsData) { _ in }
                    }
                }
            } catch { }
        }
    }
    
    private func stopLocationStreaming() async {
        streamingTask?.cancel()
        streamingTask = nil
    }

    private func convertToLocationActivityType(_ bandType: BandActivityType) -> LocationActivityType {
        switch bandType {
        case .walk:
            return .walk
        case .run:
            return .run
        case .cycling:
            return .cycling
        case .hiking:
            return .hiking
        default:
            return .other
        }
    }
}

/// One coarse fix for display only, never for the recorded route: the cached
/// fix when at most 15 minutes old, else one fix within 5 seconds, else nil.
/// Never asks for permission. Completes on the main thread.
private final class DisplayLocationFix: NSObject, CLLocationManagerDelegate {
    private static let maxAge: TimeInterval = 15 * 60
    private static let timeout: TimeInterval = 5

    private let manager = CLLocationManager()
    private var completion: ((CLLocation?) -> Void)?
    /// Holds the request alive until it completes; the manager does not retain its delegate.
    private var retainedSelf: DisplayLocationFix?

    private init(completion: @escaping (CLLocation?) -> Void) {
        self.completion = completion
    }

    static func request(completion: @escaping (CLLocation?) -> Void) {
        // locationServicesEnabled() blocks, so it is read off the main thread.
        DispatchQueue.global(qos: .userInitiated).async {
            let servicesEnabled = CLLocationManager.locationServicesEnabled()
            DispatchQueue.main.async {
                guard servicesEnabled else {
                    completion(nil)
                    return
                }
                DisplayLocationFix(completion: completion).start()
            }
        }
    }

    private func start() {
        switch manager.authorizationStatus {
        case .authorizedAlways, .authorizedWhenInUse:
            break
        default:
            finish(nil)
            return
        }
        if let cached = manager.location, (0...Self.maxAge).contains(-cached.timestamp.timeIntervalSinceNow) {
            finish(cached)
            return
        }
        retainedSelf = self
        manager.delegate = self
        manager.desiredAccuracy = kCLLocationAccuracyHundredMeters
        manager.requestLocation()
        DispatchQueue.main.asyncAfter(deadline: .now() + Self.timeout) { [weak self] in
            self?.finish(nil)
        }
    }

    private func finish(_ location: CLLocation?) {
        guard let completion else { return }
        self.completion = nil
        manager.delegate = nil
        manager.stopUpdatingLocation()
        retainedSelf = nil
        completion(location)
    }

    func locationManager(_ manager: CLLocationManager, didUpdateLocations locations: [CLLocation]) {
        finish(locations.last)
    }

    func locationManager(_ manager: CLLocationManager, didFailWithError error: any Error) {
        finish(nil)
    }
}
