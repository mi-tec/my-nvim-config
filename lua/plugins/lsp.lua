return {
  { "williamboman/mason.nvim", cmd = "Mason", opts = {} },
  { "WhoIsSethDaniel/mason-tool-installer.nvim", dependencies = { "williamboman/mason.nvim" }, opts = { ensure_installed = { "prettier", "stylua", "gofumpt", "goimports" }, run_on_start = true } },
  { "williamboman/mason-lspconfig.nvim", dependencies = { "williamboman/mason.nvim", "neovim/nvim-lspconfig", "saghen/blink.cmp" }, opts = { ensure_installed = { "html", "cssls", "ts_ls", "gopls", "rust_analyzer", "jsonls", "lua_ls" }, automatic_enable = true }, config = function(_, opts)
      vim.lsp.config("*", { capabilities = require("blink.cmp").get_lsp_capabilities() })
      require("mason-lspconfig").setup(opts)
    end },
  { "saghen/blink.cmp", version = "*", dependencies = { "rafamadriz/friendly-snippets" }, opts = { keymap = { preset = "default" }, appearance = { nerd_font_variant = "mono" }, completion = { documentation = { auto_show = true, auto_show_delay_ms = 350 } }, sources = { default = { "lsp", "path", "snippets", "buffer" } }, fuzzy = { implementation = "prefer_rust_with_warning" } } },
  { "stevearc/conform.nvim", event = { "BufWritePre" }, opts = {
      formatters_by_ft = {
        html = { "prettier" }, css = { "prettier" }, javascript = { "prettier" }, javascriptreact = { "prettier" },
        typescript = { "prettier" }, typescriptreact = { "prettier" }, json = { "prettier" }, yaml = { "prettier" },
        go = { "gofumpt", "goimports" }, rust = { "rustfmt" }, lua = { "stylua" },
      },
      format_on_save = { timeout_ms = 1500, lsp_format = "fallback" },
    } },
  { "nvimdev/lspsaga.nvim", event = "LspAttach", dependencies = { "nvim-tree/nvim-web-devicons", "nvim-treesitter/nvim-treesitter" }, opts = {} },
}
