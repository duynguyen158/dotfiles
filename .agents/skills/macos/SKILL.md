---
name: macos
description: Use when changing caro/ or air/, rebuilding a Mac, fixing Homebrew, configuring Tern, or editing the Obsidian vault shell helpers.
---

# Rebuild a Mac without updating its inputs

On `caro`, use `nixup`. On `air`, that same command updates the inputs first.
To keep the versions in the lockfile, run this from `air/nix`:

```sh
sudo darwin-rebuild switch --flake .#air
```

## Rename an account

On a `caro` account rename, keep `system.primaryUser`, the Home Manager and
nix-darwin user keys, the home path, `nix.settings.trusted-users` and
`nix-homebrew.user` in sync.

## Homebrew

- Both Macs pin Homebrew with a `brew-src` flake input to avoid a patched-brew
  compatibility bug. Copy the pattern from `air/nix/flake.nix` for a new Mac.
  It does not apply to the Linux machines.
- For third-party taps prefer `brew trust --tap <tap>` over the deprecated
  `HOMEBREW_NO_REQUIRE_TAP_TRUST`.
- Homebrew activation runs under `sudo` and does not inherit
  `environment.variables`; use `homebrew.onActivation.extraEnv`.
- If `google-chrome` fails in Homebrew Bundle with an existing App, Chrome's
  self-updater may have moved past the cask receipt. Close Chrome, reinstall the
  cask with administrator approval, and do not `--zap` (keeps the profile).

## Vault shell helpers

They live in both Mac `zsh.nix` files. Check the vault's Obsidian Git plugin
config before changing their behavior.

## Tern

Installed by its own self-updating installer, outside Nix.
`caro/tern/settings.json` is a first-run seed, not a live sync. Quit Tern and
back up `~/Library/Application Support/Tern/settings.json` before merging
individual preferences or keybindings;
never copy the whole live file into Git. Leave theme overrides unset so it
inherits OMP's `theme.dark` and `theme.light`. Test custom keys in an isolated
desktop window: `tern shot` and `tern serve` use defaults. Ctrl+D sends EOF on
terminal grids and closes the pane elsewhere, including Find.
