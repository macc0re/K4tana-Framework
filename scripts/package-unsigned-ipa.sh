#!/bin/bash
set -euo pipefail

APP_PATH="${1:-build/DerivedData/Build/Products/Release-iphoneos/KT4.app}"
OUTPUT_PATH="${2:-KT4-unsigned.ipa}"
WORK_DIR="$(mktemp -d)"
trap 'rm -rf "$WORK_DIR"' EXIT

if [[ ! -d "$APP_PATH" ]]; then
  echo "App bundle not found: $APP_PATH" >&2
  exit 1
fi

mkdir -p "$WORK_DIR/Payload"
cp -R "$APP_PATH" "$WORK_DIR/Payload/KT4.app"
(
  cd "$WORK_DIR"
  /usr/bin/zip -qry "$OLDPWD/$OUTPUT_PATH" Payload
)
echo "Created $OUTPUT_PATH"
