---
name: omp-upgrade
description: Use when bumping the pinned OMP release or debugging an omp that broke after a rebuild.
---

# OMP upgrades

- Keep the release pins in `caro`, `air` and `lab` in sync. macOS ARM64 and Linux
  ARM64 use different release assets and hashes.
- Review every intervening release's breaking changes against extensions and
  skills before activating.
- Do not update unrelated flake inputs for a pinned-binary upgrade.
- Check `command -v omp` and its symlink target: a `~/.local/bin/omp` override
  shadows the Home Manager package. Keep any temporary Nix override GC-rooted.

## Verify

Run `omp --smoke-test`, a fresh `omp skill list "$PWD" --json`, and a real
no-prompt TUI launch. `--version` and `--help` do not load bundled workers.

`--smoke-test` must print `smoke-test: ok`. A stripped Linux binary degrades to
bare Bun, which exits 0 and prints Bun's help; keep `dontStrip = true`.
