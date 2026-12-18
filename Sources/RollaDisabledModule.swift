import Foundation

/// SDK modules that can be disabled.
///
/// Pass values to `RollaConfiguration.disabledModules` 
/// to disable that module everywhere in the SDK UI.
public enum RollaDisabledModule: String {
    /// Live workout recording, and with it heart rate monitors and group
    /// activities. Workout history, manual entries and imported workouts stay.
    /// Together with `RollaDataSource.band` in `disabledDataSources` the SDK
    /// uses no Bluetooth, location or motion access.
    case activityTracking
    case bloodPressure
    case groupActivities
    case insights
    case leaderboards
    /// The SDK's own notifications: the inactivity reminder, the device
    /// battery warning, the access reminder and the missing background
    /// location alert. Disabled, the SDK asks for no notification permission
    /// and posts and schedules nothing. The Live Activity of a running
    /// workout is not a notification and stays.
    case notifications
    case nutrition
    case referrals
    case weight
}
