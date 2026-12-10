import Domain
@testable import Features
import Foundation
import Persistence
import Testing

@MainActor
struct RootModelTests {
    @Test func loadsWeeklyDistance() async {
        let now = Date(timeIntervalSince1970: 1_000_000)
        let repo = InMemoryWorkoutRepository(workouts: [
            WorkoutSummary(startDate: now.addingTimeInterval(-60), distanceMeters: 750, poolLengthMeters: 25),
        ])
        let model = RootModel(workouts: repo)
        await model.load(now: now)
        #expect(model.weeklyDistanceMeters == 750)
    }
}
