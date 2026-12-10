import AppServices
import Foundation
import Persistence
import SharedSnapshot
import Sync
import WatchKit
import WidgetKit

/// Composition root for the watch app. Live implementations of platform services live here.
final class AppContainer: Sendable {
    static let shared = AppContainer()

    let workouts: any WorkoutRepository
    let background: BackgroundCoordinator

    private init() {
        let workouts = InMemoryWorkoutRepository()
        let snapshots: any SnapshotStore = FileSnapshotStore()
            ?? FileSnapshotStore(url: FileManager.default.temporaryDirectory
                .appending(path: "complication-snapshot.json"))
        self.workouts = workouts
        background = BackgroundCoordinator(
            sync: NoopSyncService(),
            workouts: workouts,
            snapshots: snapshots,
            scheduler: WatchRefreshScheduler(),
            widgets: LiveWidgetReloader()
        )
    }
}

struct WatchRefreshScheduler: RefreshScheduler {
    func scheduleNext(after date: Date) async {
        await MainActor.run {
            WKApplication.shared().scheduleBackgroundRefresh(
                withPreferredDate: date,
                userInfo: RefreshID.sync as NSString
            ) { _ in }
        }
    }
}

struct LiveWidgetReloader: WidgetReloading {
    func reload(kind: String) async {
        WidgetCenter.shared.reloadTimelines(ofKind: kind)
    }
}
