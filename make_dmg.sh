#!/bin/bash
# Build Vellum and package it as a DMG.
# Usage (from anywhere): bash make_dmg.sh   (keep this file in the App-Vellum folder)
set -euo pipefail
cd "$(dirname "$0")"

VERSION=$(sed -n 's/^version *= *"\(.*\)"/\1/p' Bundler.toml)
DMG="Vellum-$VERSION.dmg"

command -v create-dmg >/dev/null || brew install create-dmg

swift bundler bundle -c release

APP=$(find .build/bundler -name "Vellum.app" -type d | head -n 1)
if [ -z "$APP" ]; then
    echo "Vellum.app not found under .build/bundler" >&2
    exit 1
fi

rm -rf dmg-staging "$DMG"
mkdir dmg-staging
cp -R "$APP" dmg-staging/

create-dmg \
    --volname "Vellum" \
    --volicon "Resources/Vellum.icns" \
    --background "Resources/dmg-background.tiff" \
    --window-size 660 400 \
    --icon-size 128 \
    --icon "Vellum.app" 165 190 \
    --app-drop-link 495 190 \
    "$DMG" \
    "dmg-staging/"

echo "Done: $DMG"
