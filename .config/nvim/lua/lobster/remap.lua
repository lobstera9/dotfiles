vim.g.mapleader = " "
vim.g.maplocalleader = "\\"
vim.keymap.set("n", "<leader>-", "<CMD>Oil .<CR>", { desc = "Open project root (cwd)" })
vim.keymap.set("n", "-", "<CMD>Oil<CR>", { desc = "Open parent directory" })

-- ToggleTerm key maps

-- opens terminal in normal visual and 'x' mode
vim.keymap.set({'n','v','x'},'<leader>at','<CMD>ToggleTerm<CR>')
-- escapes the insert mode in terminal
vim.keymap.set('t','<esc>',[[<C-\><C-n>]])

