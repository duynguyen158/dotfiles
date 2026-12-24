# caro

## Update system after changes

1. Run

```zsh
nixup
```

to sync Nix packages and configs with the versions already locked.

2. Run

```zsh
cd ~/.dotfiles/caro
stow -d .config -t ~/.config .
```

to sync `.config` dotfiles.

## Get newer package versions

Run

```zsh
flakeup
```

to update `flake.lock`, then `nixup` to apply it.

## Set up a new machine

[Install Nix](https://dreamsofcode.io/blog/nix-darwin-my-favorite-package-manager-for-macos). Don't use the Determinate installer, it doesn't play well with nix-darwin. Then run

```zsh
cd ~/.dotfiles/caro/nix
sudo nix --extra-experimental-features "nix-command flakes" run nix-darwin/master#darwin-rebuild -- switch --flake .#caro
```

`nixup` and `flakeup` work after that. Don't forget the `stow` step above.

## Secrets

Put `.zshrc`-like files in `~/.secrets`, then open a new shell. They never go in this repo.

## Troubleshooting

### An update broke the build

If you haven't committed the new `flake.lock`, throw it away and rebuild:

```zsh
cd ~/.dotfiles
git restore caro/nix/flake.lock
nixup
```

If you have, find the last good one with `git log -- caro/nix/flake.lock`, then run `git checkout <commit> -- caro/nix/flake.lock` and `nixup`.

### The macOS account name changed

Update `primaryUser`, the Home Manager and nix-darwin users, the home path, `trusted-users` and `nix-homebrew.user` in `nix/flake.nix` before you rebuild. They all have to match.
