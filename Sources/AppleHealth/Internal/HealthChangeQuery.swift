import HealthKit

/// A time span that holds added samples.
public struct AHChangeRange: Sendable, Equatable {
    public let start: Date
    public let end: Date
}

/// The samples of one type added or deleted since an anchor.
public struct AHChanges: Sendable {
    /// Archived `HKQueryAnchor`; nil when HealthKit gave none.
    public let anchor: Data?
    public let ranges: [AHChangeRange]
    /// Deleted samples carry no time, so only their presence is reported.
    public let hasDeletions: Bool
    public let hasMore: Bool
}

extension DataType {
    /// The sample type whose additions and deletions show that this type's data changed.
    /// Blood pressure is read through its correlation, but read access is granted on the
    /// systolic and diastolic quantities, and every reading has a systolic sample.
    var hkChangeTrackingType: HKSampleType? {
        switch self {
        case .bloodPressure:
            return HKQuantityType.quantityType(forIdentifier: .bloodPressureSystolic)
        default:
            return hkObjectType as? HKSampleType
        }
    }
}

/// Reads what changed in HealthKit with an anchored object query, so samples written for a
/// past time (another app syncing late, a deletion) are found whatever their dates.
struct HealthChangeQuery: Sendable {
    let healthStore: HKHealthStore

    /// Samples closer than this are reported as one range.
    private static let mergeGap: TimeInterval = 60 * 60

    /// Without an anchor, tracking starts now: the query reads only recent samples to reach
    /// the current anchor, and reports no changes.
    private static let bootstrapLookback: TimeInterval = 24 * 60 * 60

    func changes(for dataType: DataType, since anchorData: Data?, limit: Int) async throws -> AHChanges {
        guard let sampleType = dataType.hkChangeTrackingType else {
            throw AppleHealthError.unsupportedDataType(dataType)
        }
        // An anchor that no longer decodes starts tracking again rather than failing for good.
        let anchor = anchorData.flatMap {
            try? NSKeyedUnarchiver.unarchivedObject(ofClass: HKQueryAnchor.self, from: $0)
        }
        let bootstrap = anchor == nil
        let predicate = bootstrap
            ? HKQuery.predicateForSamples(withStart: Date().addingTimeInterval(-Self.bootstrapLookback), end: nil)
            : nil
        let queryLimit = bootstrap ? HKObjectQueryNoLimit : max(limit, 1)

        return try await withCheckedThrowingContinuation { continuation in
            let query = HKAnchoredObjectQuery(
                type: sampleType,
                predicate: predicate,
                anchor: anchor,
                limit: queryLimit
            ) { _, samples, deleted, newAnchor, error in
                if let error {
                    continuation.resume(throwing: AppleHealthError.queryFailed(error.localizedDescription))
                    return
                }
                let archived = newAnchor.flatMap {
                    try? NSKeyedArchiver.archivedData(withRootObject: $0, requiringSecureCoding: true)
                }
                if bootstrap {
                    continuation.resume(returning: AHChanges(anchor: archived, ranges: [], hasDeletions: false, hasMore: false))
                    return
                }
                let samples = samples ?? []
                let deleted = deleted ?? []
                continuation.resume(returning: AHChanges(
                    anchor: archived,
                    ranges: Self.mergedRanges(samples),
                    hasDeletions: !deleted.isEmpty,
                    hasMore: samples.count + deleted.count >= queryLimit
                ))
            }
            healthStore.execute(query)
        }
    }

    static func mergedRanges(_ samples: [HKSample]) -> [AHChangeRange] {
        let sorted = samples
            .map { AHChangeRange(start: $0.startDate, end: max($0.endDate, $0.startDate)) }
            .sorted { $0.start < $1.start }
        var merged: [AHChangeRange] = []
        for range in sorted {
            if let last = merged.last, range.start.timeIntervalSince(last.end) <= mergeGap {
                merged[merged.count - 1] = AHChangeRange(start: last.start, end: max(last.end, range.end))
            } else {
                merged.append(range)
            }
        }
        return merged
    }
}
