return {
	-- only Snacks.terminal is used (as the Claude terminal); no other snacks modules are enabled
	{ "folke/snacks.nvim", priority = 1000, lazy = false, opts = {} },
	{
		"coder/claudecode.nvim",
		dependencies = { "folke/snacks.nvim" },
		lazy = false,
		opts = {
			terminal = {
				provider = "snacks",
				split_side = "right",
				split_width_percentage = 0.40,
				snacks_win_opts = {
					-- snacks turns <Esc><Esc> into "leave terminal mode"; Claude needs both Escs
					keys = { term_normal = false },
				},
			},
		},
	},
}
