#!/usr/bin/env bash
set -e

# This script completes/repairs the Flutter platform folders, then restores the custom mody app files.
# Run it from inside the mody_app folder.

if ! command -v flutter >/dev/null 2>&1; then
  echo "Flutter SDK is not installed or not available in PATH."
  exit 1
fi

mkdir -p /tmp/mody_backup
cp pubspec.yaml /tmp/mody_backup/pubspec.yaml
cp -R lib /tmp/mody_backup/lib
cp -R assets /tmp/mody_backup/assets

flutter create --platforms=android,ios --project-name mody .

cp /tmp/mody_backup/pubspec.yaml pubspec.yaml
rm -rf lib assets
cp -R /tmp/mody_backup/lib lib
cp -R /tmp/mody_backup/assets assets

# Restore Android app identity/icon/permissions if flutter create overwrote files.
python3 - <<'PY'
from pathlib import Path
manifest = Path('android/app/src/main/AndroidManifest.xml')
text = manifest.read_text()
text = text.replace('android:label="mody"', 'android:label="mody"')
if '<uses-permission android:name="android.permission.INTERNET" />' not in text:
    text = text.replace('<manifest xmlns:android="http://schemas.android.com/apk/res/android">', '<manifest xmlns:android="http://schemas.android.com/apk/res/android">\n    <uses-permission android:name="android.permission.INTERNET" />')
manifest.write_text(text)
PY

flutter pub get

echo "mody Flutter project is ready. Run: flutter run"
