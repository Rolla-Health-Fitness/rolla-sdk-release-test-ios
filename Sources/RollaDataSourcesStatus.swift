import Foundation

/// Where a source's historical import stands on the backend.
public enum RollaHistoricalImportState: String {
    /// No import exists for this source and none can be offered.
    case notOffered
    /// An import can be offered: show your offer, then call
    /// ``Rolla/startHistoricalImport(_:completion:)`` or
    /// ``Rolla/skipHistoricalImport(_:completion:)``.
    case eligible
    /// Accepted and waiting to run.
    case queued
    /// Running. For Apple Health and Health Connect it runs in your app, in
    /// the foreground; call ``Rolla/startHistoricalImport(_:completion:)``
    /// again to continue a run the app was closed during.
    case running
    case completed
    /// Stopped with an error. It can be offered again: `canStart` is true and
    /// ``Rolla/startHistoricalImport(_:completion:)`` runs it again.
    case failed
    /// The member declined. It can be offered again.
    case skipped
    case unknown
}

/// A connected source's historical import.
public struct RollaHistoricalImportInfo {
    public let state: RollaHistoricalImportState
    /// The window the import covers or would cover.
    public let from: Date?
    public let to: Date?
    /// Whether ``Rolla/startHistoricalImport(_:completion:)`` would start or continue it.
    public let canStart: Bool
    /// The backend's error code for a failed import.
    public let errorCode: String?

    static func from(_ value: Any?) -> RollaHistoricalImportInfo? {
        guard let map = value as? [String: Any] else { return nil }
        return RollaHistoricalImportInfo(
            state: RollaHistoricalImportState(rawValue: map["state"] as? String ?? "") ?? .unknown,
            from: RollaWireDate.parse(map["from"]),
            to: RollaWireDate.parse(map["to"]),
            canStart: map["canStart"] as? Bool ?? false,
            errorCode: map["errorCode"] as? String
        )
    }
}

/// One external data source as the member's account sees it.
public struct RollaDataSourceInfo {
    public let source: RollaDataSource
    /// Whether you may offer it for a new connection: supported on this
    /// platform and not in `disabledDataSources`.
    public let isAvailable: Bool
    public let isConnected: Bool
    public let isPrimary: Bool
    public let connectedAt: Date?
    public let lastSyncAt: Date?
    /// Nil when the source is not connected or the backend reports no import.
    public let historicalImport: RollaHistoricalImportInfo?

    static func from(_ value: Any?) -> RollaDataSourceInfo? {
        guard let map = value as? [String: Any],
              let source = RollaDataSource(rawValue: map["source"] as? String ?? "") else { return nil }
        return RollaDataSourceInfo(
            source: source,
            isAvailable: map["isAvailable"] as? Bool ?? false,
            isConnected: map["isConnected"] as? Bool ?? false,
            isPrimary: map["isPrimary"] as? Bool ?? false,
            connectedAt: RollaWireDate.parse(map["connectedAt"]),
            lastSyncAt: RollaWireDate.parse(map["lastSyncAt"]),
            historicalImport: RollaHistoricalImportInfo.from(map["historicalImport"])
        )
    }
}

/// The answer of ``Rolla/getDataSources(completion:)``.
public struct RollaDataSourcesStatus {
    /// The member's primary source; ``RollaDataSource/band`` when it is the
    /// Rolla band, nil when there is none or the read failed.
    public let primarySource: RollaDataSource?
    /// Every external source you may offer or the member has connected, in
    /// the order the SDK's own picker uses.
    public let sources: [RollaDataSourceInfo]
    /// Set when the read failed; ``sources`` then lists the available
    /// sources with nothing connected, so a picker can still be drawn.
    public let error: RollaDataSourceError?
    public let message: String?

    public subscript(source: RollaDataSource) -> RollaDataSourceInfo? {
        sources.first { $0.source == source }
    }

    static func from(_ response: Any?) -> RollaDataSourcesStatus {
        let map = response as? [String: Any] ?? [:]
        return RollaDataSourcesStatus(
            primarySource: RollaDataSource(rawValue: map["primarySource"] as? String ?? ""),
            sources: (map["sources"] as? [Any] ?? []).compactMap(RollaDataSourceInfo.from),
            error: RollaDataSourceError.from(map["error"]),
            message: map["message"] as? String
        )
    }
}
