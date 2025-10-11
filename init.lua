print("Welcome to NEOVIM")

require("config.lazy")

-- use gcc for treesitter, fallback to zig if needed.
require ('nvim-treesitter.install').compilers = { 'gcc', 'zig' }

vim.api.nvim_set_hl(0, "Normal", { bg = "none" })
vim.api.nvim_set_hl(0, "NormalNC", { bg = "none" })
vim.api.nvim_set_hl(0, "SignColumn", { bg = "none" })
vim.api.nvim_set_hl(0, "Folded", { bg = "none" })

-- disable mouse scroll window, left and right click
vim.opt.mouse = ''

-- to keep cursor fat in all modes
vim.opt.guicursor = "n-v-c:block,i:block"

vim.opt.number = true
vim.opt.relativenumber = true

vim.opt.shiftwidth = 4
vim.opt.tabstop = 4

vim.opt.wrap = false

-- to copy the text to the system clipboard and paste it outside Vim
vim.opt.clipboard = "unnamedplus"

vim.g.mapleader = " "
vim.keymap.set("n", "<leader>pv", vim.cmd.Ex)
-- since Windows Terminal uses Ctrl+v for paste by default.
-- to make below keymap work, you may need to disable or reassign the paste shortcut in Windows Terminal settings.
vim.keymap.set("n", "<C-v>", "<C-q>")

vim.keymap.set("n", "<C-d>", "<C-d>zz")
vim.keymap.set("n", "<C-u>", "<C-u>zz")

-- close terminal
vim.keymap.set("t", "<C-[>", "<C-\\><C-n>")

vim.keymap.set("i", "<C-h>", "<C-W>", {
	desc = "Delete previous word (Ctrl+Backspace)",
	noremap = true,
	silent = true,
})

vim.keymap.set("n", "<leader>st", function()
	vim.cmd.vnew()
	vim.cmd.terminal()
	vim.cmd.wincmd("J")
	vim.api.nvim_win_set_height(0, 15)
end)

vim.api.nvim_create_autocmd('TermOpen', {
	group = vim.api.nvim_create_augroup('custom-term-open', { clear = true }),
	callback = function()
		vim.opt.number = false
		vim.opt.relativenumber = false
	end,
})
