#!/usr/bin/env bash
# Cargo project. Set BIN to your crate's binary name.
set -euo pipefail
cd "$(dirname "$0")"
OS="$1"; BIN="${BIN:-mjl-launcher}"
cargo build --release
rm -rf ../dist && mkdir -p ../dist/MJLLauncher
if [ "$OS" = windows ]; then cp "target/release/$BIN.exe" ../dist/MJLLauncher/MJLLauncher.exe
else cp "target/release/$BIN" ../dist/MJLLauncher/MJLLauncher; fi
