# Neovim — Python workflow

A practical command reference for this Neovim configuration. The leader key is **Space**.

## Start here

| Shortcut | What it does |
|---|---|
| `Space e` | Open or close the left file explorer |
| `Ctrl-p` | Find files with Telescope |
| `Space f f` | Find files |
| `Space f g` | Search text across the project |
| `Space f b` | Search open buffers |
| `Space f r` | Open recent files |
| `Ctrl-s` | Save the current file |
| `Esc` | Clear search highlighting |

`Space` means press the spacebar, then the following key(s) in sequence. For example, `Space f f` means `Space`, `f`, `f` — not all at once.

## File explorer

Open it with `Space e`.

| Key (inside the explorer) | Action |
|---|---|
| `Enter` or `o` | Open file / expand directory |
| `a` | Add file or directory (end the name with `/` for a directory) |
| `d` | Delete |
| `r` | Rename |
| `x` | Cut |
| `c` | Copy |
| `p` | Paste |
| `R` | Refresh the tree |
| `?` | Show the explorer's help |

These are nvim-tree's default mappings; they apply while the explorer has focus.

## Essential Vim editing

| Key | Action |
|---|---|
| `i` | Enter Insert mode before the cursor |
| `a` | Enter Insert mode after the cursor |
| `Esc` | Return to Normal mode |
| `v` | Start character-wise selection |
| `V` | Start line-wise selection |
| `Ctrl-v` | Start block selection |
| `gg` | Go to the first line |
| `G` | Go to the last line |
| `0` / `$` | Go to the start / end of the line |
| `w` / `b` | Move forward / backward by a word |
| `yy` | Copy (yank) the current line |
| `dd` | Delete the current line |
| `p` / `P` | Paste after / before the cursor |
| `u` | Undo |
| `Ctrl-r` | Redo |
| `ciw` | Change the word under the cursor |
| `diw` | Delete the word under the cursor |
| `viw` | Select the word under the cursor |
| `J` | Join the current line with the next line |
| `.` | Repeat the last change |

### Select or copy the whole file

```text
ggVG
```

This means: first line (`gg`), line-wise visual selection (`V`), last line (`G`). To copy the selection, press `y`. To delete it, press `d`.

Useful alternatives:

- `:%y+` — copy the entire file to the system clipboard.
- `gg=G` — reindent the entire file using the current indentation settings.

## Search and navigation

| Key / command | Action |
|---|---|
| `/word` | Search forward for `word` |
| `?word` | Search backward for `word` |
| `n` / `N` | Next / previous search match (centered) |
| `Esc` | Clear search highlighting |
| `gd` | Go to definition (LSP) |
| `gD` | Go to declaration (LSP) |
| `gi` | Go to implementation (LSP) |
| `K` | Show hover documentation (LSP) |
| `Ctrl-o` | Jump back |
| `Ctrl-i` | Jump forward |
| `[b` / `]b` | Previous / next buffer |
| `Space b d` | Delete the current buffer |

## Windows and terminal

| Key / command | Action |
|---|---|
| `Ctrl-h` | Move to the window on the left |
| `Ctrl-j` | Move to the window below |
| `Ctrl-k` | Move to the window above |
| `Ctrl-l` | Move to the window on the right |
| `Ctrl-Up` / `Ctrl-Down` | Increase / decrease window height |
| `Ctrl-Left` / `Ctrl-Right` | Decrease / increase window width |
| `Ctrl-\` | Toggle the floating terminal |
| `Esc Esc` (in terminal mode) | Leave terminal mode; the terminal remains open |
| `:terminal` | Open Neovim's built-in terminal |
| `:q` | Close the current window |
| `:qa` | Quit Neovim |
| `:wq` | Save and quit |
| `:qa!` | Quit all without saving changes |

## Python

Open a `.py` file, then use:

| Shortcut | Action |
|---|---|
| `Space p r` | Save and run the current Python file in a split terminal |
| `Space p i` | Show the Python interpreter selected by the runner |
| `Space m p` | Format the current buffer |

The runner looks for an interpreter in this order:

1. Active `VIRTUAL_ENV`.
2. Active `CONDA_PREFIX`.
3. A project `.venv`, `venv`, or `env` directory (searching parent directories).
4. `python3` on `PATH`.
5. `python` on `PATH`.

The file is executed with an argument list rather than through a shell command string. The working directory is the detected project root when one is found.

### Python language tools

- **Pyright** — Python type analysis, navigation, and LSP completion.
- **Ruff** — lint diagnostics and code actions.
- **Conform + Ruff** — import organization and formatting on save; `Space m p` formats manually.
- **Neotest + pytest** — run tests from Neovim.
- **nvim-dap + debugpy** — Python debugging. The selected Python environment must be able to run debugpy for the debugger to work.

### Tests

| Shortcut | Action |
|---|---|
| `Space t n` | Run the nearest test |
| `Space t f` | Run tests in the current file |
| `Space t o` | Open test output |
| `Space t s` | Toggle the test summary |

Install `pytest` in the environment used by the project before running tests.

### Debugging

| Shortcut | Action |
|---|---|
| `F5` | Start / continue debugging |
| `F10` | Step over |
| `F11` | Step into |
| `F12` | Step out |
| `Space d b` | Toggle breakpoint |
| `Space d u` | Toggle the debug UI |

## LSP and diagnostics

| Shortcut | Action |
|---|---|
| `Space r n` | Rename symbol |
| `Space c a` | Show code actions |
| `[d` / `]d` | Previous / next diagnostic |
| `Space d d` | Show diagnostics on the current line |
| `Space d q` | Send diagnostics to the location list |
| `Space i h` | Toggle inlay hints for this buffer |

## Git

| Shortcut / command | Action |
|---|---|
| `Space g s` | Open Fugitive Git status |
| `]h` / `[h` | Next / previous changed hunk |
| `Space h s` | Stage hunk |
| `Space h r` | Reset hunk |
| `Space h p` | Preview hunk |
| `Space g b` | Blame the current line |
| `:Git` | Run a Git command through Fugitive |

## Useful commands

Run these inside Neovim:

| Command | Purpose |
|---|---|
| `:checkhealth` | Check Neovim and provider health |
| `:checkhealth vim.lsp` | Check LSP health |
| `:Lazy` | Open plugin manager |
| `:Lazy sync` | Install/update plugins from the configuration |
| `:Mason` | Open language-tool manager |
| `:MasonToolsInstall` | Install tools listed by mason-tool-installer |
| `:LspInfo` | Inspect active LSP clients and configurations |
| `:ConformInfo` | Inspect formatters available for the current buffer |
| `:messages` | Review recent Neovim messages |
| `:verbose nmap <leader>pr` | Find where the Python run mapping was defined |

Useful shell checks:

```sh
nvim --version
ruff --version
python --version
```

## First-time setup

1. Back up your existing configuration before replacing it.
2. Put this directory at `~/.config/nvim`.
3. Start Neovim and allow lazy.nvim to install plugins.
4. Run `:MasonToolsInstall` to install configured external tools.
5. Restart Neovim, open a Python file, and check `:LspInfo` and `:ConformInfo`.

Requirements: Neovim 0.11.3 or newer, Git, and a working Python installation. `ripgrep` is needed for project-wide Telescope search. `wl-clipboard` is needed for system clipboard integration on Wayland. Building `telescope-fzf-native` requires `make` and a C compiler.

## Notes

- `Ctrl-s` saves the file. Saving triggers the configured formatter; there is no autosave on buffer leave or focus loss.
- Python's `:checkhealth` provider warning does not mean Python LSP or Python execution is broken. The Python provider is only needed for Python-based Neovim remote plugins.
- `lazy-lock.json` is generated by lazy.nvim after plugin installation. Keep it under version control if you want reproducible plugin versions.
- If Ruff reports errors while a Python script is running in a terminal, check that the terminal buffer has not inherited the `python` filetype. The runner creates a separate buffer for the terminal.
