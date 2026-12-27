# Security Policy

## Supported target

Security reports should identify the exact device, iOS build, jailbreak/bootstrap, package version, and reproduction steps where possible. Do not include personal location history, account credentials, device identifiers, or other private data in an issue.

## Reporting a vulnerability

Please use GitHub's **Report a vulnerability** feature on this repository when it is available. For non-sensitive compatibility bugs, open a GitHub issue with a minimal reproduction.

Do not publish an exploit chain or private user data in a public issue before coordinating a fix.

## Runtime safety requirements

Any future location-testing runtime must:
- be disabled by default;
- require an explicit user action to start;
- expose a visible active status and a direct stop action;
- limit operation to a documented test scope;
- reject malformed, stale, or out-of-range configuration;
- stop cleanly after a process restart, app removal, or invalid runtime state;
- avoid changing Wi-Fi, cellular, Bluetooth, hardware, or device identity;
- never attempt to conceal testing behavior from security or integrity checks.

The current application is a local coordinate planner and does not inject location data into other processes.
