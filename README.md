# homebrew-tap

Official Homebrew tap for [macintize](https://github.com/marinegundoctor/macintize).

## Install

```zsh
brew install --cask marinegundoctor/tap/macintize
```

## Upgrade

```zsh
brew upgrade --cask macintize
```

## Uninstall

```zsh
brew uninstall --cask macintize
```

To also remove macintize's own preferences, caches, logs, and undo ledger:

```zsh
brew uninstall --zap --cask macintize
```

## Gatekeeper Note

Builds are currently ad-hoc signed while Apple Developer Program verification is pending. If macOS flags the first launch, run:

```zsh
xattr -cr /Applications/macintize.app
```
