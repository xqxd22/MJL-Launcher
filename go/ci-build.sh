#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
OS="$1"; OUT=../dist/MJLLauncher/MJLLauncher; [ "$OS" = windows ] && OUT="$OUT.exe"
rm -rf ../dist && mkdir -p ../dist/MJLLauncher
go build -ldflags "-s -w" -o "$OUT" .
