{ lib, pkgs, ... }:

# The Herdr desktop app (the `herdr-app` cask) and its runtime, herdr-core,
# set up to match Ghostty + Herdr TUI. Separate from herdr.nix, which is the TUI.
let
  # From the Nix store, core never updates itself: bump version and hash here.
  herdr-core = pkgs.stdenvNoCC.mkDerivation rec {
    pname = "herdr-core";
    version = "0.1.23";
    src = pkgs.fetchurl {
      url = "https://releases.herdr.dev/core/${version}/herdr-core-macos-aarch64.tar.gz";
      hash = "sha256-QmJ8uTKNGBuAqqgvZOT0BP198S+fjHIyadcgjV6nbQk=";
    };
    sourceRoot = ".";
    dontConfigure = true;
    dontBuild = true;
    # Patching or stripping would break the bundle's code signature.
    dontFixup = true;
    installPhase = ''
      mkdir -p $out/Applications $out/bin
      cp -R "Herdr Core.app" $out/Applications/
      ln -s "$out/Applications/Herdr Core.app/Contents/MacOS/herdr-core" $out/bin/herdr-core
      ln -s herdr-core $out/bin/hc
    '';
  };

  json = name: value: pkgs.writeText name (builtins.toJSON value);

  # Terminal palettes are Ghostty's "Night Owl" and "Night Owlish Light";
  # `colors` are the sidebar and selection colors from herdr.nix.
  theme =
    {
      background,
      foreground,
      selection,
      cursor,
      ansi,
      panel,
      accent,
      row,
      border,
    }:
    builtins.toJSON {
      inherit
        background
        foreground
        selection
        cursor
        ansi
        ;
      colors = {
        inherit accent border;
        chrome = panel;
        canvas = panel;
        surface = panel;
        selected = row;
        hover = row;
      };
    };

  settings = {
    core = "${herdr-core}/bin/herdr-core";
    updates = "notify";
    telemetry = false;
    theme = {
      light = "night-owlish-light";
      dark = "night-owl";
    };
    # As in ghostty.nix. Ghostty draws Regular with ligatures; the app does not by default.
    font = "CommitMono Nerd Font";
    font_size = 12;
    font_weight = 400;
    font_weight_bold = 700;
    font_ligatures = true;
    # 14x30 device pixels per cell, Ghostty's size with adjust-cell-height = 4.
    terminal_line_height = 1.154;
    terminal_padding = [
      8
      8
    ];
    sounds.enabled = false;
    copy_on_select = true;
    layouts.ghostty.pane_gaps = "4";
  };

  # The TUI's ctrl+a prefix. The app binds key sequences directly.
  keys = {
    global = {
      "ctrl-a \\" = "pane.split:right";
      "ctrl-a -" = "pane.split:down";
      "ctrl-a h" = "pane.go:left";
      "ctrl-a j" = "pane.go:down";
      "ctrl-a k" = "pane.go:up";
      "ctrl-a l" = "pane.go:right";
      "ctrl-a shift-h" = "pane.swap:left";
      "ctrl-a shift-j" = "pane.swap:down";
      "ctrl-a shift-k" = "pane.swap:up";
      "ctrl-a shift-l" = "pane.swap:right";
      "ctrl-a x" = "pane.close";
      "ctrl-a z" = "pane.zoom";
      "ctrl-a shift-p" = "pane.rename";
      "ctrl-a c" = "tab.new";
      "ctrl-a n" = "tab.next";
      "ctrl-a p" = "tab.prev";
      "ctrl-a shift-t" = "tab.rename";
      "ctrl-a shift-x" = "tab.close";
      "ctrl-a shift-n" = "space.new";
      "ctrl-a shift-w" = "space.rename";
      "ctrl-a shift-d" = "space.close";
      "ctrl-a w" = "mod.open:picker";
      "ctrl-a g" = "mod.open:picker";
      "ctrl-a b" = "layout.toggle:sidebar";
      "ctrl-a s" = "app.settings";
      "ctrl-a ?" = "app.help";
    }
    // lib.listToAttrs (
      map (n: lib.nameValuePair "ctrl-a ${toString n}" "tab.select:${toString n}") (lib.range 1 9)
    );
    # Twice sends a real ctrl+a to the shell.
    terminal."ctrl-a ctrl-a" = "send:${builtins.fromJSON ''"\u0001"''}";
  };

  # The app rewrites its own files, so lay our values over them instead of linking.
  sync = pkgs.writeShellScriptBin "herdr-app-sync" ''
    set -eu
    dir="$HOME/.config/herdr-app"
    jq=${pkgs.jq}/bin/jq
    mkdir -p "$dir/layouts"

    merge() {
      $jq -s '.[0] * .[1]' "$1" "$2" > "$1.tmp"
      mv "$1.tmp" "$1"
    }

    [ -s "$dir/settings.json" ] || echo '{}' > "$dir/settings.json"
    merge "$dir/settings.json" ${json "herdr-app-settings.json" settings}

    # The app writes these on first run, with its default keys and layout.
    if [ -s "$dir/keys.json" ]; then
      merge "$dir/keys.json" ${json "herdr-app-keys.json" keys}
    fi

    # The default layout with Ghostty's padding, a TUI-sized sidebar and no
    # dimming of unfocused panes. Regenerated every time, to follow app updates.
    if [ -s "$dir/layouts/main.json" ]; then
      $jq '.terminal_padding = [8, 8]
        | (.. | objects | select(.id? == "sidebar") | .size.px) = 210
        | (.. | objects | select(has("veil")) | .veil) = 0' \
        "$dir/layouts/main.json" > "$dir/layouts/ghostty.json.tmp"
      mv "$dir/layouts/ghostty.json.tmp" "$dir/layouts/ghostty.json"
      # Select it once; after that the choice is yours. Needs the app running.
      if [ ! -e "$dir/.ghostty-selected" ]; then
        if /Applications/Herdr.app/Contents/MacOS/Herdr do layout.switch '{"name":"ghostty"}' >/dev/null 2>&1; then
          touch "$dir/.ghostty-selected"
        else
          echo "Open the Herdr app and run herdr-app-sync to switch to the ghostty layout."
        fi
      fi
    fi
  '';
in
{
  home.packages = [
    herdr-core
    sync
  ];

  # The app copies macOS font smoothing, which makes strokes heavier than in
  # Ghostty (font-thicken off). Read when the app starts.
  targets.darwin.defaults."dev.herdr.app".AppleFontSmoothing = 0;

  # Match the TUI's scrollback budget (the default is 5 MB).
  xdg.configFile."herdr-core/config.toml".text = ''
    history_mb = 50
  '';

  xdg.configFile."herdr-app/themes/night-owl.json".text = theme {
    background = "#011627";
    foreground = "#d6deeb";
    selection = "#5f7e97";
    cursor = "#7e57c2";
    ansi = [
      "#011627"
      "#ef5350"
      "#22da6e"
      "#addb67"
      "#82aaff"
      "#c792ea"
      "#21c7a8"
      "#ffffff"
      "#575656"
      "#ef5350"
      "#22da6e"
      "#ffeb95"
      "#82aaff"
      "#c792ea"
      "#7fdbca"
      "#ffffff"
    ];
    panel = "#011627";
    accent = "#6f8793";
    row = "#0b253a";
    border = "#1d3b53";
  };

  xdg.configFile."herdr-app/themes/night-owlish-light.json".text = theme {
    background = "#ffffff";
    foreground = "#403f53";
    selection = "#f2f2f2";
    cursor = "#403f53";
    ansi = [
      "#011627"
      "#d3423e"
      "#2aa298"
      "#daaa01"
      "#4876d6"
      "#403f53"
      "#08916a"
      "#7a8181"
      "#7a8181"
      "#f76e6e"
      "#49d0c5"
      "#dac26b"
      "#5ca7e4"
      "#697098"
      "#00c990"
      "#989fb1"
    ];
    panel = "#f0f0f0";
    accent = "#536767";
    row = "#d3e8f8";
    border = "#c2e2f9";
  };

  # A bad hand edit to the app's files must not abort the rest of activation.
  home.activation.herdrApp = lib.hm.dag.entryAfter [ "linkGeneration" ] ''
    run ${sync}/bin/herdr-app-sync ||
      echo "herdr-app-sync failed; fix the JSON in ~/.config/herdr-app and run it again" >&2
  '';
}
