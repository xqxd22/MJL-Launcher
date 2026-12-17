#!/usr/bin/env bash
# CMake project whose executable target is named MJLLauncher.
set -euo pipefail
cd "$(dirname "$0")"
OS="$1"
cmake -S . -B build -DCMAKE_BUILD_TYPE=Release
cmake --build build --config Release
rm -rf ../dist && mkdir -p ../dist/MJLLauncher
if [ "$OS" = windows ]; then cp build/Release/MJLLauncher.exe ../dist/MJLLauncher/
else cp build/MJLLauncher ../dist/MJLLauncher/; fi
