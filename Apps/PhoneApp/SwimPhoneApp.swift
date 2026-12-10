import Features
import Persistence
import SwiftUI

@main
struct SwimPhoneApp: App {
    @State private var model = RootModel(workouts: InMemoryWorkoutRepository())

    var body: some Scene {
        WindowGroup {
            NavigationStack {
                RootView(model: model)
                    .navigationTitle("SwimWatch")
            }
        }
    }
}
