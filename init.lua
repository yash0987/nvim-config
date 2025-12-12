print("Welcome to NEOVIM")

require("config.lazy")

-- use gcc for treesitter, fallback to zig if needed.
require ('nvim-treesitter.install').compilers = { 'gcc', 'zig' }

-- you can disable virtual text to reduce clutter, showing only virtual lines
vim.diagnostic.config({
    virtual_lines = true,
})

vim.api.nvim_set_hl(0, "Normal", { bg = "none" })
vim.api.nvim_set_hl(0, "NormalNC", { bg = "none" })
vim.api.nvim_set_hl(0, "SignColumn", { bg = "none" })
vim.api.nvim_set_hl(0, "Folded", { bg = "none" })

-- disable mouse scroll window, left and right click
vim.opt.mouse = ''

-- to keep cursor fat in all modes
vim.opt.guicursor = "n-v-c-i:block"

vim.opt.number = true
vim.opt.relativenumber = true

vim.opt.shiftwidth = 4
vim.opt.tabstop = 4

vim.opt.wrap = false

-- to copy the text to the system clipboard and paste it outside Vim
vim.opt.clipboard = "unnamedplus"

-- to avoid toggling of sign column
vim.opt.signcolumn = "yes:1"

-- to keep minimal screen lines from above and below during scroll except start and end of file
vim.opt.scrolloff = 8

-- Best search settings :)
vim.opt.ignorecase = true
vim.opt.smartcase = true

vim.opt.cursorline = true
vim.opt.cursorlineopt = "number"

vim.g.mapleader = " "
vim.keymap.set("n", "<leader>pv", vim.cmd.Ex)
-- since Windows Terminal uses Ctrl+v for paste by default.
-- to make below keymap work, you may need to disable or reassign the paste shortcut in Windows Terminal settings.
vim.keymap.set("n", "<C-v>", "<C-q>")

vim.keymap.set("n", "<C-d>", "<C-d>zz")
vim.keymap.set("n", "<C-u>", "<C-u>zz")

-- to move lines in visual mode
vim.keymap.set("v", "<C-j>", ":m '>+1<CR>gv=gv")
vim.keymap.set("v", "<C-k>", ":m '<-2<CR>gv=gv")

-- close terminal
vim.keymap.set("t", "<C-[>", "<C-\\><C-n>")

vim.keymap.set("i", "<C-h>", "<C-W>", {
	desc = "Delete previous word (Ctrl+Backspace)",
	noremap = true,
	silent = true,
})

local win_state = {
	win = -1,
	buf = -1
}

vim.keymap.set("n", "<leader>st", function()
	if not vim.api.nvim_win_is_valid(win_state.win) then
		local buf = win_state.buf
		local win = win_state.win
		local height = math.floor(vim.o.lines * 0.4)
		local win_config = {
			win = 0,
			split = "below",
			height = height
		}

		if not vim.api.nvim_buf_is_valid(win_state.buf) then
			buf = vim.api.nvim_create_buf(false, true)
		end

		if not vim.api.nvim_win_is_valid(win_state.win) then
			win = vim.api.nvim_open_win(buf, true, win_config)
		end

		win_state = { buf = buf, win = win }
		if vim.bo[win_state.buf].buftype ~= 'terminal' then
			vim.cmd.terminal()
		end
	else
		vim.api.nvim_win_hide(win_state.win)
	end
end, {})

vim.api.nvim_create_autocmd('TermOpen', {
	group = vim.api.nvim_create_augroup('custom-term-open', { clear = true }),
	callback = function()
		vim.opt.number = false
		vim.opt.relativenumber = false
	end,
})
