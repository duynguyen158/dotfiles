# air

## Update system after changes

1. Run

```zsh
nixup
```

to sync Nix packages and configs. On this machine `nixup` also updates the flake inputs. To rebuild without updating them, run

```zsh
cd ~/.dotfiles/air/nix
sudo darwin-rebuild switch --flake .#air
```

2. Run

```zsh
cd ~/.dotfiles/air
stow -d .config -t ~/.config .
```

to sync `.config` dotfiles.

## Set up a new machine

Install Nix, then run

```zsh
cd ~/.dotfiles/air/nix
sudo nix --extra-experimental-features "nix-command flakes" run nix-darwin/master#darwin-rebuild -- switch --flake .#air
```

`nixup` works after that. Don't forget the `stow` step above.

## Troubleshooting

### `unknown or unsupported macOS version`

Homebrew is too old for your macOS. Update the flake inputs and rebuild:

```zsh
cd ~/.dotfiles/air/nix
nix flake update
sudo darwin-rebuild switch --flake .#air
```
