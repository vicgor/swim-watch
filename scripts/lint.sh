#!/usr/bin/env bash
set -euo pipefail
swiftformat --lint .
swiftlint --strict
