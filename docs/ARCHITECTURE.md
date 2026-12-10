# Architecture

## Goals
1. Watch is reliable offline; no data loss if the phone is unreachable.
2. Complications show fresh-enough status within WidgetKit's budget.
3. Logic is testable on macOS without a simulator.

## Processes
| Process | Owns | Talks to others via |
|---|---|---|
| Watch app | UI, workout session, persistence, sync queue | App Group files, WidgetCenter, WatchConnectivity |
| Widget extension | Complication rendering | Reads App Group snapshot (read-only) |
| iPhone app | Analysis, history, export | WatchConnectivity |

## Layers (dependency direction ↓)
Features → AppServices → {Sync, Persistence, Motion, Health} → Domain
AppServices → SharedSnapshot; WatchWidgets → SharedSnapshot only.

## Pattern: MVVM-S
- View models: `@MainActor @Observable final class`, no Apple framework imports beyond SwiftUI/Observation.
- Services: protocols in AppServices; live impls in adapter modules; test doubles in Tests.
- Composition root: `AppContainer.live()` in WatchApp; `AppContainer.preview()` for previews.

## State & persistence
<SwiftData / SQLite choice, schema versioning, migration policy>

## Sync
<transferUserInfo for summaries, transferFile for raw sessions, retry/backoff, idempotency keys>

## Error handling & logging
Logger subsystem `com.vicgor.swimwatch`, categories: app, background, sync, motion, health, widget.

## Decisions
See docs/adr/. Supersede, don't edit, accepted ADRs.
