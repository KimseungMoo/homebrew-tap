# homebrew-tap

Homebrew tap for KimseungMoo's macOS apps and CLI tools.

## Install

```bash
# GUI apps (Casks)
brew install --cask KimseungMoo/tap/agy-usage
brew install --cask KimseungMoo/tap/token-trot
brew install --cask KimseungMoo/tap/menubar-motto

# CLI / background services (Formulas)
brew install KimseungMoo/tap/dgen1-companion
```

Or tap and trust first:

```bash
brew tap KimseungMoo/tap
brew trust KimseungMoo/tap
brew install --cask agy-usage
brew install --cask token-trot
brew install --cask menubar-motto
brew install dgen1-companion
```

## Available Casks

| Cask | Description | Repository |
| --- | --- | --- |
| `agy-usage` | Menu bar app for checking Antigravity and Codex quota usage on demand | [KimseungMoo/agy-usage](https://github.com/KimseungMoo/agy-usage) |
| `token-trot` | Menu bar app for tracking local AI token usage | [KimseungMoo/TokenTrot](https://github.com/KimseungMoo/TokenTrot) |
| `menubar-motto` | Display a motto in the macOS menu bar | [KimseungMoo/menubar-motto](https://github.com/KimseungMoo/menubar-motto) |

## Available Formulas

| Formula | Description | Repository |
| --- | --- | --- |
| `dgen1-companion` | Mac HUD server and quick-reply companion for dGEN1 + Orca | [KimseungMoo/dgen1-companion](https://github.com/KimseungMoo/dgen1-companion) |
