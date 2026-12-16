# Roadmap

This roadmap describes possible project stages. Items are goals, not claims that the functionality already exists.

## Stage 1 — Repository foundation

- [x] Document project scope and safety boundaries.
- [x] Establish source and test directory guidance.
- [x] Add contribution and issue-reporting guidance.
- [x] Add a documented versioning approach.

## Stage 2 — Safe development foundation

- [x] Select C++17 and CMake for the initial portable component.
- [ ] Define module boundaries and stable interfaces.
- [x] Add a read-only system-information component and a deterministic unit test.
- [x] Add a GitHub Actions build-and-test workflow for the safe core.

## Stage 3 — Reproducible releases

- [x] Document supported build environments for native Termux and Android NDK cross-builds.
- [x] Pin the Android NDK version used by the CI cross-build.
- [ ] Define release notes and artifact verification practices.
- [ ] Publish only components that remain within the documented security scope.

## Out of scope

Exploit delivery, bypassing device authorization or signature checks, exploit-based bootloader unlocking, disabling verified boot, and unauthorized firmware or partition operations are not roadmap goals.
