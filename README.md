# haplydev/homebrew-tap

Homebrew tap for haplydev apps.

| App | Install | Platform |
| --- | --- | --- |
| [Hagos](#hagos) | `brew install --cask haplydev/tap/hagos` | macOS |

## Using the tap

Install an app by its full name. This adds the tap and installs the app in one step:

```sh
brew install --cask haplydev/tap/<app>
```

Or add the tap first, then use the short name:

```sh
brew tap haplydev/tap
brew install --cask <app>
```

Upgrade with `brew upgrade --cask <app>`. When you have removed all apps from the tap, remove the tap with `brew untap haplydev/tap`.

## Hagos

[Hagos](https://hagos.dev) starts coding agents in Herdr, one git worktree per task.

### Install

```sh
brew install --cask haplydev/tap/hagos
hagos setup
hagos watch --install
hagos doctor
```

`hagos setup` also turns on the usage proxy, which Claude Code then uses to reach the API.

### Upgrade

```sh
brew upgrade --cask hagos
hagos setup
```

Run `hagos setup` after each upgrade. It puts the new skill, scripts and mods in place and restarts Hagos' services.

### Uninstall

Turn the services off first. Claude Code reaches the API through the Hagos usage proxy, so it stops working if you remove Hagos while the proxy is on.

```sh
hagos usage --uninstall && hagos watch --uninstall
brew uninstall --cask hagos
```

## For maintainers

Each app's release writes its file in `Casks/` with GoReleaser. Do not edit these files by hand; change the `.goreleaser.yaml` in the app's repo instead. When you add an app, add it to the table and give it a section like the one for Hagos. Keep each app section in sync with the `caveats` in its GoReleaser config.
