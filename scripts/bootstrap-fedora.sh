#!/usr/bin/env bash
set -euo pipefail

if [[ "${EUID}" -eq 0 ]]; then
    echo "Run this script as your normal user; Theos must not be installed as root." >&2
    exit 1
fi

if [[ ! -r /etc/os-release ]]; then
    echo "Cannot identify the Linux distribution." >&2
    exit 1
fi
# shellcheck disable=SC1091
source /etc/os-release
if [[ "${ID:-}" != "fedora" && "${ID_LIKE:-}" != *fedora* && "${ID_LIKE:-}" != *rhel* ]]; then
    echo "This helper is intended for Fedora and Fedora-derived distributions." >&2
    exit 1
fi

command -v sudo >/dev/null || { echo "sudo is required." >&2; exit 1; }
command -v curl >/dev/null || { echo "curl is required." >&2; exit 1; }

# Keep this installation separate from any existing Theos checkout.
export THEOS="${THEOS:-$HOME/.local/opt/theos-ipearposition}"
export CI=1
mkdir -p "$(dirname "$THEOS")"

echo "Installing Theos into: $THEOS"
bash -c "$(curl -fsSL https://raw.githubusercontent.com/theos/theos/master/bin/install-theos)"

# Theos builds Debian packages on Fedora too; its Red Hat installer path does
# not currently guarantee dpkg-deb, which our package verification uses.
sudo dnf install -y dpkg file
command -v dpkg-deb >/dev/null
command -v file >/dev/null

SDK="$THEOS/sdks/iPhoneOS9.3.sdk"
if [[ ! -d "$SDK" ]]; then
    archive="$(mktemp)"
    trap 'rm -f "$archive"' EXIT
    SDK_URL="https://github.com/theos/sdks/releases/download/master-146e41f/iPhoneOS9.3.sdk.tar.xz"
    echo "Installing the pinned iPhoneOS 9.3 SDK..."
    curl -fL --retry 3 "$SDK_URL" -o "$archive"
    tar -tJf "$archive" >/dev/null
    tar -xJf "$archive" -C "$THEOS/sdks"
fi

TOOLCHAIN="$THEOS/toolchain/linux/iphone/bin/clang"
if [[ ! -x "$TOOLCHAIN" ]]; then
    echo "Theos iOS cross-compiler was not installed at the expected path: $TOOLCHAIN" >&2
    exit 1
fi

echo
echo "Theos: $THEOS"
"$TOOLCHAIN" --version | head -n 2
echo "SDK: $SDK"
echo "Ready. Build with: THEOS=\"$THEOS\" ./scripts/build.sh"
