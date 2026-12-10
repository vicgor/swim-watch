import Foundation
@testable import SharedSnapshot
import Testing

struct FileSnapshotStoreTests {
    private func tempStore() -> FileSnapshotStore {
        FileSnapshotStore(url: FileManager.default.temporaryDirectory
            .appending(path: "snapshot-\(UUID().uuidString).json"))
    }

    @Test func readReturnsNilWhenMissing() throws {
        #expect(try tempStore().read() == nil)
    }

    @Test func roundTrips() throws {
        let store = tempStore()
        let snapshot = ComplicationSnapshot(
            lastWorkoutDate: Date(timeIntervalSince1970: 10),
            weeklyDistanceMeters: 3000,
            pendingUploads: 1,
            generatedAt: Date(timeIntervalSince1970: 20)
        )
        try store.write(snapshot)
        #expect(try store.read() == snapshot)
    }

    @Test func sameContentIgnoresGeneratedAt() {
        let first = ComplicationSnapshot(lastWorkoutDate: nil, weeklyDistanceMeters: 1, pendingUploads: 0, generatedAt: .distantPast)
        var second = first
        second.generatedAt = .distantFuture
        #expect(first.hasSameContent(as: second))
        #expect(!first.hasSameContent(as: nil))
    }

    @Test func unknownSchemaIsNotCurrent() {
        let snapshot = ComplicationSnapshot(
            lastWorkoutDate: nil,
            weeklyDistanceMeters: 0,
            pendingUploads: 0,
            generatedAt: .now,
            version: 999
        )
        #expect(!snapshot.isCurrentSchema)
    }
}
