#!/usr/bin/env bash
set -euo pipefail
command -v brew >/dev/null || { echo "Install Homebrew first"; exit 1; }
brew bundle --file=Brewfile
[ -f Apps/Config/Signing.xcconfig ] || cp Apps/Config/Signing.xcconfig.example Apps/Config/Signing.xcconfig
xcodegen generate
swift package --package-path Packages/SwimCore resolve
echo "Ready: open SwimWatch.xcodeproj"
