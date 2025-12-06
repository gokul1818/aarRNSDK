#!/bin/bash

set -e

echo "🚀 Building AAR with embedded JS bundle..."

PROJECT_ROOT=$(pwd)

ASSETS_DIR="$PROJECT_ROOT/android/app/src/main/assets"
RES_DIR="$PROJECT_ROOT/android/app/src/main/res"
AUTOLINK_DIR="$PROJECT_ROOT/android/build/generated/autolinking"

echo "📂 Preparing folders..."
rm -rf "$ASSETS_DIR"
mkdir -p "$ASSETS_DIR"
mkdir -p "$RES_DIR"

# ---------------------------------------------
# FIX 1: Create autolinking.json if it doesn't exist
# ---------------------------------------------
if [ ! -f "$AUTOLINK_DIR/autolinking.json" ]; then
echo "⚠️ autolinking.json not found. Creating empty file..."
mkdir -p "$AUTOLINK_DIR"
echo "{}" > "$AUTOLINK_DIR/autolinking.json"
fi

echo "📦 Bundling JS and assets..."

npx react-native bundle \
--platform android \
--dev false \
--entry-file index.js \
--bundle-output "$ASSETS_DIR/index.android.bundle" \
--assets-dest "$RES_DIR"

echo "🔨 Running Gradle clean..."
cd android
./gradlew clean

echo "🏗 Building AAR..."
./gradlew :app:assembleRelease

AAR_PATH="$PROJECT_ROOT/android/app/build/outputs/aar/app-release.aar"

echo "🎉 Build complete!"
echo "📦 AAR file created at: $AAR_PATH"
​
