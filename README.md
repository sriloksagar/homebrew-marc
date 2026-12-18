# homebrew-marc

Official Homebrew tap for [MARC — Multi Audio Routing Control](https://github.com/sriloksagar/MARC).

## Install

```bash
brew install --cask sriloksagar/marc/marc
xattr -cr /Applications/MARC.app
```

> MARC is ad-hoc signed (`xattr -cr /Applications/MARC.app` clears the macOS Gatekeeper quarantine flag, or install with `--no-quarantine`).
