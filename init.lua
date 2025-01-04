print("Welcome to NEOVIM")

require("config.lazy")

-- use zig compiler for treesitter
require ('nvim-treesitter.install').compilers = { 'zig' }

vim.opt.shiftwidth = 4
vim.opt.number = true
vim.opt.relativenumber = true

-- to copy the text to the system clipboard and paste it outside Vim
vim.opt.clipboard = "unnamedplus"
