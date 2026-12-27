# Compatibility Matrix

## Primary hardware target

| Dimension | Target | Status |
|---|---|---|
| Product type | iPhone4,1 | Target identified |
| Board | N94AP | Target identified |
| SoC | Apple A5 | Target identified |
| CPU ABI | ARMv7 / 32-bit | Required |
| iOS | 9.3.6 (13G37) | Target identified |
| UI framework | UIKit | Scaffolded |
| Location framework | Core Location | Not yet integrated |
| Maps | MapKit | Planned |
| Package manager | Cydia / rootful | Planned |

## Build constraints

- Build an ARMv7 executable. Do not ship an ARM64-only binary.
- Use Objective-C and UIKit for the first release.
- Avoid SwiftUI, Combine, Swift concurrency, and APIs introduced after iOS 9.
- Check each API's availability against the actual iOS 9.3.6 SDK and runtime.
- Keep third-party dependencies to a minimum.
- A successful cross-compile is not proof of device compatibility.

## Device validation gates

A build is not marked device-tested until it has been installed and exercised on an iPhone4,1 running iOS 9.3.6. Record the package version, binary architecture, minimum OS version, install method, launch result, memory behavior, and relevant logs. Restore the prior device state after each runtime experiment.
