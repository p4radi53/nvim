# Keymaps

Leader key is `<Space>`. This file documents all custom and plugin keybindings. Default Vim keymaps are not listed.

## General

| Key | Mode | Action |
|-----|------|--------|
| `<leader>q` | n | Quit |
| `<leader>w` | n | Write |
| `U` | n | Redo |
| `jj` | i | Exit insert mode |

## Finder (Telescope)

| Key | Mode | Action |
|-----|------|--------|
| `<leader>ff` | n | Smart find files (git files, falls back to find files) |
| `<leader>fs` | n | Grep |
| `<leader>fb` | n | Buffers |
| `<leader>fg` | n | Git status |
| `<leader>fd` | n | Files changed on current branch vs develop |
| `<leader>fl` | n | Workspace symbols (LSP) |
| `<leader>fm` | n | Recent files in this project |
| `<leader>fw` | n | Switch worktree |
| `<leader>e` | n, t | File explorer (Neo-tree) |

## LSP

Attached on `LspAttach` -- only available in buffers with an active language server.

| Key | Mode | Action |
|-----|------|--------|
| `K` | n | Hover documentation |
| `gd` | n | Go to definition |
| `gD` | n | Go to declaration |
| `gi` | n | Go to implementation |
| `go` | n | Go to type definition |
| `<leader>ca` | n | Code action |
| `<leader>cr` | n | Rename symbol |
| `<leader>cf` | n, x | Format (conform with LSP fallback) |
| `<leader>cd` | n | Line diagnostics |
| `<leader>cq` | n | Diagnostics to quickfix list |

Neovim 0.11+ built-ins, available in every LSP buffer:

| Key | Mode | Action |
|-----|------|--------|
| `grr` | n | References |
| `grn` | n | Rename |
| `gra` | n, x | Code action |
| `gri` | n | Go to implementation |
| `grt` | n | Go to type definition |
| `grx` | n | Run code lens |
| `gO` | n | Document symbols |
| `C-s` | i, s | Signature help |

## Diagnostics (built-in)

These are Neovim 0.11+ built-in mappings, listed here for reference.

| Key | Mode | Action |
|-----|------|--------|
| `]d` | n | Next diagnostic |
| `[d` | n | Previous diagnostic |
| `]D` / `[D` | n | Last / first diagnostic in buffer |
| `C-w d` | n | Diagnostics under cursor (float) |

Inline messages at line end are enabled (`virtual_text`), errors sorted first.

## Git (gitsigns)

Buffer-local; only active in files tracked by git. `]c` / `[c` fall through to vim's diff-mode mappings when in `:diffsplit`.

| Key | Mode | Action |
|-----|------|--------|
| `]c` | n | Next hunk |
| `[c` | n | Previous hunk |
| `<leader>gp` | n | Preview hunk |
| `<leader>gb` | n | Blame line (full) |
| `<leader>gs` | n, v | Stage hunk |
| `<leader>gr` | n, v | Reset hunk |
| `ih` | o, x | Inside hunk (text object) |

## Trouble / Diagnostics

| Key | Mode | Action |
|-----|------|--------|
| `<leader>xx` | n | Toggle all diagnostics (Trouble) |
| `<leader>xX` | n | Toggle buffer diagnostics (Trouble) |
| `<leader>xs` | n | Toggle symbols outline (Trouble) |
| `<leader>xr` | n | Toggle LSP references (Trouble, side panel) |
| `<leader>xl` | n | Toggle location list (Trouble) |
| `<leader>xq` | n | Toggle quickfix list (Trouble) |

## Completion (blink.cmp)

Uses the `default` preset. Active in insert mode when the completion menu is visible.

| Key | Mode | Action |
|-----|------|--------|
| `C-y` | i | Accept completion |
| `C-n` / `C-p` | i | Next / previous item |
| `C-space` | i | Show completion menu |
| `C-e` | i | Hide menu |
| `C-k` | i | Toggle signature help |
| `C-b` / `C-f` | i | Scroll docs up / down |
| `Tab` / `S-Tab` | i, s | Next / previous snippet field |

## Commenting (built-in)

These are Neovim 0.10+ built-in mappings.

| Key | Mode | Action |
|-----|------|--------|
| `gcc` | n | Toggle comment (line) |
| `gc` | x | Toggle comment (selection) |

## Treesitter selection (built-in)

Neovim 0.12+ built-ins.

| Key | Mode | Action |
|-----|------|--------|
| `an` / `in` | x, o | Select parent / child node |
| `]n` / `[n` | x | Select next / previous node |

## Editing (mini.nvim)

| Key | Mode | Action |
|-----|------|--------|
| `sa{motion}{char}` | n | Surround add (mini.surround) |
| `sd{char}` | n | Surround delete (mini.surround) |
| `sr{char}{char}` | n | Surround replace (mini.surround) |
| `gS` | n | Toggle split/join of arguments (mini.splitjoin) |

## Python

Requires `Config.languages.python = true` (default).

| Key | Mode | Action |
|-----|------|--------|
| `<leader>vs` | n | Select Python venv |

## Rust

Requires `Config.languages.rust = true` (default). Rust buffers only.

| Key | Mode | Action |
|-----|------|--------|
| `<leader>tr` | n | `cargo run` in a terminal split |

## Pane navigation

Moves between Neovim splits first; at a split edge, hands off to herdr when inside a herdr pane. (The tmux fallback calls vim-tmux-navigator commands, which are no longer installed, so it does nothing.)

| Key | Mode | Action |
|-----|------|--------|
| `C-h` | n | Navigate left |
| `C-j` | n | Navigate down |
| `C-k` | n | Navigate up |
| `C-l` | n | Navigate right |
