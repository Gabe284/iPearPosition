# iPear Position

**A native location-testing application for legacy iOS.**

iPear Position is an independent, open-source project targeting the **iPhone 4S (iPhone4,1 / N94AP / ARMv7)** running **iOS 9.3.6**. It takes inspiration from the workflow and feature organization of [WeRePosition](https://github.com/qcxg/WeRePosition), while using native iOS technologies and a separately designed implementation.

> **Project status: early scaffold.** The current application is a coordinate and saved-target planner. It does not yet alter device-wide or third-party application location delivery. Runtime integration will be developed and validated as a separate milestone.

## Goals

- Native UIKit interface designed for iOS 9 and the iPhone 4S display.
- ARMv7-compatible builds and a reproducible Theos toolchain.
- WGS-84 coordinate entry and saved location presets.
- Route planning, interpolation, speed and heading controls.
- A separately maintained, opt-in location-testing runtime for apps and devices the operator owns or is authorized to test.
- Clear runtime status, an immediate stop control, conservative failure behavior and documented compatibility.
- Lightweight storage and UI suitable for legacy hardware.

## Target platform

| Item | Initial target |
|---|---|
| Device | iPhone 4S (iPhone4,1, N94AP) |
| Firmware | iOS 9.3.6 (13G37) |
| CPU architecture | ARMv7 |
| UI | UIKit / Objective-C |
| Build system | Theos |
| Package manager | Cydia (rootful) |
| Minimum deployment target | iOS 9.0 (subject to toolchain verification) |

ARMv7 is required. ARM64-only binaries and APIs introduced after iOS 9 are not acceptable for the initial device target.

## Repository layout

    .
    ├── iPearPosition/
    │   ├── AppDelegate.h
    │   ├── AppDelegate.m
    │   ├── MainViewController.h
    │   ├── MainViewController.m
    │   └── main.m
    ├── Resources/
    │   └── Info.plist
    ├── docs/
    │   ├── ARCHITECTURE.md
    │   ├── COMPATIBILITY.md
    │   ├── DEVELOPMENT.md
    │   └── ROADMAP.md
    ├── Makefile
    ├── LICENSE
    ├── SECURITY.md
    └── README.md

## Build

Use a Theos environment with an iOS SDK that contains the required iOS 9-era UIKit headers and supports ARMv7. Set THEOS to the Theos checkout path.

    export THEOS="$HOME/theos"
    make clean
    make

The first build gate is a successful ARMv7 application link. GitHub Actions builds the rootful Cydia package and publishes it as a short-lived workflow artifact. A successful host build does not establish that the binary launches correctly on iOS 9.3.6; physical-device validation is required.

See [docs/DEVELOPMENT.md](docs/DEVELOPMENT.md) for setup and verification guidance.

## Development principles

1. **Compatibility first.** Avoid SwiftUI, Combine, modern-only runtime APIs, and unnecessary third-party dependencies.
2. **Separate UI from runtime.** The application owns presets and user intent; any privileged integration has its own lifecycle and test suite.
3. **Explicit operation.** Testing mode is off by default, visibly indicated when active, and can be stopped directly.
4. **Conservative behavior.** Invalid configuration, stale runtime state, or a failed update must not silently become an uncontrolled session.
5. **No identity impersonation.** The project does not aim to falsify Wi-Fi, cellular, Bluetooth, device identity, or conceal simulated location from security checks.
6. **Reproducibility.** Pin build inputs where practical and keep generated packages and signing material out of Git.

## Feature status

| Feature | Status |
|---|---|
| UIKit application scaffold | Implemented; build not verified |
| Coordinate entry and validation | Implemented; device test pending |
| Saved locations | Implemented; device test pending |
| Interactive MapKit selection | Planned |
| Route editor and playback planner | Planned |
| Movement / heading model | Planned |
| Dedicated location-testing runtime | Research and design |
| Runtime test harness | Planned |
| ARMv7 device validation | Not yet tested |
| Cydia package | Planned |
| iPear Store catalog entry | Planned |

## Relationship to WeRePosition

WeRePosition is an Android project licensed under GPL-3.0. iPear Position is a clean, platform-specific implementation inspired by its user-facing workflow. No Android implementation code is copied into this repository at this stage. If GPL-covered code is incorporated later, its notices and corresponding license obligations will be preserved.

## License

This project is licensed under the GNU General Public License v3.0 or later. See [LICENSE](LICENSE).
