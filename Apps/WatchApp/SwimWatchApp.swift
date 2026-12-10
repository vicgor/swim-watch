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
        .backgroundTask(.appRefresh(RefreshID.sync)) {
            await background.handleRefresh()
        }
        .backgroundTask(.appRefresh) { _ in
            // Unknown identifiers: just keep the refresh chain alive.
            await background.handleRefresh()
        }
    }
}
