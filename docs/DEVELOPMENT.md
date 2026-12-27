# Development Setup

## Host requirements

Theos supports Linux build hosts. The build host still needs a compatible iOS SDK and an ARMv7-capable Apple toolchain. Consult the upstream [Theos installation guide](https://theos.dev/docs/installation) before setting up a new environment.

Install Theos as a normal user, not as root. Keep machine-specific paths and SDK settings in the local Theos configuration rather than committing them to this repository.

## Configure Theos

Set THEOS to the path of your local Theos checkout. For example:

    export THEOS="$HOME/theos"

Theos also reads a local configuration file from one of these locations:

- $XDG_CONFIG_HOME/theos/rc.mk
- $HOME/.config/theos/rc.mk
- $HOME/.theosrc

Do not commit local machine configuration or signing credentials.

## Build

From the repository root:

    make clean
    make

The Makefile selects ARMv7 and an iOS 9.0 deployment target. The selected SDK must actually include the required UIKit headers and support 32-bit ARM compilation.

## Verify the output

Before device testing, inspect the built executable with the architecture tools available in the toolchain. Confirm it is 32-bit ARMv7 and that its minimum deployment version is compatible with iOS 9.3.6.

A compile or link success is only a build check. Install and launch validation must happen separately on the physical target.

## Device testing

Use a known-good package installation and retain a recovery path. Test the planner first; it should not require root access or modify system location services. Runtime experiments belong in a later, separately reviewed milestone.
