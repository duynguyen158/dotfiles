# dotfiles

Nix-managed dotfiles for my machines. Each has its own directory with the same internal layout.

| Directory  | Machine               | Platform         | Management                             |
| ---------- | --------------------- | ---------------- | -------------------------------------- |
| `caro/`    | macOS (Apple Silicon) | `aarch64-darwin` | `nix-darwin` + Home Manager + Homebrew |
| `air/`     | macOS (Apple Silicon) | `aarch64-darwin` | `nix-darwin` + Home Manager + Homebrew |
| `spectre/` | NixOS on WSL2         | `x86_64-linux`   | NixOS modules + Home Manager           |
| `lab/`     | Headless ARM Linux    | `aarch64-linux`  | Standalone Home Manager                |

## Before every commit or push

This repo is public. Run `.agents/skills/adversarial-reviewer/` on the full diff
and commit message; its privacy pass is `.agents/skills/privacy/`. They are one
gate: neither is done without the other. Do the same before reporting a change
to tracked files or a live machine as finished.

Check that `git status` is clean after committing and before pushing: rewritten
`flake.lock` files are easily left out.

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

The aliases differ per machine; `zsh.nix` is authoritative.

| Machine | `nixup`                     | `flakeup`            |
| ------- | --------------------------- | -------------------- |
| `caro`  | rebuild with locked inputs  | update inputs only   |
| `air`   | update inputs, then rebuild | none                 |
| `lab`   | rebuild with locked inputs  | update, then rebuild |

After rebuilding a Mac, re-stow if any `.config/` files changed:

```zsh
cd ~/.dotfiles/<machine> && stow -d .config -t ~/.config .
```

## Where to put things

- **Home Manager module**: preferred for anything with `programs.<tool>`. One
  file per program, imported in `default.nix`. Use `extraConfig` for settings the
  module doesn't expose.
- **stow**: tools Home Manager doesn't support (e.g. Zed), under
  `<machine>/.config/<tool>/`. Zed `settings.json` is machine-local and ignored;
  keep shared Zed config to tracked files like `keymap.json` unless asked.
- **`homebrew.brews` / `homebrew.casks`**: GUI apps and tools not in nixpkgs.
- **`~/.secrets/`**: sensitive environment variables and private hostnames
  (mode `0600`), sourced by zsh or launchd wrappers. Never committed.

When changing duplicated Mac modules, check both `caro/` and `air/`; mirror
machine-independent fixes when requested or clearly applicable.

Herdr is Home Manager managed in `<machine>/nix/home-manager/herdr.nix`. Source
the OMP Herdr integration from `pkgs.herdr.src` in `omp.nix`; do not
run `herdr integration install`, which mutates runtime config. Mirror Herdr
changes across both Macs unless they are machine-specific.

## Writing READMEs

READMEs are for people and should read like the user wrote them;
`spectre/README.md` is the model. Short, plain sentences. "You" and imperatives.
Numbered steps, a command block, then what it does. Headings named after the
task. Only what someone needs to do the task. Agent guidance goes here or in a
skill, never in a README.

## Shared OMP skills

`shared/skills/` is a public library, not guidance for this checkout. Keep
project rules in `.agents/skills/`. Each shared skill has one instruction-only
`SKILL.md` with a matching `name` and a specific `description`. Put it under
`shared/skills/<collection>/<name>/` with a name unique across collections.
Check discovery outside a repo and alongside project
skills. Don't depend on same-name skills merging or on contributors having
user skills installed.

Promote a lesson only when it applies across independent projects or reflects
an explicit general preference. Propose changes to the source, not installed
copies. Keep local policy, private examples and one-off history out.

## Agent skills

- `.agents/skills/adversarial-reviewer/`: before every commit, push or finished change.
- `.agents/skills/privacy/`: whenever writing anything tracked, and inside every review.
- `.agents/skills/lab/`: changing `lab/` or running anything on that machine.
- `.agents/skills/macos/`: changing `caro/` or `air/`, Homebrew, Tern, vault helpers.
- `.agents/skills/omp-upgrade/`: bumping the pinned OMP release or a broken `omp`.
- `.agents/skills/ide-theme-change/`: IDE, terminal, OMP, tmux, Neovim, Zed and agent UI themes.
- `.agents/skills/session-retrospective/`: capturing durable lessons at session wrap-up.
