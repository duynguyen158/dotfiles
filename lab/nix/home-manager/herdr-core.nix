{ pkgs, ... }:

# The runtime the Herdr desktop and phone apps connect to. Separate from
# herdr.nix, which is the TUI. Keep the version in step with air/.
let
  # From the Nix store, core never updates itself: bump version and hash here.
  herdr-core = pkgs.stdenvNoCC.mkDerivation rec {
    pname = "herdr-core";
    version = "0.1.23";
    src = pkgs.fetchurl {
      url = "https://releases.herdr.dev/core/${version}/herdr-core-linux-aarch64.tar.gz";
      hash = "sha256-fqLUo+0dW4uTMx9yZmqr9uIZ3HPBeRqEq0/0pu+TSD0=";
    };
    sourceRoot = ".";
    dontConfigure = true;
    dontBuild = true;
    # A static binary: nothing to patch.
    dontFixup = true;
    installPhase = ''
      install -Dm755 herdr-core $out/bin/herdr-core
      ln -s herdr-core $out/bin/hc
    '';
  };
in
{
  home.packages = [ herdr-core ];
  # Where clients look first when they reach this machine over SSH. `force`,
  # because an app that connected before Nix did may have copied its own here.
  home.file.".local/bin/herdr-core" = {
    source = "${herdr-core}/bin/herdr-core";
    force = true;
  };
  home.file.".local/bin/hc" = {
    source = "${herdr-core}/bin/hc";
    force = true;
  };

  # Match the TUI's scrollback budget (the default is 5 MB).
  xdg.configFile."herdr-core/config.toml".text = ''
    history_mb = 50
  '';
}
