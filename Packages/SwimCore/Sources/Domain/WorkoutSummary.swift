import Foundation

/// Pure value type describing a finished workout. No Apple frameworks beyond Foundation.
public struct WorkoutSummary: Codable, Sendable, Equatable, Identifiable {
    public var id: UUID
    public var startDate: Date
    public var distanceMeters: Int
    public var poolLengthMeters: Int

    public init(id: UUID = UUID(), startDate: Date, distanceMeters: Int, poolLengthMeters: Int) {
        self.id = id
        self.startDate = startDate
        self.distanceMeters = distanceMeters
        self.poolLengthMeters = poolLengthMeters
    }

    public var lengths: Int {
        poolLengthMeters > 0 ? distanceMeters / poolLengthMeters : 0
    }
}

public enum WeeklyStats {
    /// Total distance of workouts that started within the 7 days before `now`.
    public static func distance(of workouts: [WorkoutSummary], now: Date) -> Int {
        let start = now.addingTimeInterval(-7 * 24 * 60 * 60)
        return workouts
            .filter { $0.startDate > start && $0.startDate <= now }
            .reduce(0) { $0 + $1.distanceMeters }
    }
}
