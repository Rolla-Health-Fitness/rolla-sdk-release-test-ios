import Foundation

/// Why a data-source call or a historical import did not succeed.
///
/// Typed so your app can word each case its own way; the `message` next to it
/// is English diagnostic text, not copy for the member.
public enum RollaDataSourceError: String {
    /// The SDK has no session yet (no `configure` / `warmUpEngine` finished).
    case notInitialized
    /// The source cannot be driven from your UI (the Rolla band).
    case unsupportedSource
    /// The source is in `RollaConfiguration.disabledDataSources`.
    case sourceDisabled
    /// The source does not exist on this platform or device (Health Connect on
    /// iOS, Apple Health on Android, Health Connect not installed).
    case notAvailable
    /// The member did not grant the health permissions.
    case permissionDenied
    /// The provider (Garmin, Oura, Apple Health, Health Connect) reported an error.
    case providerError
    /// The backend refused the request as invalid.
    case invalidRequest
    /// No browser could open the provider's sign-in page.
    case browserUnavailable
    /// No connection to the Rolla backend.
    case network
    /// The Rolla backend failed.
    case server
    /// The member's access is locked (an access code is required).
    case accessRequired
    /// A connect, or an import for this source, is already running.
    case alreadyInProgress
    /// The source is not connected for this member.
    case notConnected
    /// No historical import is offered for this source right now.
    case importNotOffered
    /// The on-device import stopped before it finished.
    case importFailed
    /// Garmin or Oura cannot be connected for your app right now: your
    /// developer keys for the provider are missing, incomplete or refused.
    /// Fix the configuration; a retry by the member does not help until then.
    case providerCredentialsInvalid
    /// Anything else, including values a newer SDK sends that this wrapper does not know.
    case unknown

    static func from(_ raw: Any?) -> RollaDataSourceError? {
        guard let raw = raw as? String else { return nil }
        return RollaDataSourceError(rawValue: raw) ?? .unknown
    }
}

/// The answer of ``Rolla/disconnectDataSource(_:completion:)``,
/// ``Rolla/setPrimaryDataSource(_:completion:)`` and
/// ``Rolla/skipHistoricalImport(_:completion:)``.
public struct RollaDataSourceActionResult {
    public let succeeded: Bool
    /// Set when `succeeded` is false.
    public let error: RollaDataSourceError?
    public let message: String?

    static func from(_ response: Any?) -> RollaDataSourceActionResult {
        let map = response as? [String: Any] ?? [:]
        let succeeded = map["succeeded"] as? Bool ?? false
        return RollaDataSourceActionResult(
            succeeded: succeeded,
            error: RollaDataSourceError.from(map["error"]) ?? (succeeded ? nil : .unknown),
            message: map["message"] as? String
        )
    }
}

/// ISO 8601 parsing for the data-source payloads: the SDK sends UTC with
/// fractional seconds, whole seconds are accepted too.
enum RollaWireDate {
    private static let fractional: ISO8601DateFormatter = {
        let f = ISO8601DateFormatter()
        f.formatOptions = [.withInternetDateTime, .withFractionalSeconds]
        return f
    }()

    private static let plain: ISO8601DateFormatter = {
        let f = ISO8601DateFormatter()
        f.formatOptions = [.withInternetDateTime]
        return f
    }()

    static func parse(_ raw: Any?) -> Date? {
        guard let raw = raw as? String else { return nil }
        return fractional.date(from: raw) ?? plain.date(from: raw)
    }
}
