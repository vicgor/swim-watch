import Domain
import Foundation

/// Transport-agnostic upload queue. The WatchConnectivity adapter lives in the app target.
public protocol SyncService: Sendable {
    func pendingCount() async -> Int
    func drainQueue(deadline: Date) async
}

public actor NoopSyncService: SyncService {
    public init() {}
    public func pendingCount() async -> Int { 0 }
    public func drainQueue(deadline _: Date) async {}
}
