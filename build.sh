#!/usr/bin/env bash
set -euo pipefail

PROJECT_DIR="$(cd "$(dirname "$0")" && pwd)"
KEY_PATH="$PROJECT_DIR/developer_key.der"
JUNGLE_PATH="$PROJECT_DIR/monkey.jungle"
MANIFEST_PATH="$PROJECT_DIR/manifest.xml"
OUT_PATH="$PROJECT_DIR/bin/EpixOcean.prg"

DEVICE="${1:-}"
if [ -z "$DEVICE" ]; then
  DEVICE="$(sed -n 's/.*<iq:product[^>]*id="\([^"]*\)".*/\1/p' "$MANIFEST_PATH" | head -n 1)"
fi
if [ -z "$DEVICE" ]; then
  echo "ERROR: No target product found in manifest.xml and no device argument given." >&2
  exit 1
fi

SUPPORTED="$(sed -n 's/.*<iq:product[^>]*id="\([^"]*\)".*/\1/p' "$MANIFEST_PATH")"
if ! printf '%s\n' "$SUPPORTED" | grep -Fxq -- "$DEVICE"; then
  echo "ERROR: Device $DEVICE is not listed in manifest.xml." >&2
  exit 1
fi

CURRENT_SDK_CFG="${HOME}/.Garmin/ConnectIQ/current-sdk.cfg"
if [ ! -f "$CURRENT_SDK_CFG" ]; then
  echo "ERROR: current-sdk.cfg not found at $CURRENT_SDK_CFG" >&2
  exit 1
fi

SDK_PATH="$(tr -d '\r\n' < "$CURRENT_SDK_CFG")"
MONKEYC="${SDK_PATH%/}/bin/monkeyc"
if [ ! -x "$MONKEYC" ]; then
  echo "ERROR: monkeyc not found at $MONKEYC" >&2
  exit 1
fi

if [ ! -f "$KEY_PATH" ]; then
  echo "ERROR: Developer signing key not found at $KEY_PATH" >&2
  exit 1
fi

mkdir -p "$PROJECT_DIR/bin"
echo "Using SDK: $SDK_PATH"
"$MONKEYC" -d "$DEVICE" -f "$JUNGLE_PATH" -o "$OUT_PATH" -y "$KEY_PATH" -w -r
ls -lh "$OUT_PATH"
echo "SUCCESS: $OUT_PATH"
