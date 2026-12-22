{ config, lib, ... }:

let
  home = config.home.homeDirectory;
  configDir = "${home}/.config/beszel";
  dataDir = "${home}/.local/share/beszel-agent";
  keyFile = "${configDir}/key";
  tokenFile = "${configDir}/token";
  secretsFile = "${home}/.secrets/beszel";
  inputs = [ secretsFile keyFile tokenFile ];
in
{
  home.activation.beszelDirs = lib.hm.dag.entryAfter [ "writeBoundary" ] ''
    run mkdir -p -m 0700 "${configDir}" "${dataDir}"
    run mkdir -p "${home}/Library/Logs"
  '';

  # launchd ORs path conditions. Check all three files before starting the
  # outbound-only agent; missing inputs are not a crash to retry.
  launchd.agents.beszel-agent = {
    enable = true;
    config = {
      ProgramArguments = [
        "/bin/sh"
        "-c"
        ''
          set -eu
          for file in ${lib.escapeShellArgs inputs}; do
            [ -f "$file" ] && [ -r "$file" ] && [ -s "$file" ] || exit 0
          done
          . "${secretsFile}"
          : "''${BESZEL_HUB_URL:?Set BESZEL_HUB_URL in ${secretsFile}}"
          export HUB_URL="$BESZEL_HUB_URL"
          exec /opt/homebrew/opt/beszel-agent/bin/beszel-agent
        ''
      ];
      RunAtLoad = true;
      WatchPaths = inputs;
      KeepAlive.SuccessfulExit = false;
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
