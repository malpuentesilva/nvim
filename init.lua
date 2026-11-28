vim.g.mapleader = " "

require ('plugins.conform')
require ('plugins.lsp')

vim.cmd("colorscheme  catppuccin")

vim.opt.scrolloff = 5

-- tab settings
vim.opt.tabstop = 4
vim.opt.shiftwidth = 4
vim.opt.expandtab = true

vim.opt.clipboard = "unnamedplus"

-- reload nvim config
vim.keymap.set("n", "<Leader>r", function()
  vim.cmd("w")
  vim.cmd("luafile %")
end)
