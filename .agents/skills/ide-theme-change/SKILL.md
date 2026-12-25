---
name: ide-theme-change
description: Changing, reviewing, or debugging IDE, terminal, OMP, tmux, Neovim, Zed, or agent UI themes in this dotfiles repo.
condition: User mentions colors, dark mode, light mode, Night Owl, code blocks, status lines, theme switching, or visual contrast.
---

# Find the layer that paints the wrong color

If text looks right in a plain terminal but disappears inside tmux, compare
the same text in both places before changing the palette. If only the editor
selection disappears, start with the editor’s selection colors. Check the
result where the reader saw the problem, in both light and dark modes.

## Repository conventions

- Theme config is machine-scoped. Prefer the active machine directory (`air/`, `caro/`, or `spectre/`) rather than global ad-hoc files.
- On macOS machines, Home Manager modules are preferred for managed config:
  - `air/nix/home-manager/omp.nix` — OMP theme files and extensions.
  - `air/nix/home-manager/tmux.nix` — tmux status/theme switching and dark-notify glue.
  - `air/nix/home-manager/nvim.nix` and local theme plugin dirs — Neovim colors.
  - `air/.config/zed/` — Zed config via stow when no Home Manager module is used.
  - `air/nix/home-manager/herdr-app.nix` — Herdr desktop app themes and font; keep them in step with `ghostty.nix` and `herdr.nix`. Check the running app with `herdr-app status` and `herdr-app shot <file.png>`.
- Mirror `air` changes to `caro` only when the user explicitly wants both machines updated or the affected config is clearly duplicated and machine-independent.

## Required source-of-truth check

Before changing a named theme, find and read the upstream theme files from the creator or canonical project. Do not invent a palette from screenshots.

For Night Owl / Light Owl, use Sarah Drasner's official VS Code theme repo:

- Dark: `https://raw.githubusercontent.com/sdras/night-owl-vscode-theme/main/themes/Night%20Owl-color-theme.json`
- Light: `https://raw.githubusercontent.com/sdras/night-owl-vscode-theme/main/themes/Night%20Owl-Light-color-theme.json`

Map exact upstream colors where the target UI has equivalent concepts:

- background / editor background
- foreground / editor foreground
- border / contrast border / panel border
- selection / active list item
- status bar background and foreground
- comments, keywords, functions, variables, strings, numbers, types/classes, operators, punctuation
- terminal ANSI colors when configuring terminal-like surfaces

Only derive colors when no upstream equivalent exists. In that case, derive from the closest upstream UI surface and state the mapping in the final response.

## OMP theme specifics

OMP custom themes live under `~/.omp/agent/themes` at runtime and are generated here from Home Manager files under `.omp/agent/theme-sources`.

OMP theme files require all current schema tokens. Validate generated JSON for:

- missing required `colors` keys
- extra unsupported `colors` keys
- variable references that are neither hex colors nor entries in `vars`

Resolve the schema from the pinned OMP release, not `main`. In v18.17.0 it lives
at `packages/tui/src/theme/theme-schema.json`; the older
`packages/coding-agent/src/modes/theme/theme-schema.json` path is obsolete.
The optional `terminal` section is not a new required color-token set.

OMP v18.17.0 enables `tui.colorfulMarkdown` by default, using `terminal.ansi`
or the terminal's palette for headings and emphasis. A changed Markdown hue
does not by itself mean Night Owl failed to load; check this setting before
changing the palette. Likewise, `display.shellVisualization` changes bash-card
presentation by default. Do not silently disable either feature during upgrades.

Key OMP mappings:

- `toolPendingBg`, `toolSuccessBg`, `toolErrorBg`: OMP-specific. Use upstream widget/panel/notification/editor surface colors, not arbitrary light/dark fills.
- `mdCodeBlock`: should usually be the normal readable foreground, not a semantic syntax color.
- `syntax*`: map from upstream token colors, not from terminal ANSI unless the target is terminal-specific.
- `statusLine*`: map from upstream status bar and terminal ANSI colors as appropriate.
- `dim`, `muted`, `toolOutput`, `mdLinkUrl`: check contrast. These are common sources of unreadable text.
- For OMP light themes, Light Owl's official gray/yellow/teal token colors can be too low-contrast on `#f0f0f0`/`#f6f6f6` tool surfaces. Keep upstream Light Owl surfaces and primary hues exact, but use darker same-hue variants for small/status/syntax roles when contrast requires it.

## Dark/light switching

When a theme switches with macOS appearance:

1. Check the startup extension that selects the initial theme.
2. Check any `dark-notify`/tmux script that hot-updates running sessions.
3. Ensure the runtime theme directory exists before copying into it.
4. Prefer overwriting a watched theme file in place with valid JSON. If deleting first, ensure a failed copy cannot leave the theme missing.

OMP tracks the terminal's appearance itself, so `tmux-night-owl` does not touch its themes.

OMP v17 stores appearance mappings as `settings.theme.dark` and
`settings.theme.light`. When `dark-notify` swaps one watched
`night-owl.json` file in place, map both slots to the same custom theme name;
do not rewrite the legacy flat `settings.theme` string, which can make light
mode fall back to OMP's built-in theme.

OMP extension factories receive `ExtensionAPI`, not `ExtensionContext`; `pi.ui`
and `pi.hasUI` are not the UI surface. Register `pi.on("session_start", ...)`
and use that handler's `ctx.hasUI` and `ctx.ui.setTheme(...)` to apply a live UI
theme. A factory-level optional `pi.ui?.setTheme(...)` silently does nothing.

## Herdr terminal-theme caveat

- Nix multiline strings strip their common indentation before writing TOML;
  appearance-switcher `sed` rules must match optional whitespace rather than
  assuming four leading spaces.

- Herdr's `terminal` theme derives active-tab text and separator contrast from `panel_bg`, falling back to `surface_dim` when `panel_bg = "reset"`. Keep `surface_dim` symmetric across both dark (`#011627`) and light (`#f0f0f0`) appearance-switcher `sed` rules in `herdr.nix` and `tmux.nix`.
- Herdr sidebar active workspaces and agents use `active_row_bg` with `text` (terminal foreground). When `active_row_bg` is unconfigured, `terminal` theme defaults to `Color::DarkGray` (ANSI 8), causing dark text (`#403f53`) on dark slate background in Light Owl (~1.4:1 contrast). Set `active_row_bg = "#d3e8f8"` / `selection_bg = "#c2e2f9"` in Light Owl (8.1:1 contrast) and `active_row_bg = "#0b253a"` / `selection_bg = "#1d3b53"` in Night Owl (11.6:1 contrast).
- `theme.custom.panel_bg` colors the whole tab bar row canvas as well as floating panels; if `panel_bg` is stuck on light mode (`#f0f0f0`), the empty tab row renders as a bright white bar across dark Ghostty terminal.
- Herdr 0.9.x supports `theme.auto_switch = true` and `[theme.custom.dark]` / `[theme.custom.light]` mode tables natively. Keep mode tables configured in `herdr.nix`. However, older 0.8.x servers reject unknown TOML tables (`theme.custom.dark`, `theme.custom.light`) with a config check error and warning banner if present in `runtime-config.toml`.
- After Herdr package upgrades, running servers on older wire protocols reject `herdr server reload-config` with `protocol_mismatch`. To prevent appearance reloads from silently breaking before the user restarts the server, `tmux-night-owl` and Home Manager activation detect the running server PID and invoke the running server's exact binary (mapped via `lsof -p <pid>`). If `server_bin config check` fails on the newer mode tables, they strip `[theme.custom.dark]` / `[theme.custom.light]` from `runtime-config.toml` before reloading so the running 0.8.x server reloads cleanly without unknown-key diagnostics. When the user is ready to restart the server, `herdr status` confirms `restart_needed: yes`.
- When Herdr theme token behavior is unclear, resolve the packaged source with `nix eval --raw .#darwinPackages.herdr.src` and inspect the renderer instead of guessing token names.
- Home Manager links under `~/.config` are store-backed; for appearance-aware Herdr values, copy the declarative config to a writable runtime file, point `HERDR_CONFIG_PATH` at it, and reload the running server.

## Known limits and failed approaches

- OMP output already emitted into terminal/tmux history with truecolor background attributes cannot be reliably recolored later by changing the active theme. Treat historical scrollback as immutable unless the runtime itself reprints it.
- Do not make OMP message or tool backgrounds transparent as a default workaround for scrollback mismatch; the user found the solid backgrounds more legible.
- Do not retry the tmux `pane-colours[]`/numeric palette-slot workaround for OMP scrollback without a fresh source-level reproducer. It was tested and did not fix the user's real session behavior.

## Contrast and readability checks

Do not rely on screenshots alone. Check representative foreground/background contrast for:

- default text on main background
- tool output on tool backgrounds
- code-block text on message background
- comments and dim text on dark backgrounds
- status line segment colors on status background
- light-mode colored syntax on light tool/message backgrounds

Prefer WCAG-ish contrast ratios as a sanity check, but preserve the official palette where the original theme intentionally uses low-contrast comments or dim labels.

## Verification

For Nix-managed changes, verify at least:

```sh
nix eval .#darwinConfigurations.<machine>.config.system.stateVersion
nix build .#darwinConfigurations.<machine>.system --no-link
```

For generated OMP themes, evaluate the Home Manager `home.file` text for the dark and light JSON files and parse it. Confirm required keys, extras, and references.

For live switching fixes, verify the generated script contains the expected runtime targets and creates missing theme directories.

## Final response requirements

Report:

- which files changed
- which upstream palette files were used
- which colors were exact upstream matches
- which colors were derived because no exact target concept exists
- what commands validated the change
- whether the user must restart the app/session or run `nixup`
