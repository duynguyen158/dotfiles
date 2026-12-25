{ pkgs, ... }:

{
  # Some configs need to be managed using .config, in which case use stow
  imports = [
    ./aws.nix
    ./beszel.nix
    ./direnv.nix
    ./ghostty.nix
    ./git.nix
    ./herdr.nix
    ./nvim.nix
    ./omp.nix
    ../../../shared/home-manager/skills.nix
    ./tmux.nix
    ./zsh.nix
  ];

  omp.skillCollections = [
    "core"
    "workflow"
    "operations"
    "research"
  ];

  home = {
    stateVersion = "24.05";
    enableNixpkgsReleaseCheck = false;
    sessionPath = [
      "/Applications/Obsidian.app/Contents/MacOS"
    ];

    sessionVariables = {
      TERM = "xterm-256color";
      COLORTERM = "truecolor";
      LANG = "en_US.UTF-8";
      LC_ALL = "en_US.UTF-8";
    };
  };

  fonts.fontconfig.enable = true;

  home.packages = [
    pkgs.nerd-fonts.jetbrains-mono
    pkgs.nerd-fonts.commit-mono
  ];

  programs = { };
}
