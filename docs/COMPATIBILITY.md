# Compatibility Matrix

## Primary hardware target

| Dimension | Target | Status |
|---|---|---|
| Product type | iPhone4,1 | Target identified |
| Board | N94AP | Target identified |
| SoC | Apple A5 | Target identified |
| CPU ABI | ARMv7 / 32-bit | Required |
| iOS | 9.3.6 (13G37) | Target identified |
| SDK | iPhoneOS 9.3 | Pinned for build |
| Minimum OS | iOS 9.0 | Configured |
| UI framework | UIKit | Scaffolded |
| Location framework | Core Location | Not yet integrated |
| Maps | MapKit | Planned |
| Package manager | Cydia / rootful | Package scaffold configured |

## Build constraints

- Build an ARMv7 executable. Do not ship an ARM64-only binary.
- Theos target is iphone:clang:9.3:9.0.
- The CI toolchain uses the Linux cross-toolchain distributed by Theos' installer.
- Avoid SwiftUI, Combine, Swift concurrency, and APIs introduced after iOS 9.
- UIStackView is available starting with iOS 9 and is the newest layout primitive used by the current starter screen.
- Use CGFloat for UIFont weight arguments; the iOS 9.3 SDK declares the weight parameter as CGFloat and does not provide the newer UIFontWeight typedef.
- Check every API's availability against the iOS 9.3 SDK and runtime.
- Keep third-party dependencies to a minimum.
- A successful cross-compile is not proof of device compatibility.

## Device validation gates

A build is not marked device-tested until it has been installed and exercised on an iPhone4,1 running iOS 9.3.6. Record the package version, binary architecture, minimum OS version, install method, launch result, memory behavior, and relevant logs. Restore the prior device state after each runtime experiment.
