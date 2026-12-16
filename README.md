# homebrew-tap

Homebrew tap for KimseungMoo's macOS apps and CLI tools.

## Install

```bash
# GUI apps (Casks)
brew install --cask KimseungMoo/tap/agy-usage

# CLI / background services (Formulas)
brew install KimseungMoo/tap/dgen1-companion
```

Or tap and trust first:

```bash
brew tap KimseungMoo/tap
brew trust KimseungMoo/tap
brew install --cask agy-usage
brew install dgen1-companion
```

## Available Casks

| Cask | Description | Repository |
| --- | --- | --- |
| `agy-usage` | Menu bar app for checking Antigravity and Codex quota usage on demand | [KimseungMoo/agy-usage](https://github.com/KimseungMoo/agy-usage) |

## Available Formulas

| Formula | Description | Repository |
| --- | --- | --- |
| `dgen1-companion` | Mac HUD server and quick-reply companion for dGEN1 + Orca | [KimseungMoo/dgen1-companion](https://github.com/KimseungMoo/dgen1-companion) |
