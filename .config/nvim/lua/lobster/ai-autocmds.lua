-- reload buffers that changed on disk (e.g. edited by Claude Code)
local reload_group = vim.api.nvim_create_augroup('LobsterAutoReload', { clear = true })

vim.api.nvim_create_autocmd({ 'FocusGained', 'BufEnter', 'TermLeave', 'CursorHold' }, {
	group = reload_group,
	desc = 'Check if files changed on disk',
	callback = function()
		if vim.fn.mode() ~= 'c' and vim.fn.getcmdwintype() == '' then
			vim.cmd('checktime')
		end
	end,
})

vim.api.nvim_create_autocmd('FileChangedShellPost', {
	group = reload_group,
	desc = 'Notify when a file is reloaded',
	callback = function(event)
		vim.notify('Reloaded ' .. vim.fn.fnamemodify(event.file, ':~:.'), vim.log.levels.INFO)
	end,
})
