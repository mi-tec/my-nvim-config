# Neovim dependencies and Fish PATH setup

This guide lists the software used by this Neovim configuration, what installs automatically, and which commands Fish needs to find. The examples target Linux. Use your distribution's package manager for system packages; follow the linked official instructions for language runtimes.

## 1. Required system software

| Software | Why it is needed | Install on Ubuntu/Debian |
| --- | --- | --- |
| Neovim 0.11+ | Runs this configuration and uses the current built-in LSP API. | Already installed in this setup. Check with `nvim --version`. |
| Git | Clones `lazy.nvim` and plugins. | `sudo apt install git` |
| curl, tar, unzip, gzip | Download and unpack plugins, parsers, Mason tools. | `sudo apt install curl tar unzip gzip` |
| C compiler and make | Builds Tree-sitter parsers and Telescope's native fuzzy finder. | `sudo apt install build-essential` |
| ripgrep (`rg`) | Required by the `<leader>fg` live text search. | `sudo apt install ripgrep` |
| Fish | Your interactive shell; not required by Neovim itself. | Install the `fish` package if needed. |

One Ubuntu/Debian command for the system packages (excluding Neovim and Fish):

```sh
sudo apt update
sudo apt install git curl tar unzip gzip build-essential ripgrep
```

`wl-clipboard` (Wayland) or `xclip`/`xsel` (X11) is also needed for system clipboard integration if your desktop does not already provide a clipboard helper. File icons require a Nerd Font 3.3+ selected in the terminal emulator. This machine has FiraCode Nerd Font installed; choose **FiraCode Nerd Font** or **FiraCode Nerd Font Mono** in the terminal's font settings. Installing the font in Linux is not enough if the terminal is still configured to use a regular Fira Code font.

## 2. Language runtimes and Fish paths

Install these runtimes for working on and running projects. Mason can install many editor tools, but it does not install your project SDKs.

### Node.js and npm: JavaScript and TypeScript

Node.js and npm are needed to run JavaScript/TypeScript projects and npm scripts. The TypeScript language server is installed through Mason. Mason adds its own executable directory to Neovim's PATH, so you do not need to add Mason's directory to Fish.

For Fish, a version manager such as [fnm](https://github.com/Schniz/fnm) is convenient. After installing `fnm` using its official instructions, create `~/.config/fish/conf.d/fnm.fish` with:

```fish
fnm env --use-on-cd --shell fish | source
```

Open a new Fish shell, then install the current LTS version of Node:

```fish
fnm install --lts
node --version
npm --version
```

If Node is already installed with NVM and you want to use that installation directly, add its active version's `bin` directory to Fish. This machine currently has Node under the following path; replace the version directory if yours differs:

```fish
fish_add_path "$HOME/.nvm/versions/node/v24.14.0/bin"
```

`fish_add_path` saves this for future Fish sessions. A fixed NVM version path must be updated when you install a different Node version. The fnm shell integration above selects the active Node version automatically.

### Go

Install the Go toolchain using the [official Go instructions](https://go.dev/doc/install) or your distribution's package manager. This config uses `gopls`, gofumpt, goimports, and Delve; Mason installs those editor tools. The Go toolchain is needed to build and run Go projects.

For a Go installation extracted to `/usr/local/go`, add both Go's executable directory and the default Go user tool directory to Fish:

```fish
fish_add_path /usr/local/go/bin "$HOME/go/bin"
```

If Go is installed by a package manager, `go` may already be on PATH. Keep `$HOME/go/bin` if you install Go tools yourself with `go install`.

### Rust

Install Rust with [rustup](https://rust-lang.org/install). Rustup supplies `rustc`, `cargo`, and `rustfmt`; Mason installs rust-analyzer and CodeLLDB. If `rustfmt` is missing after installing Rust, run `rustup component add rustfmt`.

Rustup normally configures PATH for common shells. For Fish, ensure its bin directory is present:

```fish
fish_add_path "$HOME/.cargo/bin"
```

### Add paths permanently in Fish

You can run `fish_add_path` interactively once; Fish remembers the paths. To keep path setup visible in a file instead, put the needed lines in `~/.config/fish/config.fish`:

```fish
fish_add_path "$HOME/.cargo/bin" "$HOME/go/bin" /usr/local/go/bin
```

Only existing directories are added. If Node is managed by fnm, use its `fnm env` shell integration rather than adding a version-specific Node path. Fish's official [`fish_add_path` documentation](https://fishshell.com/docs/current/cmds/fish_add_path.html) explains its behavior.

Check that Fish can find your commands with:

```fish
type -a nvim git node npm go rustc cargo rg
echo $PATH
```

## 3. Automatically installed Neovim tools

After the first Neovim launch and plugin sync, Mason and the configured installers install these tools. Open `:Mason` to inspect progress and installed packages. Mason adds `~/.local/share/nvim/mason/bin` to **Neovim's own PATH**; you normally should not add this path to Fish.

| Purpose | Tools installed by this config | Used for |
| --- | --- | --- |
| Language servers | `html`, `cssls`, `ts_ls`, `gopls`, `rust_analyzer`, `jsonls`, `lua_ls` | HTML, CSS, JavaScript/TypeScript, Go, Rust, JSON, and Lua editor features |
| Formatters | `prettier`, `gofumpt`, `goimports`, `stylua`; Rust uses `rustfmt` from rustup | Format on save and `<leader>f` |
| Debug adapters | `js`, `delve`, `codelldb` | JavaScript/TypeScript, Go, and Rust debugging |

The Mason LSP names map to packages such as `typescript-language-server` (`ts_ls`), `gopls`, `rust-analyzer`, and the VS Code HTML/CSS/JSON language servers. The Mason DAP name `js` installs the JavaScript debug adapter. The config handles these mappings; install the names shown in `:Mason` only if you need to retry an automatic install.

## 4. Plugins and their build requirements

`lazy.nvim` bootstraps itself and downloads all configured Neovim plugin libraries. You do not need to install plugin repositories individually. The plugins include the theme/UI, Neo-tree and Oil file browsers, Telescope, Treesitter, completion, LSP helpers, format-on-save, and DAP UI. Git, curl, and the build tools above support their installation and native components.

For a complete inventory, these repositories are downloaded automatically by `lazy.nvim`:

- Plugin manager: `folke/lazy.nvim`.
- Theme and interface: `catppuccin/nvim`, `nvim-lualine/lualine.nvim`, `nvim-tree/nvim-web-devicons`, `nvim-neo-tree/neo-tree.nvim`, `MunifTanjim/nui.nvim`, `stevearc/oil.nvim`, `folke/which-key.nvim`, `folke/trouble.nvim`, `folke/flash.nvim`.
- Search, syntax, and editing: `nvim-lua/plenary.nvim`, `nvim-telescope/telescope.nvim`, `nvim-telescope/telescope-fzf-native.nvim`, `nvim-treesitter/nvim-treesitter`, `windwp/nvim-autopairs`, `numToStr/Comment.nvim`, `echasnovski/mini.nvim`.
- Git: `lewis6991/gitsigns.nvim` highlights working-tree changes; `tpope/vim-fugitive` supplies Git status and commands.
- Completion, LSP, and formatting: `saghen/blink.cmp`, `rafamadriz/friendly-snippets`, `williamboman/mason.nvim`, `WhoIsSethDaniel/mason-tool-installer.nvim`, `williamboman/mason-lspconfig.nvim`, `neovim/nvim-lspconfig`, `stevearc/conform.nvim`, `nvimdev/lspsaga.nvim`.
- Debugging: `mfussenegger/nvim-dap`, `rcarriga/nvim-dap-ui`, `nvim-neotest/nvim-nio`, `theHamsta/nvim-dap-virtual-text`, `leoluz/nvim-dap-go`, `jay-babu/mason-nvim-dap.nvim`.

The Treesitter configuration uses its `master` compatibility branch because this setup targets Neovim 0.11. Its newer `main` branch requires Neovim 0.12+. Parsers are downloaded and compiled automatically; a compiler and make are therefore needed.

## 5. First launch and checks

1. Start `nvim` with an internet connection and allow `lazy.nvim` and Mason to finish installing plugins and tools.
2. Run `:Lazy` to inspect plugin status and `:Mason` to inspect language servers, formatters, and debuggers.
3. Run `:checkhealth` if an executable or provider is missing.
4. In Fish, run `type -a node npm go rustc cargo rg` to confirm the project runtimes are on PATH.

### Neo-tree sidebar

Press `Ctrl+n` or `Space`, then `e` to toggle the persistent Neo-tree sidebar.

| Key | Action |
| --- | --- |
| `j` / `k` or arrows | Move through the tree |
| `Enter` | Expand/collapse a directory, or open a file in a new tab |
| `Backspace` | Go up one directory level |
| `H` | Show/hide hidden files |
| `/` | Search/filter the tree |
| `a` / `A` | Add a file / directory |
| `r` | Rename the selected item |
| `d` / `T` | Delete / move selected item to trash |
| `?` | Show Neo-tree help |
| `q` | Close the sidebar |

Neo-tree displays Git status badges on the right as letters: `U` untracked, `M` modified, `!` unstaged, `S` staged, `A` added, `D` deleted, `R` renamed, `I` ignored, `C` conflict.

### Oil directory buffer

Press `Space`, then `o` to toggle Oil in a floating window. You can also run `:Oil /path/to/directory`. Oil displays one directory at a time as an editable buffer.

| Key | Action |
| --- | --- |
| `j` / `k` or arrows | Move through the listing |
| `Enter` | Open a directory, or open a file in a new tab |
| `-` | Go to the parent directory |
| `_` | Browse Neovim's current working directory |
| `g.` | Show/hide hidden files |
| `Ctrl+l` | Refresh the listing |
| `q` | Close Oil and return to the previous buffer |
| `g?` | Show Oil's keybinding help |

Oil edits the filesystem through its directory buffer. To create a file, press `o` to add a line, type the filename, then save with `:w`. Add a trailing `/` to create a directory. To rename, edit the entry's name and save. To delete, remove the entry line and save. Deletions are sent to the system trash by this config. Oil asks before applying filesystem changes; review its diff before confirming.

## Tabs

Files opened with `Enter` in Neo-tree or Oil, or selected with `Enter` in Telescope, open in a new tab. The tab line stays visible.

| Key | Action |
| --- | --- |
| `]t` / `[t` | Next / previous tab |
| `<leader>tn` | Create a new tab |
| `<leader>tc` | Close the current tab |
| `gt` / `gT` | Neovim's built-in next / previous tab commands |

Tabs are separate views of buffers. A file opened with a direct command such as `:edit path/to/file` still opens in the current tab.

## Git

`gitsigns.nvim` marks added, changed, deleted, and untracked lines in the sign column, highlights changed line numbers, and shows inline blame. Neo-tree displays Git status badges; Oil's core directory listing does not. Use `<leader>gg` for the Fugitive status buffer. Fugitive provides Git commands inside Neovim.

| Key | Action |
| --- | --- |
| `<leader>gg` | Open Git status (`:Git`) |
| `<leader>ga` | Stage all changes (`git add -A`) |
| `<leader>gc` | Start a commit (`:Git commit`) |
| `<leader>gp` | Push |
| `<leader>gP` | Pull |
| `<leader>gB` | Blame the current file |
| `<leader>gd` | Diff the current file against the index |
| `<leader>hs` / `<leader>hr` | Stage / reset the current hunk |
| `<leader>hu` | Undo staging the last hunk |
| `<leader>hp` | Preview the current hunk |
| `<leader>hb` | Blame the current line |
| `<leader>hd` | Diff the current buffer |

Leader is Space, so `<leader>gc` means press Space, then `g`, then `c`. In the Fugitive status buffer, press `?` to see its available staging and commit keys. Review `:Git` status before committing; `<leader>ga` stages every change in the repository.

Mason package details and prerequisites are documented in the [Mason README](https://github.com/mason-org/mason.nvim). Its setup adds its `bin/` directory to Neovim's PATH. Fish path syntax is documented in the [Fish manual](https://fishshell.com/docs/current/cmds/fish_add_path.html); fnm's Fish setup is in the [fnm README](https://github.com/Schniz/fnm#shell-setup).
