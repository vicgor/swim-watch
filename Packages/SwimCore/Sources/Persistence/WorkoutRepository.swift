import Domain
import Foundation

/// Storage for finished workouts. Replace the in-memory implementation with SwiftData/SQLite.
public protocol WorkoutRepository: Sendable {
    func all() async -> [WorkoutSummary]
    func save(_ workout: WorkoutSummary) async
}

public actor InMemoryWorkoutRepository: WorkoutRepository {
    private var workouts: [WorkoutSummary]

    public init(workouts: [WorkoutSummary] = []) {
        self.workouts = workouts
    }

    public func all() async -> [WorkoutSummary] { workouts }

    public func save(_ workout: WorkoutSummary) async {
        workouts.append(workout)
    }
}
