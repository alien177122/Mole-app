# Mole (macOS GUI)

A native macOS app wrapping the [Mole](https://github.com/tw93/Mole) CLI — deep clean, uninstall, optimize, analyze disk, and monitor system health.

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

## License

MIT (app wrapper). Mole CLI is GPL-3.0.