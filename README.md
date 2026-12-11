# haplydev/homebrew-tap

Homebrew tap for [Hagos](https://hagos.dev). macOS only.

## Install

```sh
brew install --cask haplydev/tap/hagos
```

This adds the tap and installs the cask in one step. To add the tap alone:

```sh
brew tap haplydev/tap
brew install --cask hagos
```

Then run:

```sh
hagos setup
hagos watch --install
hagos doctor
```

## Upgrade

```sh
brew upgrade --cask hagos
hagos setup
```

Run `hagos setup` after each upgrade. It puts the new skill, scripts and mods in place and restarts Hagos' services.

## Uninstall

Turn the services off first. Claude Code reaches the API through the Hagos usage proxy, so it stops working if you remove Hagos while the proxy is on.

```sh
hagos usage --uninstall && hagos watch --uninstall
brew uninstall --cask hagos
brew untap haplydev/tap
```

## For maintainers

GoReleaser writes the files in `Casks/` on each Hagos release. Do not edit them by hand.
