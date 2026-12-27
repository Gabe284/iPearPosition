# CI Build

The ARMv7 build workflow runs on pushes to main, pull requests, and manual dispatch.

It installs the Theos Linux cross-toolchain on Ubuntu 22.04, adds the pinned iPhoneOS 9.3 SDK, then invokes scripts/build.sh. That script builds the Cydia package and validates:

- Package identifier, version, and architecture metadata.
- App bundle presence at /Applications/iPearPosition.app.
- Executable presence and ARMv7 Mach-O architecture.
- Bundle identifier, executable name, ARMv7 capability, and minimum OS version.

The generated .deb is uploaded as a workflow artifact for 14 days. It is not published as a release and must not be considered device-tested solely because CI passes.

Workflow: .github/workflows/build-armv7.yml
