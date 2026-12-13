# Mole — macOS GUI

[![Release](https://img.shields.io/github/v/release/alien177122/Mole-app)](https://github.com/alien177122/Mole-app/releases)
[![Platform](https://img.shields.io/badge/platform-macOS%2014%2B-blue)](https://github.com/alien177122/Mole-app)
[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](LICENSE)

> **Based on [tw93/Mole](https://github.com/tw93/Mole).** This is a native macOS GUI wrapper built on top of the original Mole CLI — taken from tw93/Mole and enhanced with a minimalist terminal-inspired interface, light/dark theme, 7 languages, and a native app experience. All core cleanup/optimization logic belongs to the original project and its authors.

A native macOS application wrapping the [Mole](https://github.com/tw93/Mole) CLI — deep clean, uninstall apps, optimize, analyze disk usage, and monitor system health in real time.

## ✨ Features

- **Deep Clean** — free disk space: caches, logs, temp files, browser leftovers. Dry-run preview before deleting.
- **Uninstall** — remove apps completely with all leftovers (22+ locations).
- **Optimize** — refresh caches, services, DNS, Spotlight, permissions.
- **Analyze** — explore disk usage with drill-down into folders; large-file list with sizes.
- **Status** — live metrics: CPU, memory, disk, health score, uptime (auto-refresh every 3s).
- **Purge** — remove old project artifacts.
- **Menu bar icon** — quick access and health score.
- **Launch at login** and **notifications** when commands finish.
- **Light / Dark / System theme** with adaptive colors.
- **7 languages**: System, English, Russian, Spanish, French, German, Chinese.
- **Russian translation** of command output.

## 📸 Screenshots

> _Add screenshots here._

## 📋 Requirements

- macOS 14+
- [Mole CLI](https://github.com/tw93/Mole) installed: `brew install mole`

## 🚀 Installation

### Download release

Grab the latest `.zip` from [Releases](https://github.com/alien177122/Mole-app/releases), unzip, and move `Mole.app` to `/Applications`.

### Build from source

```bash
git clone https://github.com/alien177122/Mole-app.git
cd Mole-app
swift build -c release
# Bundle .app (see release script in repo)
```

## 🖥 Usage

Launch `Mole` from `/Applications` or Spotlight. Pick a section in the sidebar:

| Section | Command |
|---|---|
| Dashboard | overview + quick navigation |
| Clean | `mo clean` (dry-run by default) |
| Uninstall | `mo uninstall` |
| Optimize | `mo optimize` |
| Analyze | `mo analyze --json` with drill-down |
| Status | `mo status` (live) |
| Purge | `mo purge` |

Each section has a **Run** (dry-run) and **Execute** (real) button. Preview first, then execute.

## 🌐 Localization

Switch language in the sidebar (bottom-left). Output of commands is translated when Russian is selected.

## 🏗 Architecture

- SwiftUI, macOS 14+
- Wraps the `mo` CLI via `Process`, streams stdout/stderr.
- Resources bundled for localization.

## 📄 License

MIT (app wrapper). Mole CLI is GPL-3.0 — see [tw93/Mole](https://github.com/tw93/Mole).

## 🙏 Credits

- Original project: [tw93/Mole](https://github.com/tw93/Mole) (GPL-3.0) — all cleanup/optimization logic.
- This repository: native macOS GUI wrapper, terminal-inspired design, themes, localization.