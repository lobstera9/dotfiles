-- Claude Code key maps (claudecode.nvim), group <leader>c
vim.keymap.set('n', '<leader>cc', '<CMD>ClaudeCode<CR>', { desc = 'Claude: toggle terminal' })
vim.keymap.set('n', '<leader>cf', '<CMD>ClaudeCodeFocus<CR>', { desc = 'Claude: focus terminal' })
vim.keymap.set('n', '<leader>cr', '<CMD>ClaudeCode --resume<CR>', { desc = 'Claude: resume a session' })
vim.keymap.set('n', '<leader>cb', '<CMD>ClaudeCodeAdd %<CR>', { desc = 'Claude: add current buffer' })
vim.keymap.set('v', '<leader>cs', '<CMD>ClaudeCodeSend<CR>', { desc = 'Claude: send selection' })
vim.keymap.set('n', '<leader>ca', '<CMD>ClaudeCodeDiffAccept<CR>', { desc = 'Claude: accept diff' })
vim.keymap.set('n', '<leader>cd', '<CMD>ClaudeCodeDiffDeny<CR>', { desc = 'Claude: deny diff' })

-- git review (gitsigns + diffview), group <leader>g
vim.keymap.set('n', ']h', function() require('gitsigns').nav_hunk('next') end, { desc = 'Git: next hunk' })
vim.keymap.set('n', '[h', function() require('gitsigns').nav_hunk('prev') end, { desc = 'Git: previous hunk' })
vim.keymap.set('n', '<leader>gp', '<CMD>Gitsigns preview_hunk<CR>', { desc = 'Git: preview hunk' })
vim.keymap.set('n', '<leader>gs', '<CMD>Gitsigns stage_hunk<CR>', { desc = 'Git: stage hunk' })
vim.keymap.set('v', '<leader>gs', function()
	require('gitsigns').stage_hunk({ vim.fn.line('.'), vim.fn.line('v') })
end, { desc = 'Git: stage selected lines' })
vim.keymap.set('n', '<leader>gr', '<CMD>Gitsigns reset_hunk<CR>', { desc = 'Git: reset hunk' })
vim.keymap.set('v', '<leader>gr', function()
	require('gitsigns').reset_hunk({ vim.fn.line('.'), vim.fn.line('v') })
end, { desc = 'Git: reset selected lines' })
vim.keymap.set('n', '<leader>gd', '<CMD>DiffviewOpen<CR>', { desc = 'Git: diff view of all changes' })
vim.keymap.set('n', '<leader>gh', '<CMD>DiffviewFileHistory %<CR>', { desc = 'Git: history of current file' })
vim.keymap.set('n', '<leader>gq', '<CMD>DiffviewClose<CR>', { desc = 'Git: close diff view' })

-- window navigation: <A-h/j/k/l> as a one-key addition to <C-w>h/j/k/l
-- (same keys as in the Claude terminal below, so jumping in and out is symmetric)
for _, dir in ipairs({ 'h', 'j', 'k', 'l' }) do
	vim.keymap.set('n', '<A-' .. dir .. '>', '<C-w>' .. dir, { desc = 'Go to window ' .. dir })
end

local ai_group = vim.api.nvim_create_augroup('LobsterAiRemap', { clear = true })

-- in oil / neo-tree, send the file under the cursor (same keys as sending a selection)
vim.api.nvim_create_autocmd('FileType', {
	group = ai_group,
	pattern = { 'oil', 'neo-tree' },
	callback = function(event)
		vim.keymap.set('n', '<leader>cs', '<CMD>ClaudeCodeTreeAdd<CR>',
			{ buffer = event.buf, desc = 'Claude: send file under cursor' })
	end,
})

-- inside the Claude terminal only: <Esc> goes to Claude (interrupt / rewind),
-- <C-q> hides the terminal, <C-Space> toggles between terminal and normal mode
vim.api.nvim_create_autocmd('FileType', {
	group = ai_group,
	pattern = 'claudecode',
	callback = function(event)
		vim.keymap.set('t', '<esc>', '<esc>', { buffer = event.buf, desc = 'Claude: send Esc to Claude' })
		vim.keymap.set('t', '<C-q>', '<CMD>ClaudeCode<CR>', { buffer = event.buf, desc = 'Claude: hide terminal' })
		vim.keymap.set('t', '<C-Space>', [[<C-\><C-n>]], { buffer = event.buf, desc = 'Claude: normal mode' })
		vim.keymap.set('n', '<C-Space>', '<CMD>startinsert<CR>', { buffer = event.buf, desc = 'Claude: back to typing' })
		-- <A-h/j/k/l> jumps to the window in that direction (<C-h/j/k/l> are taken by Claude)
		for _, dir in ipairs({ 'h', 'j', 'k', 'l' }) do
			vim.keymap.set('t', '<A-' .. dir .. '>', [[<C-\><C-n><C-w>]] .. dir,
				{ buffer = event.buf, desc = 'Claude: go to window ' .. dir })
		end
	end,
})
