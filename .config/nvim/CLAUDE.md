# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## Project Overview

Personal Neovim configuration built with Lua, using Lazy.nvim plugin manager. Organized under `lua/erinjkim/` namespace.

## Architecture

- `init.lua`: Entry point that loads core configuration and lazy plugin manager
- `lua/erinjkim/core/options.lua`: Vim options (2-space tabs, relative line numbers, etc.)
- `lua/erinjkim/core/keymaps.lua`: Global keymaps (leader key is Space)
- `lua/erinjkim/lazy.lua`: Lazy.nvim plugin manager setup
- `lua/erinjkim/plugins/`: Plugin configurations (one file per plugin)
- `lua/erinjkim/plugins/lsp/`: LSP-related plugins (lspconfig.lua)

### LSP & Formatting

- LSP configured via native `vim.lsp.config()` / `vim.lsp.enable()` (nvim 0.11+ API); nvim-lspconfig provides per-server defaults only
- **Mason** (mason-org, v2) manages LSP servers: `vtsls`, `lua_ls`, `intelephense`, `tailwindcss`
- **blink.cmp** for completion (friendly-snippets via native `vim.snippet`; blade-nav registered as a blink source)
- **nvim-treesitter on the `main` branch** (parsers compiled locally; requires `tree-sitter-cli` from brew); highlight/indent enabled per-buffer via FileType autocmd in `plugins/treesitter.lua`
- **conform.nvim** handles formatting (format on save enabled):
  - JS/TS/CSS/HTML/JSON/YAML/Markdown: prettier
  - Lua: stylua
  - PHP: pint
  - Python: isort + black
- **nvim-lint**: eslint_d (JS/TS), pylint (Python)

## Key Mappings

### General

- `jk`: Exit insert mode
- `<CR>`: Change word under cursor
- `<leader>nh`: Clear search highlights
- `<leader>s`: Search and replace current word
- `<leader>+/-`: Increment/decrement number
- `<leader>cf`: Close all floating windows
- `<leader>tw`: Toggle line wrap
- `J`/`K` (visual): Move selected lines up/down

### File Navigation (Telescope)

- `<leader>ff`: Find files
- `<leader>fs`: Live grep
- `<leader>fc`: Grep string under cursor
- `<leader>ft`: Find todos
- `<leader>fR`: Recent files
- `<leader>fr`: Resume last search

### File Explorer (nvim-tree)

- `<leader>ee`: Toggle file explorer
- `<leader>ef`: Find current file in explorer
- `<leader>ec`: Collapse explorer
- `<leader>er`: Refresh explorer

### Harpoon (quick file access)

- `<leader>a`: Mark file
- `<C-p>`: Toggle quick menu
- `<leader>h/j/k/l`: Navigate to marked files 1-4

### LSP (buffer-local when attached)

- `gd`/`gD`: Go to definition/declaration
- `gr`: Go to references
- `gI`: Go to implementation
- `<leader>D`: Type definition
- `<leader>ds`: Document symbols
- `<leader>ws`: Workspace symbols
- `<leader>rn`: Rename symbol
- `<leader>ca`: Code action
- `<leader>th`: Toggle inlay hints
- `[d`/`]d`: Previous/next diagnostic
- `<leader>e`: Show diagnostic float
- `<leader>q`: Open diagnostic quickfix

### Trouble (diagnostics)

- `<leader>xw`: Workspace diagnostics
- `<leader>xd`: Document diagnostics
- `<leader>xq`: Quickfix list
- `<leader>xl`: Location list
- `<leader>xt`: Todos

### Window/Tab Management

- `<leader>sv/sh`: Split vertically/horizontally
- `<leader>se`: Equalize splits
- `<leader>sx`: Close split
- `<leader>to/tx/tn/tp/tf`: Tab new/close/next/prev/current-to-new

### Formatting & Linting

- `<leader>mp`: Manual format (normal or visual mode)
- `<leader>l`: Trigger linting

### Git

- `<leader>gg`: LazyGit floating UI (Ctrl+A inside it generates an AI commit message via claude -p)
- `<leader>gf`: LazyGit history for current file
- `]h` / `[h`: Next/previous hunk (gitsigns)
- `<leader>gs` / `<leader>gr`: Stage/reset hunk (also in visual mode); `<leader>gS` / `<leader>gR` for the whole buffer
- `<leader>gp`: Preview hunk; `<leader>gu`: Undo stage hunk
- `<leader>gb` / `<leader>gB`: Blame line / toggle inline blame; push and pull happen inside LazyGit (`P` / `p`)
- `<leader>gd` / `<leader>gD`: Diff against index / against last commit

### Copilot (copilot.vim, insert mode)

- `<Tab>`: Accept suggestion (blink.cmp accepts with `<CR>`, so no clash)
- `<M-]>` / `<M-[>`: Next/previous suggestion
- `<C-]>`: Dismiss suggestion
- `:Copilot setup` / `:Copilot status` / `:Copilot disable`

### AI (`<leader>i`)

- `<leader>it` / `<leader>if`: Toggle/focus Claude Code (claudecode.nvim)
- `<leader>is` (visual) / `<leader>ib`: Send selection / add current buffer to Claude Code
- `<leader>iy` / `<leader>in`: Accept/deny a Claude Code diff
- `<leader>ii`: Toggle CodeCompanion chat (ACP; needs `claude-agent-acp` installed via npm)
- `<leader>ia`: CodeCompanion action palette
- `<leader>ic` / `<leader>ie` (visual): Add selection to chat / inline edit

### Session Management

- `<leader>sr`: Restore session
- `<leader>ss`: Save session

### Treesitter

- `an` / `in` (visual): Expand selection outward/inward by node (native nvim 0.12 incremental selection)
- `]n` / `[n` (visual): Move selection across sibling nodes

### Tmux Navigation

- `<C-h/j/k/l>`: Navigate between vim/tmux panes

## Testing Changes

1. Restart Neovim or `:source %` on modified files
2. `:Lazy` - check plugin status
3. `:Mason` - manage LSP servers
4. `:checkhealth` - diagnose issues

