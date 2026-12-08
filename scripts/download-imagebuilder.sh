#!/usr/bin/env bash
set -euo pipefail

TARGET="${1:?Usage: download-imagebuilder.sh TARGET SUBTARGET VERSION}"
SUBTARGET="${2:?Missing subtarget}"
VERSION="${3:?Missing resolved version}"
ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
CACHE_DIR="${IB_CACHE_DIR:-${ROOT_DIR}/.cache/imagebuilder}"
IB_NAME="openwrt-imagebuilder-${VERSION}-${TARGET}-${SUBTARGET}.Linux-x86_64"
ARCHIVE="${CACHE_DIR}/${IB_NAME}.tar.zst"
mkdir -p "$CACHE_DIR"

if [ -s "$ARCHIVE" ]; then
    echo "Using cached ImageBuilder: $ARCHIVE"
    exit 0
fi

URL="https://downloads.openwrt.org/releases/${VERSION}/targets/${TARGET}/${SUBTARGET}/${IB_NAME}.tar.zst"
TEMP_ARCHIVE="$(mktemp "${ARCHIVE}.part.XXXXXX")"
trap 'rm -f "$TEMP_ARCHIVE"' EXIT
echo "Downloading ImageBuilder: $URL"
curl -fsSL --retry 3 --retry-delay 2 "$URL" -o "$TEMP_ARCHIVE"
# Only publish complete, readable archives for subsequent builds/cache saves.
tar --zstd -tf "$TEMP_ARCHIVE" > /dev/null
mv -f "$TEMP_ARCHIVE" "$ARCHIVE"
