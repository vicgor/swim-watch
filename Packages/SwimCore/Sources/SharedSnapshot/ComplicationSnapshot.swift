import Foundation

public enum AppGroup {
    public static let id = "group.com.vicgor.swimwatch"
}

public enum WidgetKind {
    public static let status = "SwimStatus"
}

/// Data contract between the watch app (writer) and the widget extension (reader).
/// Bump `schemaVersion` on any field change; readers treat unknown versions as empty.
public struct ComplicationSnapshot: Codable, Sendable, Equatable {
    public static let schemaVersion = 1

    public var version: Int
    public var lastWorkoutDate: Date?
    public var weeklyDistanceMeters: Int
    public var pendingUploads: Int
    public var generatedAt: Date

    public init(
        lastWorkoutDate: Date?,
        weeklyDistanceMeters: Int,
        pendingUploads: Int,
        generatedAt: Date,
        version: Int = ComplicationSnapshot.schemaVersion
    ) {
        self.version = version
        self.lastWorkoutDate = lastWorkoutDate
        self.weeklyDistanceMeters = weeklyDistanceMeters
        self.pendingUploads = pendingUploads
        self.generatedAt = generatedAt
    }

    public var isCurrentSchema: Bool { version == Self.schemaVersion }

    /// Equality ignoring `generatedAt`, used to avoid wasting widget reload budget.
    public func hasSameContent(as other: ComplicationSnapshot?) -> Bool {
        guard let other else { return false }
        return version == other.version
            && lastWorkoutDate == other.lastWorkoutDate
            && weeklyDistanceMeters == other.weeklyDistanceMeters
            && pendingUploads == other.pendingUploads
    }
}

public protocol SnapshotStore: Sendable {
    func read() throws -> ComplicationSnapshot?
    func write(_ snapshot: ComplicationSnapshot) throws
}

public struct FileSnapshotStore: SnapshotStore {
    public let url: URL

    public init(url: URL) {
        self.url = url
    }

    /// Store inside the shared App Group container. Returns nil if the group is not provisioned.
    public init?(appGroup: String = AppGroup.id) {
        guard let container = FileManager.default
            .containerURL(forSecurityApplicationGroupIdentifier: appGroup)
        else { return nil }
        url = container.appending(path: "complication-snapshot.json")
    }

    public func read() throws -> ComplicationSnapshot? {
        guard FileManager.default.fileExists(atPath: url.path()) else { return nil }
        return try JSONDecoder().decode(ComplicationSnapshot.self, from: Data(contentsOf: url))
    }

    public func write(_ snapshot: ComplicationSnapshot) throws {
        try JSONEncoder().encode(snapshot).write(to: url, options: .atomic)
    }
}
