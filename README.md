# MJL Launcher

A Minecraft launcher with support for every mod loader, including LiteLoader. Written in C++ with Qt 6.

- **Website / downloads:** https://mjllauncher.kouereck.workers.dev/
- **Community Discord:** https://discord.gg/9NZxGGnGcH

## Features

- Vanilla, Fabric, Forge, NeoForge, Quilt and LiteLoader
- Windows installer (multi-language) and Linux AppImage
- macOS build in development

> The project is in an early rebuild. The window and mod loader selector exist; downloading and launching the game are still being written.

## Building

### Requirements

- CMake 3.21 or newer
- A C++20 compiler (MSVC 2022, GCC 11+ or Clang 14+)
- Qt 6 (Widgets and Network)

### Windows

From an "x64 Native Tools Command Prompt for VS 2022":

```
cmake -S . -B build -DCMAKE_PREFIX_PATH=C:\Qt\6.7.3\msvc2019_64
cmake --build build --config Release
```

The executable ends up in `build\Release\MJLLauncher.exe`.

### Linux

```
cmake -S . -B build -G Ninja -DCMAKE_BUILD_TYPE=Release
cmake --build build
./build/MJLLauncher
```

## Packaging

Releases are built by GitHub Actions (`.github/workflows/build.yml`).

| Platform | Output | Tooling |
|----------|--------|---------|
| Windows  | `MJLLauncher-Setup.exe` | `windeployqt` and Inno Setup (`installer/mjl.iss`) |
| Linux    | `MJLLauncher-*.AppImage` | `linuxdeploy` with the Qt plugin |

Pushing a tag such as `v3.0.0` builds both and attaches them to a GitHub Release.

## Project layout

```
.github/workflows/   CI: Windows installer and Linux AppImage
installer/           Inno Setup script
packaging/           .desktop file and icon for the AppImage
src/                 Launcher source
CMakeLists.txt
```

## Roadmap

- [ ] Load the Mojang version manifest
- [ ] Download versions, libraries and assets
- [ ] Launch the game
- [ ] Mod loader installers (Fabric, Forge, NeoForge, Quilt, LiteLoader)
- [ ] Account login
- [ ] macOS build

## Contributing

Issues and pull requests are welcome. Join the Discord to talk about ideas first.

## License

Not chosen yet. Add a `LICENSE` file before accepting contributions.
