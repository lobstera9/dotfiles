return {
	{
		-- already installed as a render-markdown dependency; this enables two modules
		"echasnovski/mini.nvim",
		lazy = false,
		config = function()
			require("mini.pairs").setup() -- auto-close brackets and quotes in insert mode
			require("mini.statusline").setup() -- mode, git branch, diagnostics, file info
		end,
	},
}
