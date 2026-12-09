import Foundation

/// One step of a historical import.
public enum RollaHistoricalImportPhase: String {
    /// The backend accepted the import; ``RollaHistoricalImportProgress/from``
    /// and `to` carry the window it accepted.
    case started
    /// Apple Health / Health Connect: reading and uploading; see ``RollaHistoricalImportProgress/stage``
    /// and ``RollaHistoricalImportProgress/fraction``.
    case running
    /// Every stage finished.
    case completed
    /// The import was refused or stopped; ``RollaHistoricalImportProgress/error`` says why.
    case failed
    /// The member declined the offer.
    case skipped
    /// Garmin / Oura: the backend started the import; it runs on the server
    /// and its state shows in ``Rolla/getDataSources(completion:)``.
    case cloudStarted
    case unknown

    /// Whether no further step follows for this run.
    public var isTerminal: Bool {
        switch self {
        case .started, .running: return false
        default: return true
        }
    }
}

/// The kind of data an on-device import is reading, in run order.
public enum RollaHistoricalImportStage: String {
    case heartRate
    case hrv
    case steps
    case sleep
    case weight
    case bloodPressure
    case workouts
    case unknown
}

/// A historical import step, the answer of
/// ``Rolla/startHistoricalImport(_:completion:)`` (the terminal step) and the
/// payload of ``RollaDelegate/rollaDidUpdateHistoricalImport(_:progress:)``
/// (every step).
public struct RollaHistoricalImportProgress {
    public let source: RollaDataSource
    public let phase: RollaHistoricalImportPhase
    /// The stage being read, while ``phase`` is ``RollaHistoricalImportPhase/running``
    /// (and where a failed run stopped).
    public let stage: RollaHistoricalImportStage?
    /// Zero-based index of ``stage`` out of ``stageCount``.
    public let stageIndex: Int?
    public let stageCount: Int?
    /// Overall progress from 0 to 1.
    public let fraction: Double
    /// The window being imported.
    public let from: Date?
    public let to: Date?
    /// Whether any data reached the backend (a failed run can still have imported some).
    public let anyDataImported: Bool
    public let error: RollaDataSourceError?
    public let message: String?

    static func from(_ response: Any?) -> RollaHistoricalImportProgress? {
        guard let map = response as? [String: Any],
              let source = RollaDataSource(rawValue: map["source"] as? String ?? "") else { return nil }
        return RollaHistoricalImportProgress(
            source: source,
            phase: RollaHistoricalImportPhase(rawValue: map["phase"] as? String ?? "") ?? .unknown,
            stage: (map["stage"] as? String).map { RollaHistoricalImportStage(rawValue: $0) ?? .unknown },
            stageIndex: map["stageIndex"] as? Int,
            stageCount: map["stageCount"] as? Int,
            fraction: (map["fraction"] as? NSNumber)?.doubleValue ?? 0,
            from: RollaWireDate.parse(map["from"]),
            to: RollaWireDate.parse(map["to"]),
            anyDataImported: map["anyDataImported"] as? Bool ?? false,
            error: RollaDataSourceError.from(map["error"]),
            message: map["message"] as? String
        )
    }
}
