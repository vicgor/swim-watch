# SwimWatch

Offline-first Apple Watch app for pool swimming, with WidgetKit complications and an iPhone companion.

[![CI](https://github.com/vicgor/swim-watch/actions/workflows/ci.yml/badge.svg)](https://github.com/vicgor/swim-watch/actions/workflows/ci.yml)

## Requirements
- macOS 26.6+, Xcode 27.x (Swift 6.4)
- Homebrew (`brew bundle` installs xcodegen, swiftlint, swiftformat)
- Apple Developer account for device builds

## Getting started
    git clone git@github.com:vicgor/swim-watch.git
    cd swim-watch
    ./scripts/bootstrap.sh            # brew bundle + xcodegen generate
    cp Apps/Config/Signing.xcconfig.example Apps/Config/Signing.xcconfig  # set DEVELOPMENT_TEAM
    open SwimWatch.xcodeproj

## Project layout
See docs/ARCHITECTURE.md. Short version: Apps/ contains thin app targets, Packages/SwimCore
contains all logic, the complication extension depends only on SharedSnapshot.

## Testing
- `swift test --package-path Packages/SwimCore` — fast, no simulator
- Xcode: ⌘U on the SwimWatch scheme

## Releasing
Tag `vX.Y.Z` on main → GitHub Actions archives and uploads to TestFlight. See docs/RELEASE.md.

## Documentation
- docs/ARCHITECTURE.md
- docs/BACKGROUND_AND_COMPLICATIONS.md
- docs/adr/
