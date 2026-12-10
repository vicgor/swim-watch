@testable import Domain
import Foundation
import Testing

struct WeeklyStatsTests {
    @Test func countsOnlyLastSevenDays() {
        let now = Date(timeIntervalSince1970: 1_000_000)
        let workouts = [
            WorkoutSummary(startDate: now.addingTimeInterval(-3600), distanceMeters: 1000, poolLengthMeters: 25),
            WorkoutSummary(startDate: now.addingTimeInterval(-8 * 86400), distanceMeters: 2000, poolLengthMeters: 25),
        ]
        #expect(WeeklyStats.distance(of: workouts, now: now) == 1000)
    }

    @Test func lengthsHandlesZeroPool() {
        let workout = WorkoutSummary(startDate: .now, distanceMeters: 100, poolLengthMeters: 0)
        #expect(workout.lengths == 0)
    }

    @Test func decodesFixture() throws {
        let url = try #require(Bundle.module.url(forResource: "Fixtures/workouts", withExtension: "json"))
        let decoder = JSONDecoder()
        decoder.dateDecodingStrategy = .iso8601
        let workouts = try decoder.decode([FixtureWorkout].self, from: Data(contentsOf: url))
        #expect(workouts.first?.distanceMeters == 1500)
    }
}

private struct FixtureWorkout: Decodable {
    var startDate: Date
    var distanceMeters: Int
    var poolLengthMeters: Int
}
