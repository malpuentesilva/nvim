vim.g.mapleader = " "

require("plugins.conform")
require("plugins.lsp")
require("plugins.blink")
require("config.autocmds")

vim.cmd("colorscheme  catppuccin")

vim.o.scrolloff = 5

-- tab settings
vim.o.tabstop = 4
vim.o.shiftwidth = 4
vim.o.expandtab = true

vim.o.clipboard = "unnamedplus"
vim.o.number = true

vim.o.ignorecase = true
vim.o.hlsearch = true
vim.o.smartcase = true
vim.o.incsearch = true

vim.o.foldlevelstart = 99
-- reload nvim config
vim.keymap.set("n", "<Leader>r", function()
	vim.cmd("w")
	vim.cmd("luafile %")
end)
