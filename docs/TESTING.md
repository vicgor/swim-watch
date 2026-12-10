# Testing

- Logic lives in `Packages/SwimCore` and is tested with Swift Testing on macOS:
  `swift test --package-path Packages/SwimCore` (CI: "Packages (macOS)", with Thread Sanitizer).
- App schemes run the package tests on watchOS and iOS simulators (CI: "Build & test (…)").
- Background and complication behaviour must also be verified on device; see
  BACKGROUND_AND_COMPLICATIONS.md.
