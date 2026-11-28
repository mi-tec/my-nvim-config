return {
  { "catppuccin/nvim", name = "catppuccin", priority = 1000, opts = { flavour = "mocha", integrations = { blink_cmp = true, dap = true, dap_ui = true, gitsigns = true, native_lsp = { enabled = true }, telescope = true, treesitter = true, which_key = true } }, config = function(_, opts) require("catppuccin").setup(opts); vim.cmd.colorscheme("catppuccin") end },
  { "nvim-lualine/lualine.nvim", dependencies = { "nvim-tree/nvim-web-devicons" }, opts = { options = { theme = "catppuccin", globalstatus = true } } },
  { "nvim-tree/nvim-web-devicons", opts = { default = true, strict = true } },
  { "nvim-neo-tree/neo-tree.nvim", branch = "v3.x", dependencies = { "MunifTanjim/nui.nvim", "nvim-lua/plenary.nvim", "nvim-tree/nvim-web-devicons" }, opts = {
      filesystem = { follow_current_file = { enabled = true }, hijack_netrw = true, window = { mappings = {
        ["<cr>"] = "open_tabnew", o = "open_tabnew",
        a = "add", A = "add_directory", r = "rename", d = "delete", T = "trash",
      } } },
      default_component_configs = { git_status = { symbols = {
        added = "A", deleted = "D", modified = "M", renamed = "R",
        untracked = "U", ignored = "I", unstaged = "!", staged = "S", conflict = "C",
      } } },
      window = { width = 32 },
    } },
  { "stevearc/oil.nvim", lazy = false, dependencies = { "nvim-tree/nvim-web-devicons" }, opts = {
      default_file_explorer = false,
      columns = { "icon" },
      delete_to_trash = true,
      view_options = { show_hidden = true },
      keymaps = {
        ["<CR>"] = { "actions.select", opts = { tab = true } },
        ["<C-t>"] = { "actions.select", opts = { tab = true }, desc = "Open in new tab" },
        ["q"] = { "actions.close", mode = "n" },
      },
    } },
  { "folke/which-key.nvim", event = "VeryLazy", opts = { preset = "modern" } },
  { "folke/trouble.nvim", dependencies = { "nvim-tree/nvim-web-devicons" }, opts = {} },
  { "lewis6991/gitsigns.nvim", event = { "BufReadPre", "BufNewFile" }, opts = {
      signs_staged_enable = true,
      numhl = true,
      word_diff = true,
      current_line_blame = true,
      current_line_blame_opts = { delay = 500 },
      signs = {
        add = { text = "▎" },
        change = { text = "▎" },
        delete = { text = "▁" },
        topdelete = { text = "▔" },
        changedelete = { text = "▎" },
        untracked = { text = "┆" },
      },
    } },
  { "tpope/vim-fugitive", cmd = { "Git", "G", "Gdiffsplit" } },
  { "folke/flash.nvim", event = "VeryLazy", opts = {}, keys = { { "s", mode = { "n", "x", "o" }, function() require("flash").jump() end, desc = "Flash" } } },
}
