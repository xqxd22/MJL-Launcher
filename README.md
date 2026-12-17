# MJL Launcher build setup

GitHub Actions builds a **Windows installer** (Inno Setup, 13 languages) and a **Linux AppImage**
for every language implementation in this repo.

## How it works
1. Each language lives in its own folder (`java/`, `cpp/`, `rust/`, `go/`, `python/`, `csharp/`).
2. A folder is built only if it contains a `ci-build.sh`. Delete a folder you don't use.
3. `ci-build.sh <windows|linux>` must leave the finished app in `dist/MJLLauncher/`
   with an executable called `MJLLauncher` (`MJLLauncher.exe` on Windows).
4. The workflow wraps that folder with `installer/mjl.iss` and `packaging/appimage/`.

The `ci-build.sh` files are templates. Change the project details (jar name, binary name, entry file) to match yours.

## Releasing
    git tag v1.2.0
    git push --tags

The `release` job attaches every setup and AppImage to a GitHub Release named after the tag.
Other pushes and pull requests build and upload the files as workflow artifacts only.

## Adding a language
Add a folder with a `ci-build.sh`, and a toolchain step in `.github/workflows/build.yml`
if the runner doesn't have it. Everything else is automatic.

## Languages
- Windows setup: edit the `[Languages]` list in `installer/mjl.iss` (Inno Setup's official translations).
- Linux: `packaging/appimage/mjl.desktop` holds the translated descriptions.
