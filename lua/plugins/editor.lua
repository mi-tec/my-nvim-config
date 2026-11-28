return {
  { "nvim-telescope/telescope.nvim", branch = "master", dependencies = { "nvim-lua/plenary.nvim", "nvim-telescope/telescope-fzf-native.nvim", "nvim-tree/nvim-web-devicons" }, build = "make", opts = { defaults = { file_ignore_patterns = { "node_modules", "target", "vendor", ".git/" } }, extensions = { fzf = { fuzzy = true, override_generic_sorter = true, override_file_sorter = true } } }, config = function(_, opts)
      local actions = require("telescope.actions")
      opts.defaults.mappings = { i = { ["<CR>"] = actions.select_tab }, n = { ["<CR>"] = actions.select_tab } }
      require("telescope").setup(opts)
      pcall(require("telescope").load_extension, "fzf")
    end },
  { "nvim-treesitter/nvim-treesitter", branch = "master", lazy = false, build = ":TSUpdate", config = function()
      require("nvim-treesitter.configs").setup({
        ensure_installed = { "bash", "css", "go", "gomod", "gosum", "html", "javascript", "jsdoc", "json", "lua", "luadoc", "markdown", "markdown_inline", "query", "rust", "tsx", "typescript", "vim", "vimdoc", "yaml" },
        auto_install = true,
        highlight = { enable = true },
        indent = { enable = true },
      })
    end },
  { "windwp/nvim-autopairs", event = "InsertEnter", opts = {} },
  { "numToStr/Comment.nvim", event = "VeryLazy", opts = {} },
  { "echasnovski/mini.nvim", version = false, config = function()
      require("mini.surround").setup()
      require("mini.ai").setup()
      require("mini.indentscope").setup({ symbol = "▏" })
    end },
}
