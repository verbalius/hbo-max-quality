#!/bin/sh
set -eu

ROOT_DIR=$(CDPATH= cd -- "$(dirname -- "$0")" && pwd)
STAGING_DIR=$(mktemp -d)
trap 'rm -rf "$STAGING_DIR"' EXIT HUP INT TERM

PACKAGE_DIR="$STAGING_DIR/package"
mkdir "$PACKAGE_DIR"

for file in manifest.json content.js popup.html popup.js popup.css LICENSE \
  icons/icon-16.png icons/icon-32.png icons/icon-48.png icons/icon-96.png icons/icon-128.png; do
  if [ ! -f "$ROOT_DIR/$file" ]; then
    printf 'Required extension file is missing: %s\n' "$file" >&2
    exit 1
  fi
  mkdir -p "$PACKAGE_DIR/$(dirname "$file")"
  cp "$ROOT_DIR/$file" "$PACKAGE_DIR/$file"
done

mkdir -p "$ROOT_DIR/dist"
(
  cd "$PACKAGE_DIR"
  zip -q -r "$STAGING_DIR/max-4k-quality-enforcer.zip" .
)
cp "$STAGING_DIR/max-4k-quality-enforcer.zip" "$STAGING_DIR/max-4k-quality-enforcer.xpi"

mv "$STAGING_DIR/max-4k-quality-enforcer.zip" "$ROOT_DIR/dist/"
mv "$STAGING_DIR/max-4k-quality-enforcer.xpi" "$ROOT_DIR/dist/"

printf 'Created dist/max-4k-quality-enforcer.zip and dist/max-4k-quality-enforcer.xpi\n'
