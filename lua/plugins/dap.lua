return {
  { "mfussenegger/nvim-dap", dependencies = { "rcarriga/nvim-dap-ui", "nvim-neotest/nvim-nio", "theHamsta/nvim-dap-virtual-text", "leoluz/nvim-dap-go", "jay-babu/mason-nvim-dap.nvim", "williamboman/mason.nvim" }, config = function()
      local dap = require("dap")
      require("mason-nvim-dap").setup({ ensure_installed = { "js", "delve", "codelldb" }, automatic_installation = true })
      local dapui = require("dapui")
      dapui.setup()
      require("nvim-dap-virtual-text").setup()
      require("dap-go").setup()
      dap.listeners.after.event_initialized["dapui_config"] = function() dapui.open() end
      dap.listeners.before.event_terminated["dapui_config"] = function() dapui.close() end
      dap.listeners.before.event_exited["dapui_config"] = function() dapui.close() end
      local js_filetypes = { "javascript", "javascriptreact", "typescript", "typescriptreact" }
      for _, adapter in ipairs({ "pwa-node", "node-terminal" }) do
        dap.adapters[adapter] = { type = "server", host = "127.0.0.1", port = "${port}", executable = { command = "js-debug-adapter", args = { "${port}" } } }
      end
      for _, ft in ipairs(js_filetypes) do
        dap.configurations[ft] = {
          { name = "Launch current file", type = "pwa-node", request = "launch", program = "${file}", cwd = "${workspaceFolder}", sourceMaps = true },
          { name = "Attach to process", type = "pwa-node", request = "attach", processId = require("dap.utils").pick_process, cwd = "${workspaceFolder}" },
          { name = "Launch via npm script", type = "node-terminal", request = "launch", cwd = "${workspaceFolder}", command = "npm run dev" },
        }
      end
      dap.adapters.codelldb = { type = "server", port = "${port}", executable = { command = "codelldb", args = { "--port", "${port}" } } }
      dap.configurations.rust = {
        { name = "Launch Rust binary", type = "codelldb", request = "launch", program = function() return vim.fn.input("Path to executable: ", vim.fn.getcwd() .. "/target/debug/", "file") end, cwd = "${workspaceFolder}", stopOnEntry = false },
      }
    end },
}
