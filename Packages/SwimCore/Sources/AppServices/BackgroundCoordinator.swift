import Domain
import Foundation
import Persistence
import SharedSnapshot
import Sync

public enum RefreshID {
    public static let sync = "sync"
}

public protocol RefreshScheduler: Sendable {
    func scheduleNext(after date: Date) async
}

public protocol WidgetReloading: Sendable {
    func reload(kind: String) async
}

/// The only entry point for background refresh work. Must finish within seconds.
public actor BackgroundCoordinator {
    public static let workBudget: TimeInterval = 8
    public static let refreshInterval: TimeInterval = 30 * 60

    private let sync: any SyncService
    private let workouts: any WorkoutRepository
    private let snapshots: any SnapshotStore
    private let scheduler: any RefreshScheduler
    private let widgets: any WidgetReloading

    public init(
        sync: any SyncService,
        workouts: any WorkoutRepository,
        snapshots: any SnapshotStore,
        scheduler: any RefreshScheduler,
        widgets: any WidgetReloading
    ) {
        self.sync = sync
        self.workouts = workouts
        self.snapshots = snapshots
        self.scheduler = scheduler
        self.widgets = widgets
    }

    public func handleRefresh(now: Date = .now) async {
        await sync.drainQueue(deadline: now.addingTimeInterval(Self.workBudget))
        let snapshot = await makeSnapshot(now: now)
        let previous = try? snapshots.read()
        if !snapshot.hasSameContent(as: previous) {
            try? snapshots.write(snapshot)
            await widgets.reload(kind: WidgetKind.status)
        }
        // Always reschedule, even if work above failed.
        await scheduler.scheduleNext(after: now.addingTimeInterval(Self.refreshInterval))
    }

    public func makeSnapshot(now: Date) async -> ComplicationSnapshot {
        let all = await workouts.all()
        return await ComplicationSnapshot(
            lastWorkoutDate: all.map(\.startDate).max(),
            weeklyDistanceMeters: WeeklyStats.distance(of: all, now: now),
            pendingUploads: sync.pendingCount(),
            generatedAt: now
        )
    }
}
