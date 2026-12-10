#!/usr/bin/env bash
set -euo pipefail
swiftformat --lint .  # requires SwiftFormat >= 0.64.8 (see .swiftformat)
swiftlint --strict  # CI pins SwiftLint 0.65.1
