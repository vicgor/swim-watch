@testable import AppServices
import Domain
import Foundation
import Persistence
import SharedSnapshot
import Sync
import Testing

private final class MemorySnapshotStore: SnapshotStore, @unchecked Sendable {
    private let lock = NSLock()
    private var value: ComplicationSnapshot?
    func read() throws -> ComplicationSnapshot? { lock.withLock { value } }
    func write(_ snapshot: ComplicationSnapshot) throws { lock.withLock { value = snapshot } }
}

private actor SpyScheduler: RefreshScheduler {
    var dates: [Date] = []
    func scheduleNext(after date: Date) async { dates.append(date) }
}

private actor SpyWidgets: WidgetReloading {
    var kinds: [String] = []
    func reload(kind: String) async { kinds.append(kind) }
}

struct BackgroundCoordinatorTests {
    let now = Date(timeIntervalSince1970: 1_000_000)

    @Test func reloadsWidgetOnlyWhenContentChanges() async {
        let widgets = SpyWidgets()
        let scheduler = SpyScheduler()
        let repo = InMemoryWorkoutRepository(workouts: [
            WorkoutSummary(startDate: now.addingTimeInterval(-60), distanceMeters: 1500, poolLengthMeters: 25),
        ])
        let coordinator = BackgroundCoordinator(
            sync: NoopSyncService(), workouts: repo, snapshots: MemorySnapshotStore(),
            scheduler: scheduler, widgets: widgets
        )

        await coordinator.handleRefresh(now: now)
        await coordinator.handleRefresh(now: now.addingTimeInterval(60))

        #expect(await widgets.kinds == [WidgetKind.status])
        #expect(await scheduler.dates.count == 2)
    }

    @Test func alwaysReschedules() async {
        let scheduler = SpyScheduler()
        let coordinator = BackgroundCoordinator(
            sync: NoopSyncService(), workouts: InMemoryWorkoutRepository(), snapshots: MemorySnapshotStore(),
            scheduler: scheduler, widgets: SpyWidgets()
        )
        await coordinator.handleRefresh(now: now)
        #expect(await scheduler.dates == [now.addingTimeInterval(BackgroundCoordinator.refreshInterval)])
    }
}
