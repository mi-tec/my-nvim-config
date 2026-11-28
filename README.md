# Neovim

This configuration targets Neovim 0.11 or newer. On the first launch, `lazy.nvim` installs the plugins. Mason installs the configured language servers, formatters, and debugger adapters. Internet access is needed for those first installs.

See [docs/DEPENDENCIES.md](docs/DEPENDENCIES.md) for the full software list, Linux installation notes, Fish PATH setup, and troubleshooting.

## Languages

- HTML, CSS, JavaScript, and TypeScript: `html`, `cssls`, and `ts_ls`; Prettier formats on save.
- Go: `gopls`; gofumpt and goimports format on save; Delve provides debugging.
- Rust: `rust_analyzer`; rustfmt formats on save; CodeLLDB provides debugging.

Tree-sitter parsers are installed for the requested languages and common config/document formats. Install Go and Rust toolchains separately (`go` and `rustup`/`rustfmt`); Mason handles editor tools, not project SDKs.

## Shortcuts

Leader is Space. `Ctrl+n` or `Space`, then `e` toggles the Neo-tree sidebar. `Space`, then `o` toggles Oil's floating directory buffer. Neo-tree is a persistent tree; Oil lets you create, rename, and delete files by editing a directory listing and saving it. Files opened from Neo-tree, Oil, and Telescope open in new tabs. Use `]t` / `[t` to move next / previous, `<leader>tn` for a new tab, and `<leader>tc` to close one. `<leader>ff` finds files, `<leader>fg` searches project text, and `<leader>f` formats the current buffer. `gd`, `gr`, `K`, `<leader>ca`, and `<leader>rn` provide common LSP actions.

Git: `<leader>gg` opens status, `<leader>ga` stages all changes, `<leader>gc` commits, `<leader>gp` pushes, and `<leader>gP` pulls. Gitsigns highlights modified lines and offers hunk actions under `<leader>h`.

Debug with F5 to continue, F10/F11/F12 to step, `<leader>db` to toggle a breakpoint, and `<leader>du` to toggle the debug UI. For Rust, build the project first and choose the executable under `target/debug` when prompted.

Run `:Mason` to inspect installed tools and `:Lazy` to manage plugins. File icons need a Nerd Font selected in your terminal; see [docs/DEPENDENCIES.md](docs/DEPENDENCIES.md) for both browsers' navigation and file operations.
