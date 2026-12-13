# Mole (macOS GUI)

> **Based on [tw93/Mole](https://github.com/tw93/Mole).** This is a native macOS GUI wrapper built on top of the original Mole CLI — taken from tw93/Mole and enhanced with a minimalist terminal-inspired interface, an orange accent theme, and a native app experience. All core cleanup/optimization logic belongs to the original project and its authors.

A native macOS app wrapping the [Mole](https://github.com/tw93/Mole) CLI — deep clean, uninstall, optimize, analyze disk, and monitor system health.

Features: Russian/English localization, menu bar icon, launch at login, notifications, large-file list view, adaptive layout.

Minimalist terminal-inspired UI with an orange accent. Runs real `mo` commands and streams output in-app.

## Requirements

- macOS 14+
- [Mole CLI](https://github.com/tw93/Mole) installed (`brew install mole`)
- Xcode / Swift 6 toolchain

## Build

```bash
swift build -c release
open .build/release/MoleGUI
```

Or build an `.app` bundle:

```bash
swift build -c release
mkdir -p Mole.app/Contents/MacOS Mole.app/Contents/Resources
cp .build/release/MoleGUI Mole.app/Contents/MacOS/Mole
# add Info.plist + AppIcon.icns
open Mole.app
```

## Credits

- Original project: [tw93/Mole](https://github.com/tw93/Mole) (GPL-3.0) — all cleanup, uninstall, optimize, analyze and monitoring logic.
- This repository: native macOS GUI wrapper, terminal-inspired design, orange theme — built on top of the original.

## License

MIT (app wrapper). Mole CLI is GPL-3.0.