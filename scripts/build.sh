#!/usr/bin/env bash
set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$ROOT"

if [[ -z "${THEOS:-}" ]]; then
    THEOS="${HOME}/.local/opt/theos-ipearposition"
    export THEOS
fi

if [[ ! -f "$THEOS/makefiles/common.mk" ]]; then
    echo "Theos was not found at $THEOS." >&2
    echo "Run scripts/bootstrap-fedora.sh or set THEOS to an existing installation." >&2
    exit 1
fi

make clean
make package FINALPACKAGE=1

mapfile -t packages < <(find packages -maxdepth 1 -type f -name '*.deb' -print | sort)
if [[ "${#packages[@]}" -ne 1 ]]; then
    echo "Expected exactly one Debian package; found ${#packages[@]}." >&2
    printf '%s\n' "${packages[@]}" >&2
    exit 1
fi

PACKAGE="${packages[0]}"
echo
echo "Package metadata:"
dpkg-deb -f "$PACKAGE" Package Version Architecture

STAGE="$(mktemp -d)"
trap 'rm -rf "$STAGE"' EXIT
dpkg-deb -x "$PACKAGE" "$STAGE"

APP="$STAGE/Applications/iPearPosition.app"
BINARY="$APP/iPearPosition"
PLIST="$APP/Info.plist"

[[ -d "$APP" ]] || { echo "App bundle missing from package: $APP" >&2; exit 1; }
[[ -x "$BINARY" ]] || { echo "Application executable missing or not executable." >&2; exit 1; }
[[ -f "$PLIST" ]] || { echo "Info.plist missing from app bundle." >&2; exit 1; }

DESCRIPTION="$(file "$BINARY")"
echo "$DESCRIPTION"
if ! grep -Eiq 'Mach-O.*(armv7|ARM)' <<<"$DESCRIPTION"; then
    echo "The packaged executable does not appear to be an ARMv7 Mach-O binary." >&2
    exit 1
fi

python3 - "$PLIST" <<'PY'
import plistlib
import sys

path = sys.argv[1]
with open(path, "rb") as handle:
    plist = plistlib.load(handle)

assert plist.get("CFBundleIdentifier") == "com.gabe284.ipearposition", plist.get("CFBundleIdentifier")
assert plist.get("CFBundleExecutable") == "iPearPosition", plist.get("CFBundleExecutable")
assert plist.get("MinimumOSVersion") == "9.0", plist.get("MinimumOSVersion")
assert "armv7" in plist.get("UIRequiredDeviceCapabilities", []), plist.get("UIRequiredDeviceCapabilities")
print("Bundle metadata checks passed.")
PY

echo
echo "Build and package verification passed: $PACKAGE"
