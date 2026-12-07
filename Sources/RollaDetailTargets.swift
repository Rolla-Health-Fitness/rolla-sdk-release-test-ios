import Foundation

/// Health metrics whose detail page a host app can open directly via
/// ``Rolla/openMetricDetail(_:range:from:transition:completion:)``.
public enum RollaMetric: String {
    /// Steps.
    case steps
    /// Active calories.
    case activeCalories
    /// Active Points.
    case activePoints
    /// Move hours: the hours of the day with enough movement.
    case moveHours
    /// Sleep duration.
    case sleep
    /// Resting heart rate.
    case restingHeartRate
    /// Overnight heart rate variability.
    case hrv
}

/// Scores whose detail page a host app can open directly via
/// ``Rolla/openScoreDetail(_:range:from:transition:completion:)``.
public enum RollaScore: String {
    /// The overall Health score.
    case health
    /// The Activity score.
    case activity
    /// The Readiness score.
    case readiness
    /// The steps score.
    case steps
    /// The move hours score.
    case moveHours
    /// The Active Points score.
    case activePoints
    /// The sleep score.
    case sleep
    /// The resting heart rate score.
    case restingHeartRate
    /// The heart rate variability score.
    case hrv
}

/// The period a metric or score detail page opens on. The user can switch it
/// on the page.
public enum RollaDetailRange: String {
    /// Today.
    case day
    /// The last 7 days, today included.
    case sevenDays
    /// The last 30 days, today included.
    case thirtyDays
    /// The last year, today included.
    case year
}

/// The `openScreen` method-channel argument map of each open entry point.
/// The Dart side reads `screen` first: a ``RollaScreen`` raw value, or one of
/// the entry points that carry an argument.
enum RollaOpenTarget {
    static func screen(_ screen: RollaScreen) -> [String: Any] {
        ["screen": screen.rawValue]
    }

    static func activityReview(_ activityId: String) -> [String: Any] {
        ["screen": "activityReview", "activityId": activityId]
    }

    static func metricDetail(_ metric: RollaMetric, range: RollaDetailRange) -> [String: Any] {
        ["screen": "metricDetail", "metric": metric.rawValue, "range": range.rawValue]
    }

    static func scoreDetail(_ score: RollaScore, range: RollaDetailRange) -> [String: Any] {
        ["screen": "scoreDetail", "score": score.rawValue, "range": range.rawValue]
    }
}
