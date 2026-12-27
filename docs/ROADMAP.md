# Roadmap

## M0 — Repository and toolchain scaffold
- [x] Create the public repository.
- [x] Document the iPhone4,1 / iOS 9.3.6 / ARMv7 target.
- [x] Add an initial UIKit application and Theos Makefile.
- [x] Pin an iOS 9.3 SDK for the ARMv7 build.
- [x] Add Fedora Asahi bootstrap and GitHub Actions build workflow.
- [ ] Verify the first ARMv7 build on the developer host / CI.
- [ ] Confirm the app launches on the physical iPhone 4S.

## M1 — Location planner
- [x] Decimal coordinate input.
- [x] WGS-84 range validation.
- [x] Local saved-target presets.
- [ ] Rename and delete saved targets.
- [ ] Interactive MapKit map and tap-to-select.
- [ ] Search and reverse-geocoding adapter compatible with iOS 9.
- [ ] Export/import saved targets.

## M2 — Route editor
- [ ] Add, remove, reorder, and edit route points.
- [ ] Distance and bearing calculations.
- [ ] Route interpolation and speed profiles.
- [ ] Route preview and estimated duration.
- [ ] Persistent route library.

## M3 — Isolated test runtime research
- [ ] Document iOS 9 Core Location behavior and hook compatibility.
- [ ] Build a dedicated first-party test client and repeatable baseline tests.
- [ ] Define explicit test scope, start/stop lifecycle, and recovery behavior.
- [ ] Review the proposed runtime architecture before writing injection code.

## M4 — Device integration
- [ ] Implement only the validated, narrowly scoped test integration.
- [ ] Test fixed positions, updates, and stop/restore behavior.
- [ ] Test app crash, SpringBoard restart, reboot, and package removal.
- [ ] Measure memory, CPU, and battery impact.
- [ ] Produce a Cydia package only after device validation.

## M5 — iPear distribution
- [ ] Prepare icons, screenshots, release notes, and package metadata.
- [ ] Add an iPear Store catalog entry after a reproducible release exists.
