#!/usr/bin/env bash
# .NET, self-contained so users need no runtime.
set -euo pipefail
cd "$(dirname "$0")"
OS="$1"; RID=linux-x64; [ "$OS" = windows ] && RID=win-x64
rm -rf ../dist
dotnet publish -c Release -r "$RID" --self-contained true -p:AssemblyName=MJLLauncher -o ../dist/MJLLauncher
