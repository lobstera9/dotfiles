-- quality-of-life options (number, tabstop etc. stay in lobster/init.lua)
vim.opt.updatetime = 250 -- CursorHold sooner: faster reload of changed files and gitsigns
vim.opt.undofile = true -- keep undo history across restarts
vim.opt.ignorecase = true -- case-insensitive search...
vim.opt.smartcase = true -- ...unless the pattern has a capital
vim.opt.scrolloff = 8 -- keep 8 lines visible above/below the cursor
vim.opt.clipboard = 'unnamedplus' -- yank/paste use the system clipboard (wl-copy)
