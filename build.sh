#!/bin/sh
set -eu

ROOT_DIR=$(CDPATH= cd -- "$(dirname -- "$0")" && pwd)
BUILD_DIR=$(mktemp -d)
trap 'rm -rf "$BUILD_DIR"' EXIT HUP INT TERM

mkdir -p "$BUILD_DIR/v2" "$BUILD_DIR/v3"

cp -R "$ROOT_DIR"/* "$BUILD_DIR/v2/"
cp -R "$ROOT_DIR"/* "$BUILD_DIR/v3/"

for variant in v2 v3; do
  rm -f "$BUILD_DIR/$variant/build.sh"
  rm -f "$BUILD_DIR/$variant/application.zip"
  rm -f "$BUILD_DIR/$variant/applicationV3.zip"
  rm -rf "$BUILD_DIR/$variant/screenshot"
done

rm -f "$BUILD_DIR/v2/manifest.webmanifest"
rm -f "$BUILD_DIR/v3/manifest.webapp"

(
  cd "$BUILD_DIR/v2"
  zip -qr "$ROOT_DIR/application.zip" .
)

(
  cd "$BUILD_DIR/v3"
  zip -qr "$ROOT_DIR/applicationV3.zip" .
)
