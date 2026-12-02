import Foundation

public struct LocationData: Sendable {
    public let coordinate: Coordinate
    public let altitude: Double
    public let horizontalAccuracy: Double
    public let verticalAccuracy: Double
    public let speed: Double
    public let course: Double
    public let timestamp: Date
    /// Output annotation set by the processor on the first emit after track
    /// continuity was lost (e.g. a dropped vehicle segment): this point starts
    /// a new route segment and must not be joined to the previous emit. Always
    /// `false` on raw fixes; not part of `==`, which compares the fix itself.
    public let isSegmentStart: Bool
    /// Output annotation set by the processor on an accurate fix that confirms
    /// the member is standing still. Such a fix is not a route point; it only
    /// tells the app a stop is real. Always `false` on raw fixes; not part of
    /// `==`.
    public let isStationary: Bool

    public init(
        coordinate: Coordinate,
        altitude: Double,
        horizontalAccuracy: Double,
        verticalAccuracy: Double,
        speed: Double,
        course: Double,
        timestamp: Date,
        isSegmentStart: Bool = false,
        isStationary: Bool = false
    ) {
        self.coordinate = coordinate
        self.altitude = altitude
        self.horizontalAccuracy = horizontalAccuracy
        self.verticalAccuracy = verticalAccuracy
        self.speed = speed
        self.course = course
        self.timestamp = timestamp
        self.isSegmentStart = isSegmentStart
        self.isStationary = isStationary
    }

    /// This fix marked as proof of a stop.
    var stationaryMarker: LocationData {
        LocationData(
            coordinate: coordinate, altitude: altitude, horizontalAccuracy: horizontalAccuracy,
            verticalAccuracy: verticalAccuracy, speed: speed, course: course, timestamp: timestamp,
            isStationary: true
        )
    }
}

extension LocationData: Equatable {
    private static let coordinateTolerance = 1e-9
    private static let scalarTolerance = 1e-6
    private static let timestampTolerance = 0.001

    public static func == (lhs: LocationData, rhs: LocationData) -> Bool {
        abs(lhs.coordinate.latitude - rhs.coordinate.latitude) < coordinateTolerance &&
        abs(lhs.coordinate.longitude - rhs.coordinate.longitude) < coordinateTolerance &&
        abs(lhs.altitude - rhs.altitude) < scalarTolerance &&
        abs(lhs.horizontalAccuracy - rhs.horizontalAccuracy) < scalarTolerance &&
        abs(lhs.verticalAccuracy - rhs.verticalAccuracy) < scalarTolerance &&
        abs(lhs.timestamp.timeIntervalSince(rhs.timestamp)) < timestampTolerance &&
        abs(lhs.speed - rhs.speed) < scalarTolerance &&
        abs(lhs.course - rhs.course) < scalarTolerance
    }

    private var isNullIsland: Bool {
        return coordinate.isNullIsland
    }
}
