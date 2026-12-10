# CLAUDE.md

Guidance for AI coding agents working in this repository. Read fully before editing.

## Project
SwimWatch — offline-first Apple Watch app (watchOS 11+) with WidgetKit complications and an
iOS companion (iOS 18+). Swift 6.4, Swift 6 language mode, strict concurrency complete.
Architecture: MVVM-S (see docs/ARCHITECTURE.md, ADR 0001).

## Golden rules
1. Never edit `*.xcodeproj` — it is generated. Change `project.yml`, then run `xcodegen generate`.
2. `WatchWidgets` may import only `SharedSnapshot` and Apple frameworks. Never import
   `Features`, `AppServices`, or any persistence layer into the widget extension.
3. All background work goes through `BackgroundCoordinator.handleRefresh` (Packages/SwimCore/Sources/AppServices). Do not add new
   `.backgroundTask` closures without updating docs/BACKGROUND_AND_COMPLICATIONS.md.
4. Background handlers must: finish bounded work (≤ 8 s), always reschedule (`defer`),
   reload widgets only if the snapshot changed.
5. Any change to `ComplicationSnapshot` fields requires bumping `schemaVersion` and a test that
   the extension renders `.empty` for unknown versions.
6. Side effects (HealthKit, CoreMotion, WatchConnectivity, file I/O, clock, WidgetCenter) live
   behind protocols in `AppServices`. View models never call Apple frameworks directly.
7. No force unwraps outside tests (use `FileSnapshotStore`, which fails gracefully). No `print` — use `Logger`
   with subsystem `com.vicgor.swimwatch` and a category per module.
8. Do not commit secrets, `.p8`, `.p12`, `.mobileprovision`, or `Signing.xcconfig`.

## Commands
| Task | Command |
|---|---|
| Bootstrap | `./scripts/bootstrap.sh` |
| Generate project | `xcodegen generate` |
| Fast tests (no simulator) | `swift test --package-path Packages/SwimCore` |
| Watch tests | `xcodebuild test -project SwimWatch.xcodeproj -scheme SwimWatch -destination "platform=watchOS Simulator,name=<any watch simulator>" CODE_SIGNING_ALLOWED=NO` |
| Lint | `./scripts/lint.sh` |
| Format | `swiftformat .` |

Prefer `swift test` for logic changes; run the watch scheme only when touching `Apps/` or
platform adapters.

## Definition of done for a change
- [ ] `swift test` green, new logic covered by Swift Testing (`@Test`) cases
- [ ] `./scripts/lint.sh` clean, no new warnings (CI uses warnings-as-errors)
- [ ] Docs updated if behaviour of background tasks, snapshot schema, or module boundaries changed
- [ ] New architectural decision → new ADR in docs/adr/
- [ ] PR title in Conventional Commits form

## Workflow expectations
- Work on a branch `feat/…`, `fix/…`; never push to `main`. Open a PR; CI must pass.
- Propose a plan before multi-file refactors; keep PRs small and focused.
- Ask before: adding a third-party dependency, changing entitlements, changing deployment
  targets, editing `.github/rulesets/*` or `release.yml`.
- When unsure about a watchOS API, check Apple documentation rather than guessing; note the
  source in the PR description.

## Map
- `Packages/SwimCore/Sources/Domain` — pure models and algorithms
- `…/SharedSnapshot` — data contract between app and complications
- `…/AppServices` — BackgroundCoordinator, service protocols, AppContainer
- `…/Features` — view models + SwiftUI views
- `Apps/WatchApp` — @main, scene wiring, entitlements
- `Apps/WatchWidgets` — TimelineProviders and complication views
- `docs/` — architecture, ADRs, runbooks
