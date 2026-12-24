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

## Sleep

This Mac doesn't go to sleep while it's plugged in with the lid open. The screen still turns off, and on battery nothing changes.

## Herdr app

`nixup` installs the Herdr app and herdr-core, set up to look and act like Ghostty with Herdr. With the app open, run

```zsh
herdr-app-sync
```

to apply the shortcuts and layout. Run it again after the app updates itself.

The main `ctrl+a` shortcuts work like in Herdr. Some are missing, including copy mode and resize mode.

The `ghostty` layout is rebuilt every time, so duplicate it in the app before you change it.

To see another machine's terminals in the app, run

```zsh
hc machine add <host>
```

To get a newer herdr-core, change the version and hash in `nix/home-manager/herdr-app.nix`, and in `lab/nix/home-manager/herdr-core.nix` if you use it with lab.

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
