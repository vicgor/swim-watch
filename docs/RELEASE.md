# Release checklist
- [ ] main green; CHANGELOG.md updated
- [ ] Bump nothing manually — version comes from the tag, build number from run_number
- [ ] Device smoke test: install over previous version **with complication on the active face**;
      confirm complication repopulates without reboot (watchOS 27 regression check)
- [ ] Background refresh observed at least once in Console logs after install
- [ ] `git tag vX.Y.Z && git push origin vX.Y.Z` → approve `testflight` environment
- [ ] TestFlight build processed; release notes added
