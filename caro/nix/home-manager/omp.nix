{ lib, pkgs, ... }:

let
  omp = pkgs.stdenv.mkDerivation rec {
    pname = "omp";
    version = "19.8.14";
    src = pkgs.fetchurl {
      url = "https://github.com/can1357/oh-my-pi/releases/download/v${version}/omp-darwin-arm64";
      hash = "sha256-R8KvRgVouMq4kurgmOdYAESzgReP9ee/YXbhriZ53I0=";
    };
    dontUnpack = true;
    dontConfigure = true;
    dontBuild = true;
    installPhase = ''
      mkdir -p $out/bin
      cp $src $out/bin/omp
      chmod +x $out/bin/omp
    '';
  };
in
{
  home.packages = [ omp ];

  programs.zsh.initContent = ''
    omp() {
      (
        if [[ -f "$HOME/.secrets/ai_providers" ]]; then
          set -a; source "$HOME/.secrets/ai_providers"; set +a
        else
          echo "💡 Create ~/.secrets/ai_providers with your API keys (e.g. OPENAI_API_KEY=sk-...) to have them automatically available to omp."
        fi

        local aws_profile="$AWS_PROFILE"
        if [[ -n "$CONF_AWS_ACCOUNT_NAME" ]]; then
          aws_profile="omp-bedrock"
        fi
        if [[ -n "$aws_profile" ]] && command -v aws >/dev/null 2>&1; then
          export AWS_PROFILE="$aws_profile"
          if ! aws sts get-caller-identity --profile "$aws_profile" >/dev/null 2>&1; then
            echo "AWS SSO authentication failed; OMP cannot use Bedrock." >&2
            exit 1
          fi
        fi

        # OMP 19.4.x suppresses graphics in Herdr despite its native Kitty support.
        if [[ -z "$PI_FORCE_IMAGE_PROTOCOL" && "$HERDR_ENV" == 1 && -z "$TMUX" &&
              ( -n "$GHOSTTY_BIN_DIR" || -n "$KITTY_WINDOW_ID" ) ]]; then
          export PI_FORCE_IMAGE_PROTOCOL=kitty
        fi

        command omp "$@"
      )
    }
  '';

  # Native dual themes under themes/ so OMP's built-in auto mode tracks
  # Ghostty/Herdr Mode 2031 and OSC 11 appearance changes directly.
  home.file.".omp/agent/themes/night-owl-dark.json".text = ''
    {
      "name": "night-owl-dark",
      "vars": {
        "bg": "#011627",
        "fg": "#d6deeb",
        "fgMuted": "#9fb3c8",
        "fgDim": "#6f8793",
        "blue": "#82aaff",
        "purple": "#c792ea",
        "green": "#c5e478",
        "teal": "#7fdbca",
        "cyan": "#89ddff",
        "yellow": "#ffeb95",
        "orange": "#f78c6c",
        "red": "#ef5350",
        "pink": "#d183e8",
        "comment": "#637777",
        "border": "#5f7e97",
        "borderMuted": "#122d42",
        "dim": "#4b6479",
        "selectedBg": "#1d3b53",
        "userMsgBg": "#0b253a",
        "toolPendingBg": "#01111d",
        "toolSuccessBg": "#021320",
        "toolErrorBg": "#2a1014",
        "customMsgBg": "#1a1130",
        "statusBg": "#03111e"
      },
      "colors": {
        "accent": "teal",
        "border": "border",
        "borderAccent": "blue",
        "borderMuted": "borderMuted",
        "success": "green",
        "error": "red",
        "warning": "yellow",
        "muted": "fgDim",
        "dim": "dim",
        "text": "fg",
        "thinkingText": "fgMuted",
        "selectedBg": "selectedBg",
        "userMessageBg": "userMsgBg",
        "userMessageText": "fg",
        "customMessageBg": "customMsgBg",
        "customMessageText": "fg",
        "customMessageLabel": "purple",
        "toolPendingBg": "toolPendingBg",
        "toolSuccessBg": "toolSuccessBg",
        "toolErrorBg": "toolErrorBg",
        "toolTitle": "fg",
        "toolOutput": "fgMuted",
        "mdHeading": "yellow",
        "mdLink": "blue",
        "mdLinkUrl": "fgDim",
        "mdCode": "cyan",
        "mdCodeBlock": "fg",
        "mdCodeBlockBorder": "border",
        "mdQuote": "fgMuted",
        "mdQuoteBorder": "border",
        "mdHr": "borderMuted",
        "mdListBullet": "teal",
        "toolDiffAdded": "green",
        "toolDiffRemoved": "red",
        "toolDiffContext": "fgDim",
        "syntaxComment": "comment",
        "syntaxKeyword": "purple",
        "syntaxFunction": "blue",
        "syntaxVariable": "green",
        "syntaxString": "#ecc48d",
        "syntaxNumber": "orange",
        "syntaxType": "#ffcb8b",
        "syntaxOperator": "teal",
        "syntaxPunctuation": "fg",
        "thinkingOff": "borderMuted",
        "thinkingMinimal": "dim",
        "thinkingLow": "blue",
        "thinkingMedium": "teal",
        "thinkingHigh": "purple",
        "thinkingXhigh": "pink",
        "bashMode": "green",
        "pythonMode": "yellow",
        "btwMode": "purple",
        "statusLineBg": "statusBg",
        "statusLineSep": "dim",
        "statusLineModel": "purple",
        "statusLinePath": "blue",
        "statusLineGitClean": "green",
        "statusLineGitDirty": "yellow",
        "statusLineContext": "teal",
        "statusLineSpend": "fgDim",
        "statusLineStaged": "green",
        "statusLineDirty": "yellow",
        "statusLineUntracked": "comment",
        "statusLineOutput": "cyan",
        "statusLineCost": "pink",
        "statusLineSubagents": "purple"
      },
      "export": {
        "pageBg": "#011627",
        "cardBg": "#022040",
        "infoBg": "#051c30"
      },
      "terminal": {
        "background": "#011627",
        "foreground": "#d6deeb",
        "chrome": "#011627",
        "widget": "#021320",
        "ansi": [
          "#011627",
          "#ef5350",
          "#22da6e",
          "#c5e478",
          "#82aaff",
          "#c792ea",
          "#21c7a8",
          "#ffffff",
          "#575656",
          "#ef5350",
          "#22da6e",
          "#ffeb95",
          "#82aaff",
          "#c792ea",
          "#7fdbca",
          "#ffffff"
        ]
      }
    }
  '';

  home.file.".omp/agent/themes/night-owl-light.json".text = ''
    {
      "name": "night-owl-light",
      "vars": {
        "fg": "#403f53",
        "fgMuted": "#4b6479",
        "fgDim": "#536767",
        "blue": "#4876d6",
        "blueStrong": "#1b669f",
        "purple": "#994cc3",
        "purpleStrong": "#7b1fa2",
        "green": "#08916a",
        "greenStrong": "#046f50",
        "teal": "#2aa298",
        "tealStrong": "#176d67",
        "yellow": "#e0af02",
        "goldStrong": "#775f00",
        "red": "#de3d3b",
        "redStrong": "#b72b2a",
        "pink": "#d6438a",
        "pinkStrong": "#b02d71",
        "comment": "#989fb1",
        "lightGray": "#d9d9d9",
        "dimGray": "#93a1a1",
        "selectedBg": "#d3e8f8",
        "userMsgBg": "#f0f0f0",
        "toolPendingBg": "#f6f6f6",
        "toolSuccessBg": "#f0f0f0",
        "toolErrorBg": "#fff1f1",
        "customMsgBg": "#ede7f6",
        "statusBg": "#f0f0f0"
      },
      "colors": {
        "accent": "teal",
        "border": "blue",
        "borderAccent": "teal",
        "borderMuted": "lightGray",
        "success": "greenStrong",
        "error": "redStrong",
        "warning": "goldStrong",
        "muted": "fgMuted",
        "dim": "fgDim",
        "text": "fg",
        "thinkingText": "fgMuted",
        "selectedBg": "selectedBg",
        "userMessageBg": "userMsgBg",
        "userMessageText": "fg",
        "customMessageBg": "customMsgBg",
        "customMessageText": "fg",
        "customMessageLabel": "purpleStrong",
        "toolPendingBg": "toolPendingBg",
        "toolSuccessBg": "toolSuccessBg",
        "toolErrorBg": "toolErrorBg",
        "statusLineBg": "statusBg",
        "toolTitle": "fg",
        "toolOutput": "fgMuted",
        "mdHeading": "goldStrong",
        "mdLink": "blueStrong",
        "mdLinkUrl": "fgMuted",
        "mdCode": "tealStrong",
        "mdCodeBlock": "fg",
        "mdCodeBlockBorder": "fgDim",
        "mdQuote": "fgMuted",
        "mdQuoteBorder": "fgDim",
        "mdHr": "lightGray",
        "mdListBullet": "tealStrong",
        "toolDiffAdded": "greenStrong",
        "toolDiffRemoved": "redStrong",
        "toolDiffContext": "fgMuted",
        "syntaxComment": "fgDim",
        "syntaxKeyword": "purple",
        "syntaxFunction": "blueStrong",
        "syntaxVariable": "blueStrong",
        "syntaxString": "redStrong",
        "syntaxNumber": "#aa0982",
        "syntaxType": "tealStrong",
        "syntaxOperator": "tealStrong",
        "syntaxPunctuation": "fg",
        "thinkingOff": "lightGray",
        "thinkingMinimal": "fgDim",
        "thinkingLow": "blueStrong",
        "thinkingMedium": "tealStrong",
        "thinkingHigh": "purple",
        "thinkingXhigh": "purpleStrong",
        "bashMode": "greenStrong",
        "pythonMode": "goldStrong",
        "btwMode": "purpleStrong",
        "statusLineSep": "fgMuted",
        "statusLineModel": "blueStrong",
        "statusLinePath": "tealStrong",
        "statusLineGitClean": "greenStrong",
        "statusLineGitDirty": "goldStrong",
        "statusLineContext": "purpleStrong",
        "statusLineSpend": "fgMuted",
        "statusLineStaged": "goldStrong",
        "statusLineDirty": "redStrong",
        "statusLineUntracked": "fgDim",
        "statusLineOutput": "tealStrong",
        "statusLineCost": "pinkStrong",
        "statusLineSubagents": "purpleStrong"
      },
      "export": {
        "pageBg": "#f8f8ff",
        "cardBg": "#ffffff",
        "infoBg": "#eef0fa"
      },
      "terminal": {
        "background": "#fbfbfb",
        "foreground": "#403f53",
        "chrome": "#f0f0f0",
        "widget": "#f0f0f0",
        "ansi": [
          "#403f53",
          "#de3d3b",
          "#08916a",
          "#e0af02",
          "#288ed7",
          "#d6438a",
          "#2aa298",
          "#93a1a1",
          "#403f53",
          "#de3d3b",
          "#08916a",
          "#daaa01",
          "#288ed7",
          "#d6438a",
          "#2aa298",
          "#93a1a1"
        ]
      }
    }
  '';

  # Ensure ~/.omp/agent/config.yml uses the native dark/light Night Owl themes
  # and remove any legacy single-file night-owl.json left by the old extension.
  home.activation.ompNightOwlConfig = lib.hm.dag.entryAfter [ "writeBoundary" ] ''
    mkdir -p "$HOME/.omp/agent"
    rm -f "$HOME/.omp/agent/themes/night-owl.json"
    cfg="$HOME/.omp/agent/config.yml"
    if [ -f "$cfg" ]; then
      tmp="$(mktemp "$cfg.XXXXXX")"
      /usr/bin/awk '
        BEGIN { in_theme = 0; replaced = 0 }
        /^theme:[[:space:]]*$/ {
          print "theme:"
          print "  dark: night-owl-dark"
          print "  light: night-owl-light"
          in_theme = 1
          replaced = 1
          next
        }
        in_theme && /^[[:space:]]+/ { next }
        in_theme { in_theme = 0 }
        { print }
        END {
          if (!replaced) {
            print "theme:"
            print "  dark: night-owl-dark"
            print "  light: night-owl-light"
          }
        }
      ' "$cfg" > "$tmp" && mv "$tmp" "$cfg"
    else
      printf 'theme:\n  dark: night-owl-dark\n  light: night-owl-light\n' > "$cfg"
    fi
  '';

  # Herdr official OMP integration. This reports authoritative OMP lifecycle
  # state and native session identity when OMP runs inside a Herdr pane.
  home.file.".omp/agent/extensions/herdr-omp-agent-state.ts".source =
    "${pkgs.herdr.src}/src/integration/assets/omp/herdr-agent-state.ts";

  # Omp extension that dynamically discovers models from LM Studio at startup.
  # Avoids hardcoding model IDs — just load a model in LM Studio and it appears in /model.
  home.file.".omp/agent/extensions/lmstudio.ts".text = ''
    export default async function (pi: any) {
      try {
        // LM Studio exposes an OpenAI-compatible /v1/models endpoint listing loaded models
        const response = await fetch("http://localhost:1234/v1/models");
        const { data } = await response.json();

        pi.registerProvider("lmstudio", {
          baseUrl: "http://localhost:1234/v1",
          api: "openai-completions",
          apiKey: "lm-studio", // LM Studio doesn't require a real key
          // Filter out any malformed entries before mapping
          models: data.filter((m: any) => m?.id).map((m: any) => ({
            id: m.id,
            name: m.id,
            input: ["text", "image"],
            reasoning: true,
            // Local model — no cost
            cost: { input: 0, output: 0, cacheRead: 0, cacheWrite: 0 },
            contextWindow: 64000,
            maxTokens: 16384,
          })),
        });
      } catch {
        // LM Studio is not running — skip silently so omp still starts
      }
    }
  '';
}
