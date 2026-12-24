# lab

Home Manager on an ARM Linux box without a screen. No Homebrew, no GUI apps and no `stow`: everything is in `nix/home-manager`.

## Update system after changes

Run

```zsh
nixup
```

to sync packages and configs with the versions already locked. To get newer versions, run

```zsh
flakeup
```

## Set up a new machine

1. Install the system `zsh` and Nix. These are the only steps that need `sudo`.

```zsh
sudo apt install zsh
chsh -s /usr/bin/zsh
sh <(curl -L https://nixos.org/nix/install) --daemon
```

2. Turn on flakes by adding this to `~/.config/nix/nix.conf`:

```text
experimental-features = nix-command flakes
```

3. Open a new shell and run

```zsh
git clone https://github.com/duynguyen158/dotfiles.git ~/.dotfiles
cd ~/.dotfiles/lab/nix
nix run .#home-manager -- switch --flake .#lab -b pre-lab
```

to apply the config. Files it would have overwritten are kept as `*.pre-lab`. Look through them: your new `.zshrc` won't load things the old one did, like `nvm` or `pyenv`.

4. Run `exec zsh`. `nixup` and `flakeup` work after that.

## Secrets and commit signing

Put secrets in `~/.secrets`. To sign commits, your SSH agent needs the private half of the key in `git.nix`. Neither ever goes in this repo. If you forward your agent instead, remember that anyone with root on the machine can use it.

## Herdr

Herdr starts on boot. Rebuilds leave it running so your panes survive. After a Herdr upgrade, run

```zsh
systemctl --user restart herdr
```

when you can afford to lose your panes.

To open it from another machine, run

```zsh
herdr --remote <host> --session lab
```

The Herdr desktop and phone apps use a separate program, herdr-core, which `nixup` installs too. It starts by itself when an app connects. Sessions started in one don't show up in the other.

## How it differs from the Macs

- Night Owl is always dark. There's no system appearance to follow.
- VimTeX compiles LaTeX but can't show you the PDF.
- Herdr comes from its own release, not from nixpkgs.
