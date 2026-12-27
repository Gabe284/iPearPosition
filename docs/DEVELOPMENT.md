# Development Setup

## Host requirements

Theos supports Linux hosts for iOS builds. Fedora is supported by the upstream installer, which installs its prerequisites, Linux cross-toolchain, and default SDKs. Theos must be installed and run as a normal user, not root.

The iPhone 4S is an ARMv7 device. Use the classic 32-bit-compatible linker/toolchain path; do not assume that a contemporary Apple Xcode linker can produce binaries suitable for the oldest iOS releases.

References:
- Theos Linux installation: https://theos.dev/docs/installation-linux
- Theos 32-bit deployment notes: https://theos.dev/docs/32-bit-deployment
- Theos SDK collection: https://github.com/theos/sdks

## Fedora Asahi setup

This repository provides a helper that keeps its Theos checkout separate from other local development tools:

    ./scripts/bootstrap-fedora.sh

The default installation path is:

    ~/.local/opt/theos-ipearposition

The helper calls the official Theos installer as the current user. The installer uses sudo to install host dependencies. It then adds the pinned iPhoneOS 9.3 SDK release used by this project.

You can override the location:

    THEOS="$HOME/.local/opt/theos-ipearposition" ./scripts/bootstrap-fedora.sh

Do not run the helper as root. It does not install anything onto the iPhone.

## Build

After setup:

    export THEOS="$HOME/.local/opt/theos-ipearposition"
    ./scripts/build.sh

The project uses:
- iPhoneOS 9.3 SDK (iPhoneOS9.3.sdk)
- iOS 9.0 minimum deployment target
- ARMv7 only
- Objective-C, ARC, UIKit, Foundation, and QuartzCore

The build script creates a rootful Cydia package and validates its package metadata, app bundle, Info.plist, and Mach-O architecture. Build output is written to packages/.

## CI build

GitHub Actions runs the same project build on Ubuntu 22.04. It uploads the .deb as a short-lived workflow artifact. CI success proves compilation and package-structure checks only; it does not prove launch or runtime behavior on an iPhone 4S.

## Device installation

Do not install an unverified package onto the daily-use handset. First inspect the package metadata and contents. When ready for physical validation, install over SSH/Cydia only with a current backup and a recovery path.

The current build is a coordinate planner only. It does not inject or replace location data in other processes.
