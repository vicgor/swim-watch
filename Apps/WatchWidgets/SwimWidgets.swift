import SharedSnapshot
import SwiftUI
import WidgetKit

@main
struct SwimWidgets: WidgetBundle {
    var body: some Widget {
        StatusWidget()
    }
}

struct StatusWidget: Widget {
    var body: some WidgetConfiguration {
        StaticConfiguration(kind: WidgetKind.status, provider: StatusProvider()) { entry in
            StatusView(entry: entry)
                .containerBackground(.clear, for: .widget)
        }
        .configurationDisplayName("Swim status")
        .description("Weekly distance and pending uploads.")
        .supportedFamilies([.accessoryCircular, .accessoryRectangular, .accessoryInline, .accessoryCorner])
    }
}

struct StatusEntry: TimelineEntry, Sendable {
    let date: Date
    let snapshot: ComplicationSnapshot?

    static let placeholder = StatusEntry(
        date: .now,
        snapshot: ComplicationSnapshot(lastWorkoutDate: nil, weeklyDistanceMeters: 2500, pendingUploads: 0, generatedAt: .now)
    )
    static let empty = StatusEntry(date: .now, snapshot: nil)
}

/// Depends only on SharedSnapshot. The app reloads timelines after writing a new snapshot.
struct StatusProvider: TimelineProvider {
    func placeholder(in _: Context) -> StatusEntry { .placeholder }

    func getSnapshot(in _: Context, completion: @escaping (StatusEntry) -> Void) {
        completion(currentEntry())
    }

    func getTimeline(in _: Context, completion: @escaping (Timeline<StatusEntry>) -> Void) {
        completion(Timeline(entries: [currentEntry()], policy: .never))
    }

    private func currentEntry() -> StatusEntry {
        guard let store = FileSnapshotStore(),
              let snapshot = try? store.read(),
              snapshot.isCurrentSchema
        else { return .empty }
        return StatusEntry(date: .now, snapshot: snapshot)
    }
}

struct StatusView: View {
    let entry: StatusEntry

    var body: some View {
        if let snapshot = entry.snapshot {
            Text("\(snapshot.weeklyDistanceMeters / 1000, format: .number)k")
        } else {
            Text("--")
        }
    }
}
