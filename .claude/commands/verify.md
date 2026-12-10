Run the full local verification for the current change and report results:
1. `xcodegen generate`
2. `./scripts/lint.sh`
3. `swift test --package-path Packages/SwimCore`
4. If files under Apps/ or platform adapters changed, run the SwimWatch scheme tests.
Summarise failures with file:line and a proposed fix. Do not commit.
