import AppServices
import Domain
import Observation
import Persistence
import SwiftUI

@MainActor
@Observable
public final class RootModel {
    public private(set) var weeklyDistanceMeters = 0
    private let workouts: any WorkoutRepository

    public init(workouts: any WorkoutRepository) {
        self.workouts = workouts
    }

    public func load(now: Date = .now) async {
        weeklyDistanceMeters = await WeeklyStats.distance(of: workouts.all(), now: now)
    }
}

public struct RootView: View {
    @State private var model: RootModel

    public init(model: RootModel) {
        _model = State(initialValue: model)
    }

    public var body: some View {
        VStack(spacing: 8) {
            Text("This week")
                .font(.headline)
            Text(Measurement(value: Double(model.weeklyDistanceMeters), unit: UnitLength.meters),
                 format: .measurement(width: .abbreviated))
                .font(.title2)
        }
        .task { await model.load() }
    }
}
