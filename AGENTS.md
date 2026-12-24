# dotfiles

Nix-managed dotfiles for my machines. Each has its own directory with the same internal layout.

| Directory  | Machine               | Platform               | Management                            |
| ---------- | --------------------- | ---------------------- | ------------------------------------- |
| `caro/`    | macOS (Apple Silicon) | `aarch64-darwin`       | `nix-darwin` + Home Manager + Homebrew|
| `air/`     | macOS (Apple Silicon) | `aarch64-darwin`       | `nix-darwin` + Home Manager + Homebrew|
| `spectre/` | NixOS on WSL2         | `x86_64-linux`         | NixOS modules + Home Manager          |
| `lab/`     | Headless ARM Linux    | `aarch64-linux`        | Standalone Home Manager               |

## Directory layout

```
<machine>/
├── .config/            # optional XDG config files managed via GNU stow
└── nix/
    ├── flake.nix       # machine-specific system or standalone Home Manager config
    ├── flake.lock
    └── home-manager/
        ├── default.nix # imports all modules below
        ├── git.nix
        ├── zsh.nix
        ├── tmux.nix
        └── *.nix       # one file per program
```

## Applying changes

```zsh
nixup    # rebuild with locked deps (darwin-rebuild switch --flake .#<machine>)
flakeup  # update flake.lock then rebuild
```

After `nixup`, re-stow if any `.config/` files changed:

```zsh
cd ~/.dotfiles/<machine> && stow -d .config -t ~/.config .
```

On `lab`, `nixup` runs standalone `home-manager switch --flake ~/.dotfiles/lab/nix#lab`
without `sudo`; `flakeup` updates its lockfile first. There is no `lab/.config`
directory or Stow step. See `lab/README.md` for bootstrap and backup instructions.

When testing on `lab` through an SSH heredoc, give `pi -p` and `omp -p`
`</dev/null`: they otherwise read the rest of the script as prompt input and may
act on it. For throwaway TUI probes use `tmux -f /dev/null -L <name>`; the normal
config restores saved sessions. Commit a changed `flake.nix` together with its
`flake.lock`, or `lab` re-locks on switch.

A connected Herdr client starts its own server on `lab` whenever none is running;
run `herdr machine disable <id>` before handing over to the `herdr` user service,
then re-enable it. `lab` systemd user services start without the Nix `PATH`.
`ssh lab` goes over Tailscale; see `lab/README.md`.

### OMP upgrades

Keep the OMP release pins in `caro`, `air`, and `lab` synchronized; macOS ARM64
and Linux ARM64 use different release assets and hashes. Review every intervening
release's breaking changes against extensions and skills before activation.
Check `command -v omp` and its symlink target: a `~/.local/bin/omp` override can
shadow the Home Manager package. Keep any temporary Nix override GC-rooted.
Verify with `omp --smoke-test`, a fresh `omp skill list "$PWD" --json`, and an
actual no-prompt TUI launch; `--version`/`--help` alone do not load bundled workers.
`--smoke-test` must print `smoke-test: ok`: a stripped Linux binary degrades to
bare Bun, which exits 0 and prints Bun's help.
Do not update unrelated flake inputs for a pinned-binary upgrade.

## Agent skills

- `.agents/skills/ide-theme-change/` — use for IDE, terminal, OMP/Pi, tmux, Neovim, Zed, and agent UI theme work.
- `.agents/skills/session-retrospective/` — use at session wrap-up to capture durable repo-specific lessons in `AGENTS.md` or existing skills.
- `.agents/skills/adversarial-reviewer/` — review changes for failure modes, maintainability and security. Distinguish confirmed issues from assumptions.

## Where to put things

**home-manager module** — preferred for anything with a `programs.<tool>` module in home-manager. One file per program, imported in `default.nix`. Use `extraConfig` for settings the module doesn't expose natively.

When changing duplicated macOS Home Manager modules, check both `caro/` and `air/`; mirror machine-independent fixes when requested or clearly applicable.

Shell helpers for the `second-brain` Obsidian vault live in both macOS zsh modules (`caro/nix/home-manager/zsh.nix` and `air/nix/home-manager/zsh.nix`). The vault is discovered under `~/Library/CloudStorage/*/My Drive/second-brain`; check the vault's Obsidian Git plugin config before changing helper behavior.
Herdr is Home Manager managed on both `caro` and `air`, in `<machine>/nix/home-manager/herdr.nix`. Keep Pi/OMP Herdr integrations declarative by sourcing the official assets from `pkgs.herdr.src` in the existing `pi.nix`/`omp.nix` modules rather than running `herdr integration install`, which mutates runtime config. Mirror Herdr changes to both machines' `herdr.nix`/`tmux.nix`/`omp.nix`/`pi.nix` unless the change is explicitly machine-specific.
The `caro` macOS account is currently `duy.nguyen` (not the legacy `duynguyen`). Keep `system.primaryUser`, the Home Manager and nix-darwin user keys, `/Users/...` home path, `nix.settings.trusted-users`, and `nix-homebrew.user` synchronized when migrating this machine again.

**stow** — for tools not supported by home-manager (e.g. Zed). Put config under `<machine>/.config/<tool>/`. Zed `settings.json` is intentionally machine-local and ignored; keep shared Zed config limited to tracked files like `keymap.json` unless the user asks otherwise.

**`homebrew.brews` / `homebrew.casks`** — for GUI apps and tools not in nixpkgs.

**`~/.secrets/`** — sensitive env vars and internal corporate hostnames/tailnet URLs (e.g. `~/.secrets/beszel`, mode `0600`), sourced by zsh or launchd wrappers. Never committed; keep internal hostnames out of tracked dotfiles.

**Tern** — Caro trial via the official self-updating installer, outside Nix.
`caro/tern/settings.json` is a first-run seed, not a live sync. Tern rewrites
`~/Library/Application Support/Tern/settings.json`; quit it and back up existing
settings before merging individual preferences and keybindings. Never copy the
whole live file into Git. Leave theme overrides unset to inherit OMP's
`theme.dark` and `theme.light` from `~/.omp/agent/config.yml`. Test custom keys
in an isolated desktop window: `tern shot` and `tern serve` use defaults.
Ctrl+D sends EOF on terminal grids and closes the pane elsewhere, including Find.
For fresh Studio work from Tern, use `~/.dotfiles/caro/tern/tern-studio Projects/repo 'prompt'`
after verifying the Studio checkout. Paths are absolute or relative to Studio's
home. Omit the prompt for interactive OMP. This opens a new remote session,
not a checkout or conversation transfer. Reattach with `tern remote attach studio 1`
and select the printed session; don't relaunch if only the viewer failed.

## Homebrew note

`caro` and `air` pin Homebrew via a `brew-src` flake input to avoid a patched-brew compatibility bug. If adding a new macOS machine, copy this pattern from `air/nix/flake.nix`.
Note that this macOS Homebrew pattern does not apply to `lab` (headless ARM Linux) or `spectre` (NixOS), which manage packages purely via Nix and Home Manager without Homebrew.
For third-party taps on Homebrew versions with tap trust checks, prefer `brew trust --tap <tap>` (stored in `~/.homebrew/trust.json`) over the deprecated `HOMEBREW_NO_REQUIRE_TAP_TRUST`. Remember nix-darwin's Homebrew activation runs under `sudo` and does not inherit `environment.variables`; put activation-only Homebrew env vars under `homebrew.onActivation.extraEnv`.
If `nixup` fails in Homebrew Bundle with `google-chrome` reporting an existing
App under `/opt/homebrew/Caskroom`, Chrome's self-updater may have advanced
`/Applications/Google Chrome.app` while the cask receipt stayed old. Close
Chrome, repair the cask with an administrator-authorized reinstall, and avoid
`--zap` so the browser profile is preserved.
