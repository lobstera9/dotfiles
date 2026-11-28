-- Claude Code key maps (claudecode.nvim), group <leader>c
vim.keymap.set('n', '<leader>cc', '<CMD>ClaudeCode<CR>', { desc = 'Claude: toggle terminal' })
vim.keymap.set('n', '<leader>cf', '<CMD>ClaudeCodeFocus<CR>', { desc = 'Claude: focus terminal' })
vim.keymap.set('n', '<leader>cr', '<CMD>ClaudeCode --resume<CR>', { desc = 'Claude: resume a session' })
vim.keymap.set('n', '<leader>cb', '<CMD>ClaudeCodeAdd %<CR>', { desc = 'Claude: add current buffer' })
vim.keymap.set('v', '<leader>cs', '<CMD>ClaudeCodeSend<CR>', { desc = 'Claude: send selection' })
vim.keymap.set('n', '<leader>ca', '<CMD>ClaudeCodeDiffAccept<CR>', { desc = 'Claude: accept diff' })
vim.keymap.set('n', '<leader>cd', '<CMD>ClaudeCodeDiffDeny<CR>', { desc = 'Claude: deny diff' })

local ai_group = vim.api.nvim_create_augroup('LobsterAiRemap', { clear = true })

-- in oil, send the file under the cursor (same keys as sending a selection)
vim.api.nvim_create_autocmd('FileType', {
	group = ai_group,
	pattern = 'oil',
	callback = function(event)
		vim.keymap.set('n', '<leader>cs', '<CMD>ClaudeCodeTreeAdd<CR>',
			{ buffer = event.buf, desc = 'Claude: send file under cursor' })
	end,
})

-- inside the Claude terminal only: <Esc> goes to Claude (interrupt / rewind),
-- <C-q> hides the terminal, <C-\><C-n> (built in) enters normal mode
vim.api.nvim_create_autocmd('FileType', {
	group = ai_group,
	pattern = 'claudecode',
	callback = function(event)
		vim.keymap.set('t', '<esc>', '<esc>', { buffer = event.buf, desc = 'Claude: send Esc to Claude' })
		vim.keymap.set('t', '<C-q>', '<CMD>ClaudeCode<CR>', { buffer = event.buf, desc = 'Claude: hide terminal' })
	end,
})
