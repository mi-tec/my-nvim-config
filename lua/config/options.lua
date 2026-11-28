vim.g.mapleader = " "
vim.g.maplocalleader = " "

local opt = vim.opt
opt.number = true
opt.relativenumber = true
opt.mouse = "a"
opt.clipboard = "unnamedplus"
opt.breakindent = true
opt.undofile = true
opt.ignorecase = true
opt.smartcase = true
opt.signcolumn = "yes"
opt.updatetime = 250
opt.timeoutlen = 400
opt.splitright = true
opt.splitbelow = true
opt.showtabline = 2
opt.termguicolors = true
opt.scrolloff = 8
opt.sidescrolloff = 8
opt.confirm = true
opt.completeopt = { "menu", "menuone", "noselect" }
opt.expandtab = true
opt.shiftwidth = 2
opt.tabstop = 2
opt.softtabstop = 2
opt.smartindent = true
opt.list = true
opt.listchars = { tab = "| ", trail = "·", nbsp = "␣" }
opt.fillchars = { eob = " " }

vim.filetype.add({
	extension = {
		mdx = "markdown",
		templ = "templ",
	},
})

local indent = vim.api.nvim_create_augroup("UserIndentation", { clear = true })
vim.api.nvim_create_autocmd("FileType", {
	group = indent,
	pattern = { "html", "css", "javascript", "javascriptreact", "typescript", "typescriptreact", "json", "yaml", "lua" },
	callback = function()
		vim.opt_local.shiftwidth = 2
		vim.opt_local.tabstop = 2
		vim.opt_local.softtabstop = 2
	end,
})
vim.api.nvim_create_autocmd("FileType", {
	group = indent,
	pattern = { "go", "gomod", "gowork", "rust" },
	callback = function()
		vim.opt_local.expandtab = false
		vim.opt_local.shiftwidth = 4
		vim.opt_local.tabstop = 4
		vim.opt_local.softtabstop = 4
	end,
})
