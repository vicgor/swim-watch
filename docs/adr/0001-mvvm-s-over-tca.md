# ADR 0001: MVVM-S over The Composable Architecture

- Status: Accepted
- Date: 2026-12-10
- Deciders: @vicgor

## Context
The watch app's complexity is in signal processing, persistence and sync, not UI flows.
Complications run in a separate WidgetKit process that cannot share a TCA Store or view model.
Background refresh tasks get only a few seconds. TCA 1.26 is stable, but TCA 2.0 is a redesign
still in private beta, so a 1.x codebase would need a migration in 2027.

## Decision
Use MVVM-S: `@MainActor @Observable` view models, protocol-based services in `AppServices`,
and a single `BackgroundCoordinator` actor as the only background entry point.
The widget extension depends only on `SharedSnapshot`.

## Alternatives considered
| Option | Pros | Cons |
|---|---|---|
| TCA 1.26 | Exhaustive TestStore, effect cancellation, single source of truth | Heavier build, macros in CI, 2.0 migration ahead |
| Plain MVVM without services | Least code | Side effects leak into view models; hard to test background paths |

## Consequences
- Widget-reload and reschedule guarantees are enforced by unit tests on `BackgroundCoordinator`.
- Revisit when TCA 2.0 is publicly released or the iPhone companion's navigation grows complex.
