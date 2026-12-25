---
name: lab
description: Use when changing lab/ or running commands, rebuilds, services or tests on the lab machine.
---

# Rebuild lab as the regular user

Home Manager runs on its own here. Skip `sudo` and stow. Unlike the Macs,
lab has no `.config` tree to link.

## Testing over SSH

- Give `omp -p` `</dev/null`. Inside a heredoc it otherwise reads
  the rest of the script as prompt input and may act on it.
- For throwaway TUI probes use `tmux -f /dev/null -L <name>`; the normal config
  restores saved sessions.

## Rebuilds

- Commit a changed `flake.nix` together with its `flake.lock`, or the machine
  re-locks on switch.
- systemd user services start without the Nix `PATH`; source the Nix profile in
  `ExecStart`.
- `lab/nix/home-manager/git.nix` deliberately has no HTTPS-to-SSH URL rewrite, so
  public clones work without keys. Do not copy it over from the Macs.

## Herdr

- `herdr-core.nix` must pin the same version as `air/nix/home-manager/herdr-app.nix`.
  herdr-core has no service: it starts when a client connects.
- The `herdr` user service must not restart on rebuild: restarting kills panes.
- A connected client starts its own server whenever none is running. Run
  `herdr machine disable <id>` before handing over to the service, then
  re-enable it.
