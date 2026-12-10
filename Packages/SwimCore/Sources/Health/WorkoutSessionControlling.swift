import Foundation

/// Abstraction over HKWorkoutSession so features stay testable on macOS.
public protocol WorkoutSessionControlling: Sendable {
    func start(poolLengthMeters: Int) async throws
    func end() async throws
}
