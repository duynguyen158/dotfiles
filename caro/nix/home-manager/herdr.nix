{ config, lib, pkgs, ... }:

let
  herdrRuntimeConfig = "${config.home.homeDirectory}/.config/herdr/runtime-config.toml";
  herdrStudiomp = pkgs.writeShellScriptBin "herdr-studiomp" ''
    export PATH="${lib.makeBinPath [ pkgs.herdr pkgs.jq pkgs.openssh ]}:$PATH"
    ${builtins.readFile ./herdr-studiomp.sh}
  '';
in
{
  home.packages = [
    pkgs.herdr
    herdrStudiomp
  ];

  # Herdr's live config is a writable copy so activation and dark-notify can
  # switch appearance-sensitive panel/active-tab contrast without mutating HM links.
  home.sessionVariables.HERDR_CONFIG_PATH = herdrRuntimeConfig;

  home.activation.herdrRuntimeConfig = lib.hm.dag.entryAfter [ "linkGeneration" ] ''
    install -m 644 "$HOME/.config/herdr/config.toml" "$HOME/.config/herdr/runtime-config.toml"
    if /usr/bin/defaults read -g AppleInterfaceStyle 2>/dev/null | /usr/bin/grep -q Dark; then
      /usr/bin/sed -i.bak \
        -e '/^\[theme\.custom\]$/,/^\[theme\.custom\.dark\]$/ {
          s/^[[:space:]]*panel_bg = .*/panel_bg = "#011627"/
          s/^[[:space:]]*accent = .*/accent = "#6f8793"/
          s/^[[:space:]]*surface_dim = .*/surface_dim = "#011627"/
          s/^[[:space:]]*active_row_bg = .*/active_row_bg = "#0b253a"/
          s/^[[:space:]]*selection_bg = .*/selection_bg = "#1d3b53"/
        }' \
        "$HOME/.config/herdr/runtime-config.toml"
    else
      /usr/bin/sed -i.bak \
        -e '/^\[theme\.custom\]$/,/^\[theme\.custom\.dark\]$/ {
          s/^[[:space:]]*panel_bg = .*/panel_bg = "#f0f0f0"/
          s/^[[:space:]]*accent = .*/accent = "#536767"/
          s/^[[:space:]]*surface_dim = .*/surface_dim = "#f0f0f0"/
          s/^[[:space:]]*active_row_bg = .*/active_row_bg = "#d3e8f8"/
          s/^[[:space:]]*selection_bg = .*/selection_bg = "#c2e2f9"/
        }' \
        "$HOME/.config/herdr/runtime-config.toml"
    fi
    rm -f "$HOME/.config/herdr/runtime-config.toml.bak"
    # Only a running server needs the compatibility check. It may exit mid-lookup.
    if server_pid=$(/usr/bin/pgrep -o -u "$UID" -f '^([^[:space:]]*/)?herdr server([[:space:]]|$)') &&
       server_bin=$(/usr/sbin/lsof -a -p "$server_pid" -d txt -Fn |
         /usr/bin/awk '/^n.*\/herdr$/ && !found {print substr($0, 2); found=1}'); then
      if [ -n "$server_bin" ] && [ -x "$server_bin" ]; then
        if ! HERDR_CONFIG_PATH="$HOME/.config/herdr/runtime-config.toml" "$server_bin" config check >/dev/null 2>&1; then
          /usr/bin/sed -i.bak -e '/^\[theme\.custom\.dark\]$/,/^\[terminal\]$/ { /^\[terminal\]$/!d; }' "$HOME/.config/herdr/runtime-config.toml"
          rm -f "$HOME/.config/herdr/runtime-config.toml.bak"
        fi
      fi
    fi
  '';

  xdg.configFile."herdr/config.toml".text = ''
    # Managed by ~/.dotfiles/caro/nix/home-manager/herdr.nix.
    # Herdr is tmux-like, so keep the muscle memory from our tmux.conf.local
    # and let built-in Herdr behavior cover persistence, mouse support, panes,
    # copy-on-select, agent state, and light/dark terminal palette tracking.
    onboarding = false

    [theme]
    # Ghostty already switches between Night Owl and Night Owlish Light.
    # The terminal theme uses the host terminal's foreground/background and
    # 16-color palette instead of hard-coding one static Herdr palette.
    name = "terminal"
    auto_switch = true
    dark_name = "terminal"
    light_name = "terminal"

    [theme.custom]
    # Activation and dark-notify replace panel_bg/accent per appearance:
    # Light Owl uses its light panel surface; Night Owl matches its dark canvas.
    panel_bg = "reset"
    accent = "reset"
    active_row_bg = "reset"
    selection_bg = "reset"
    # Keep Herdr on the terminal palette for shell content and status colors.
    # Do not use ANSI gray for surface/sidebar roles: in Night Owlish Light,
    # those colors collapse active rows and labels into low-contrast gray.
    surface0 = "reset"
    surface_dim = "reset"
    overlay0 = "reset"
    overlay1 = "reset"
    subtext0 = "reset"

    [theme.custom.dark]
    panel_bg = "#011627"
    accent = "#6f8793"
    surface_dim = "#011627"
    active_row_bg = "#0b253a"
    selection_bg = "#1d3b53"
    surface1 = "#1d3b53"

    [theme.custom.light]
    panel_bg = "#f0f0f0"
    accent = "#536767"
    surface_dim = "#f0f0f0"
    active_row_bg = "#d3e8f8"
    selection_bg = "#c2e2f9"
    surface1 = "#c2e2f9"
    [terminal]
    # Match the tmux split/new-window habit: open new shells where the current
    # pane is, and keep macOS login-shell PATH setup intact.
    new_cwd = "follow"
    shell_mode = "auto"

    [update]
    # Installed through Nix/Home Manager; Herdr's self-update is not the owner.
    channel = "stable"
    version_check = false
    manifest_check = true

    [keys]
    # Preserve tmux's C-a prefix. Herdr has no secondary prefix, so C-b is left
    # for shells, editors, and Herdr's vim/tmux-style copy mode page-up binding.
    prefix = "ctrl+a"

    # Preserve our tmux pane split/navigation muscle memory.
    split_vertical = "prefix+backslash"
    split_horizontal = "prefix+minus"
    focus_pane_left = "prefix+h"
    focus_pane_down = "prefix+j"
    focus_pane_up = "prefix+k"
    focus_pane_right = "prefix+l"
    swap_pane_left = "prefix+shift+h"
    swap_pane_down = "prefix+shift+j"
    swap_pane_up = "prefix+shift+k"
    swap_pane_right = "prefix+shift+l"
    copy_mode = "prefix+["

    [ui]
    # Explicitly keep the tmux niceties Herdr can model directly.
    mouse_capture = true
    copy_on_select = true
    pane_borders = true
    pane_gaps = true
    show_agent_labels_on_pane_borders = true

    [ui.toast]
    # Keep notifications inside Herdr instead of sending macOS-level popups.
    delivery = "herdr"
    delay_seconds = 1

    [ui.sound]
    # tmux is silent; keep Herdr notifications visual unless explicitly changed.
    enabled = false

    [session]
    # Keep supported native agent session restore enabled; normal pane/process
    # persistence is built into Herdr.
    resume_agents_on_restore = true

    [advanced]
    # tmux keeps 50k lines; Herdr limits scrollback by bytes. This keeps the same
    # intent (large local history) without enabling persisted pane-history files.
    scrollback_limit_bytes = 50000000
  '';
}
