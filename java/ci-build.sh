#!/usr/bin/env bash
# Gradle + shadow plugin (shadowJar), packaged with jpackage so users need no Java.
set -euo pipefail
cd "$(dirname "$0")"
OS="$1"; ICON=../assets/mjl.png; [ "$OS" = windows ] && ICON=../assets/mjl.ico
./gradlew --no-daemon shadowJar
JAR="$(basename "$(ls build/libs/*-all.jar | head -n1)")"
rm -rf ../dist && mkdir -p ../dist
jpackage --type app-image --name MJLLauncher --input build/libs \
  --main-jar "$JAR" --dest ../dist --app-version "${VERSION:-1.0.0}" --icon "$ICON"
