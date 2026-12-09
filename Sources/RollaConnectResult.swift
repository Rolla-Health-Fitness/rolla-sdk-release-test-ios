import Foundation

/// How a ``Rolla/connectDataSource(_:setAsPrimary:completion:)`` call ended.
public enum RollaConnectOutcome: String {
    /// The source is connected for this member.
    case connected
    /// The member closed the provider's sign-in or the permission sheet.
    case cancelled
    /// The connect failed; ``RollaConnectResult/error`` says why.
    case failed
    /// The provider's sign-in opened in the external browser (no
    /// `oauthCallbackScheme` configured). The connection completes there:
    /// read ``Rolla/getDataSources(completion:)`` when your app is back in front.
    case openedInBrowser
    case unknown
}

/// The answer of ``Rolla/connectDataSource(_:setAsPrimary:completion:)``, also
/// delivered to ``RollaDelegate/rollaDidFinishConnectingDataSource(_:result:)``.
public struct RollaConnectResult {
    public let source: RollaDataSource
    public let outcome: RollaConnectOutcome
    /// Set when ``outcome`` is ``RollaConnectOutcome/failed``.
    public let error: RollaDataSourceError?
    public let message: String?
    /// Whether the source is now the member's primary source.
    public let isPrimary: Bool
    /// Health Connect only: the connect succeeded but the exercise route
    /// permission was not granted, so workouts come without their routes.
    public let exerciseRoutePermissionMissing: Bool

    public var isConnected: Bool { outcome == .connected }

    static func from(_ response: Any?) -> RollaConnectResult? {
        guard let map = response as? [String: Any],
              let source = RollaDataSource(rawValue: map["source"] as? String ?? "") else { return nil }
        return RollaConnectResult(
            source: source,
            outcome: RollaConnectOutcome(rawValue: map["outcome"] as? String ?? "") ?? .unknown,
            error: RollaDataSourceError.from(map["error"]),
            message: map["message"] as? String,
            isPrimary: map["isPrimary"] as? Bool ?? false,
            exerciseRoutePermissionMissing: map["exerciseRoutePermissionMissing"] as? Bool ?? false
        )
    }
}
