# homebrew-tap

Homebrew tap for [swapenv](https://github.com/reduan2660/swapenv) — switch and sync your environment conveniently.

## Install

```zsh
brew install --cask reduan2660/tap/swapenv
```

## Upgrade

```zsh
brew upgrade --cask swapenv
```

## macOS Gatekeeper

macOS may block the binary since it's not yet code-signed. We're working on getting an Apple Developer certificate to sign future releases. In the meantime:

```zsh
xattr -d com.apple.quarantine $(which swapenv)
```
