#!/usr/bin/env bash
# PyInstaller. Entry file is main.py.
set -euo pipefail
cd "$(dirname "$0")"
OS="$1"; ICON=()
[ "$OS" = windows ] && ICON=(--icon ../assets/mjl.ico)
[ -f requirements.txt ] && pip install -r requirements.txt
pip install pyinstaller
rm -rf ../dist
pyinstaller --noconfirm --onedir --windowed --name MJLLauncher "${ICON[@]}" --distpath ../dist main.py
