# Testing Plan

## Current planner smoke test

1. Launch iPear Position on the target device.
2. Confirm the status says planning only and runtime not installed.
3. Enter a valid latitude and longitude.
4. Validate the coordinates.
5. Try invalid values, including an empty field, latitude outside -90..90, and longitude outside -180..180.
6. Save a named target.
7. Select the saved row and confirm its coordinates return to the editor.
8. Force-quit and relaunch; confirm saved targets persist.
9. Confirm no system location setting or other app's location behavior was changed.

## Build checks

- Confirm the output binary is ARMv7.
- Confirm the minimum OS version is no later than iOS 9.3.6.
- Inspect the IPA or app bundle Info.plist.
- Confirm no unintended framework or dynamic library dependency was introduced.

## Future runtime tests

Runtime tests must be conducted first against a dedicated test app with documented expected results. The test plan must cover scope isolation, explicit status, stop/restore behavior, and all failure cleanup cases before testing any unrelated app.
