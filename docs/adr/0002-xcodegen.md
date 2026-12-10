# ADR 0002: Generate the Xcode project with XcodeGen

- Status: Accepted
- Date: 2026-12-10
- Deciders: @vicgor

## Context
`.pbxproj` files cause merge conflicts and hide target configuration in an opaque format.

## Decision
`project.yml` is the source of truth. `*.xcodeproj`, generated `Info.plist` and entitlements are
git-ignored and produced by `xcodegen generate` locally and in CI.

## Consequences
- CI runs `xcodegen generate` before every `mxcl/xcodebuild` step.
- Target settings change only through `project.yml` review.
