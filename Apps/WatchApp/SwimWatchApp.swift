import AppServices
import Features
import SwiftUI

@main
struct SwimWatchApp: App {
    @State private var model = RootModel(workouts: AppContainer.shared.workouts)

    var body: some Scene {
        let background = AppContainer.shared.background
        WindowGroup {
            RootView(model: model)
        }
        // The catch-all `.appRefresh` task is deprecated in the watchOS 27 SDK; every refresh
        // must be scheduled with an identifier (see RefreshID).
        .backgroundTask(.appRefresh(RefreshID.sync)) {
            await background.handleRefresh()
        }
    }
}
