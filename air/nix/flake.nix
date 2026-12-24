{
  description = "Duy Nguyen's Nix System Configuration";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixpkgs-unstable";
    nix-homebrew = {
      url = "github:zhaofengli-wip/nix-homebrew";
      inputs.brew-src.follows = "brew-src";
    };
    brew-src = {
      url = "github:Homebrew/brew";
      flake = false;
    };
    nix-darwin = {
      url = "github:LnL7/nix-darwin";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    nil.url = "github:oxalica/nil";
    home-manager = {
      url = "github:nix-community/home-manager";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    nixvim.url = "github:nix-community/nixvim";
    oh-my-tmux = {
      url = "github:gpakosz/.tmux";
      flake = false;
    };
  };

  outputs =
    inputs@{
      self,
      nix-darwin,
      nix-homebrew,
      nixpkgs,
      nil,
      home-manager,
      nixvim,
      oh-my-tmux,
      ...
    }:
    let
      configuration =
        { pkgs, ... }:
        {
          # Enable installing packages with an unfree license
          nixpkgs.config.allowUnfree = true;

          nix = {
            settings = {
              experimental-features = [
                "nix-command"
                "flakes"
              ];
            };
          };

          # List Nix packages installed in system profile. To search by name, run:
          # $ nix-env -qaP | grep wget
          # Can include both CLI tools and GUI applications
          environment.systemPackages = [
            pkgs.ffmpeg
            pkgs.git
            pkgs.curl
            pkgs.home-manager
            pkgs.nixd
            pkgs.openssh
            pkgs.pure-prompt
            pkgs.stow
            pkgs.vim
            nil.packages.${pkgs.stdenv.hostPlatform.system}.nil
          ];

          # List packages to be installed by Homebrew.
          homebrew = {
            enable = true;
            taps = [
              "cormacrelf/tap"
            ];
            # CLI tools go here
            brews = [
              "cookiecutter"
              "cormacrelf/tap/dark-notify"
              "duckdb"
              "gh"
              "nvm"
              # CLI to search for apps and their ID on the App Store
              "mas"
              # Shell history search
              "mcfly"
              # Enables Touch ID for sudo inside tmux
              "pam-reattach"
              # Python package and project manager
              "uv"
            ];
            # GUI apps go here
            casks = [
              "1password"
              "1password-cli"
              "actual"
              "block-goose"
              "brave-browser"
              "claude"
              "claude-code"
              "docker-desktop"
              "ghostty"
              "google-chrome"
              "google-drive"
              "herdr-app"
              "lm-studio"
              "mullvad-vpn"
              "obsidian"
              "signal"
              "slack"
              "stats"
              "tailscale-app"
              "viber"
              "whatsapp"
              "zalo"
              "zed"
            ];
            # Mac App Store apps go here
            # Make sure you're logged in to the App Store and have purchased each app
            # Use the `mas search` command to search for the app ID
            masApps = { };
            onActivation = {
              extraEnv = {
                HOMEBREW_NO_REQUIRE_TAP_TRUST = "1";
                HOMEBREW_NO_ENV_HINTS = "1";
                HOMEBREW_NO_ANALYTICS = "1";
              };
              # brew-src is pinned by nix-homebrew; `brew update` hits "update-report should not be called directly!"
              autoUpdate = false;
              # Make sure only packages specified in this configuration are installed
              cleanup = "uninstall";
              extraFlags = [ "--force" ];
              upgrade = true;
            };
          };

          programs = {
            zsh = {
              enable = true;
            };
          };

          security = {
            # Allow sudo auth via fingerprint; reattach makes it work inside tmux
            pam.services.sudo_local = {
              touchIdAuth = true;
              reattach = true;
            };
          };

          # Enable alternative shell support in nix-darwin.
          # programs.fish.enable = true;

          # System settings
          system = {
            # Set Git commit hash for darwin-version.
            configurationRevision = self.rev or self.dirtyRev or null;

            # Primary user for system-wide activation
            primaryUser = "duynguyen";

            activationScripts.brewTrust.text = ''
              /opt/homebrew/bin/brew trust cormacrelf/tap 2>/dev/null || true
            '';

            # Stay awake on the charger; `-c` leaves battery settings alone.
            activationScripts.postActivation.text = ''
              /usr/bin/pmset -c sleep 0
            '';

            defaults = {
              finder = {
                # Show hidden files (including dotfiles) by default
                AppleShowAllFiles = true;
                # Show columns view by default
                FXPreferredViewStyle = "clmv";
                # Default new Finder windows to open in the home directory
                NewWindowTarget = "Home";
              };
            };

            # Used for backwards compatibility, please read the changelog before changing.
            # $ darwin-rebuild changelog
            stateVersion = 5;
          };

          # The platform the configuration will be used on.
          nixpkgs.hostPlatform = "aarch64-darwin";
        };
    in
    {
      # Build darwin flake using:
      # $ darwin-rebuild build --flake .#simple
      darwinConfigurations.air = nix-darwin.lib.darwinSystem {
        modules = [
          configuration
          home-manager.darwinModules.home-manager
          {
            # `home-manager` config
            home-manager = {
              useGlobalPkgs = true;
              useUserPackages = true;
              users.duynguyen = import ./home-manager/default.nix;
              sharedModules = [ nixvim.homeModules.nixvim ];
              extraSpecialArgs = { inherit oh-my-tmux; };
            };
            users.users.duynguyen.home = "/Users/duynguyen";
            nix.settings.trusted-users = [ "duynguyen" ];
          }
          nix-homebrew.darwinModules.nix-homebrew
          {
            nix-homebrew = {
              enable = true;
              # Apple Silicon only
              enableRosetta = true;
              # User owning the Homebrew prefix
              user = "duynguyen";
              # In case Homebrew was already installed
              autoMigrate = true;
            };
          }
        ];
      };

      # Expose the package set, including overlays, for convenience.
      darwinPackages = self.darwinConfigurations.air.pkgs;
    };
}
