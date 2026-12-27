# Architecture

## Current implementation

The initial application is a standalone UIKit planner:

- MainViewController owns the coordinate-entry screen and saved-target table.
- WGS-84 coordinates are parsed and range-checked before use.
- Saved targets are stored locally in NSUserDefaults.
- The UI reports planning-only status. It has no location-injection code and does not write runtime configuration for other processes.

## Planned layers

    iPearPosition.app
      ├── UIKit presentation
      ├── Coordinate and route models
      ├── Preset / route persistence
      └── Explicit testing-session controls
               |
               | versioned local configuration + Darwin notification
               v
    Optional location-testing runtime
      ├── lifecycle and configuration validation
      ├── bounded route / location sample producer
      ├── documented test-process scope
      └── diagnostics and stop/cleanup path

The app and runtime must have separate responsibilities. The app owns user intent and saved data. A runtime component, if implemented, owns only the test session it has explicitly started.

## Runtime design constraints

Before implementing a runtime integration, document and test:

1. Which iOS 9 Core Location paths are involved and how they differ across iOS 9.3.x.
2. Which test process or processes are in scope.
3. How test sessions are visibly enabled and disabled.
4. How the runtime rejects malformed, old, or partially written configuration.
5. How app termination, SpringBoard restart, device reboot, package removal, and a runtime crash stop or invalidate a session.
6. How the test harness confirms that only the intended test client receives test data.

Do not assume modern iOS APIs exist on iOS 9. Do not install broad system hooks before the narrow test harness is stable.

## Configuration format (proposal)

A future config snapshot should be versioned and self-contained:

    {
      "schema_version": 1,
      "generation": 1,
      "enabled": false,
      "mode": "fixed",
      "latitude": 0.0,
      "longitude": 0.0,
      "horizontal_accuracy_m": 5.0,
      "updated_at": 0
    }

This is a design example only; the current app does not read or write this runtime format. Writes should use temporary-file + atomic-rename semantics, validate bounds and schema, and invalidate older generations.

## Coordinate convention

Persist and exchange coordinates as WGS-84 decimal degrees. Convert only at a clearly documented external data-source boundary. Never infer a coordinate system from a value alone.
