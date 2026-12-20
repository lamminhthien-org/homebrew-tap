# lamminhthien-org Homebrew Tap

Official Homebrew tap for desktop apps from [lamminhthien-org](https://github.com/lamminhthien-org) — including **Postman Lightweight** and **Git Studio** (macOS Casks & Linux Formulas).

## Setup

```bash
brew tap lamminhthien-org/tap
```

## Available Apps

| App | Description | macOS (Cask) | Linux (Formula) | Repository |
| --- | --- | --- | --- | --- |
| **Postman Lightweight** | Lightweight Tauri wrapper for Postman Web with a native Rust localhost/CORS proxy bridge | `brew install --cask lamminhthien-org/tap/postman-lightweight` | `brew install lamminhthien-org/tap/postman-lightweight` | [postman-lightweight-rust-tauri](https://github.com/lamminhthien-org/postman-lightweight-rust-tauri) |
| **Git Studio** | Fast, cross-platform Git client built with Rust & Tauri v2 | `brew install --cask lamminhthien-org/tap/git-studio` | `brew install lamminhthien-org/tap/git-studio` | [git_studio_rust_tauri](https://github.com/lamminhthien-org/git_studio_rust_tauri) |

## Postman Lightweight

### macOS (Apple Silicon & Intel)

```bash
brew tap lamminhthien-org/tap
brew install --cask postman-lightweight
```

### Linux (x86_64 & ARM64 AppImage)

```bash
brew tap lamminhthien-org/tap
brew install postman-lightweight
```

## Git Studio

### macOS (Apple Silicon & Intel)

```bash
brew tap lamminhthien-org/tap
brew install --cask git-studio
```

### Linux (x86_64 & ARM64 AppImage)

```bash
brew tap lamminhthien-org/tap
brew install git-studio
```

## Upgrade

```bash
brew update
brew upgrade --cask postman-lightweight
brew upgrade --cask git-studio
```
