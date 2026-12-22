{ config, lib, ... }:

let
  home = config.home.homeDirectory;
  configDir = "${home}/.config/beszel";
  dataDir = "${home}/.local/share/beszel-agent";
  keyFile = "${configDir}/key";
  tokenFile = "${configDir}/token";
  secretsFile = "${home}/.secrets/beszel";
in
{
  home.activation.beszelDirs = lib.hm.dag.entryAfter [ "writeBoundary" ] ''
    mkdir -p -m 0700 "${configDir}" "${dataDir}"
    mkdir -p "${home}/Library/Logs"
  '';

  # Outbound WebSocket-only Beszel agent. Reads BESZEL_HUB_URL from
  # ~/.secrets/beszel (never committed) and stays idle via launchd PathState
  # until both ~/.secrets/beszel and ~/.config/beszel/token exist.
  launchd.agents.beszel-agent = {
    enable = true;
    config = {
      ProgramArguments = [
        "/bin/sh"
        "-c"
        ''
          set -eu
          . "${secretsFile}"
          export HUB_URL="$BESZEL_HUB_URL"
          exec /opt/homebrew/opt/beszel-agent/bin/beszel-agent
        ''
      ];
      KeepAlive = {
        PathState = {
          "${secretsFile}" = true;
          "${tokenFile}" = true;
        };
      };
      ThrottleInterval = 30;
      ProcessType = "Background";
      StandardOutPath = "${home}/Library/Logs/beszel-agent.log";
      StandardErrorPath = "${home}/Library/Logs/beszel-agent.err.log";
      EnvironmentVariables = {
        DATA_DIR = dataDir;
        KEY_FILE = keyFile;
        TOKEN_FILE = tokenFile;
        SYSTEM_NAME = "caro";
        DISABLE_SSH = "true";
        DOCKER_IMAGE_CHECK = "false";
      };
    };
  };
}
