-- nightfox colorscheme setup
require("nightfox")
vim.cmd("colorscheme carbonfox")

-- telescope defaults
local builtin = require('telescope.builtin')
vim.keymap.set('n', '<leader>pf', builtin.find_files, { desc = 'Telescope find files' })
vim.keymap.set('n', '<C-p>', builtin.git_files, { desc = 'Telescope find files' })
vim.keymap.set('n', '<leader>ps', function()
builtin.grep_string({search = vim.fn.input("Grep > ")});end);
vim.keymap.set('n', '<leader>pg', builtin.live_grep, { desc = 'Telescope live grep (results as you type)' })
vim.keymap.set('n', '<leader>pb', builtin.buffers, { desc = 'Telescope buffers' })
vim.keymap.set('n', '<leader>ph', builtin.help_tags, { desc = 'Telescope help tags' })
vim.keymap.set('n', '<leader>pd', builtin.diagnostics, { desc = 'Telescope diagnostics' })
vim.keymap.set('n', '<leader>pr', builtin.resume, { desc = 'Telescope resume last picker' })

-- git blame setup
require('gitblame').setup{
  enabled=true
}
require('lobster.lsp')

-- telescope ui setup
require("telescope").setup {
  extensions = {
    ["ui-select"] = {
      require("telescope.themes").get_dropdown {
        -- even more opts
      }
    }
  }
}
require("telescope").load_extension("ui-select")

-- ToggelTerm Setup
require('toggleterm').setup{
	size=20,
	direction = 'float',
	float_opts = {
		border = 'curved',
		title_pos= 'center'
	}
}

