# dotfiles

Packages and settings for my machines, declared with Nix.

## Machines

| Machine                        | What it is                    | Managed with                       |
| ------------------------------ | ----------------------------- | ---------------------------------- |
| [`air`](air/README.md)         | macOS (Apple Silicon)         | nix-darwin, Home Manager, Homebrew |
| [`caro`](caro/README.md)       | macOS (Apple Silicon)         | nix-darwin, Home Manager, Homebrew |
| [`lab`](lab/README.md)         | ARM Linux without a screen    | Home Manager on its own            |
| [`spectre`](spectre/README.md) | NixOS on WSL2                 | NixOS modules, Home Manager        |

## Where to make changes

- A program with a Home Manager module goes in `<machine>/nix/home-manager/<program>.nix`. Import it in `default.nix`, or nothing happens. On `spectre` that folder is `nix/home`.
- Mac apps go in `casks` in `<machine>/nix/flake.nix`.
- Anything else on a Mac goes in `<machine>/.config/<tool>/` and gets linked with `stow`.

Then follow that machine's README to apply it.

`air`, `caro` and `lab` pin the same OMP release in `nix/home-manager/omp.nix`. Bump all three together.

## Share OMP skills

`air`, `caro` and `lab` get `core` for planning, design, writing and code review
and `workflow` for GitHub, SDK checks and lessons from previous work. `caro`
also gets `operations` and `research`.

1. Choose [collection folders](shared/skills). Set
   `omp.skillCollections` in the machine's `nix/home-manager/default.nix`
   to change the selection. Use `[]` to opt out.
2. Rebuild as described in the machine's README. If a name is already in use
   by a personal skill, resolve the conflict first.
3. Start a fresh session. To see what OMP finds outside this repo, run:

```sh
omp skill list "$HOME" --json
```

Home Manager links each selected skill under `~/.omp/agent/skills`. Edit the
source files, not the installed links. To add a skill, create
`shared/skills/<collection>/<name>/SKILL.md` and include it in Git.
The next rebuild picks it up if you selected that collection.

## Neovim on the Macs

Run `nixup` and reopen Neovim after changing its config.

- Long lines wrap between words. The file itself doesn't change.
- `<leader>e` opens the file tree, including hidden and git-ignored files. Press `H` to hide them.
- Markdown renders in normal mode and goes back to raw text in insert mode. `:RenderMarkdown toggle` turns rendering off, `:RenderMarkdown preview` shows it in a split.
- Math between `$...$` or `$$...$$` shows up as Unicode. It's readable, but it's not real LaTeX.
- For `.tex` files, `:VimtexCompileSS` compiles once, `:VimtexView` opens the PDF in Preview and `:VimtexErrors` shows what broke. The first compile needs a network connection.
- `.csv` and `.tsv` files show as aligned tables. `:CsvViewToggle` switches back to raw text.
