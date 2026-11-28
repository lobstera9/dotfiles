return {
	{
		"lewis6991/gitsigns.nvim",
		lazy = false,
		opts = {
			-- inline blame stays with git-blame.nvim
			current_line_blame = false,
		},
	},
	{
		"sindrets/diffview.nvim",
		cmd = { "DiffviewOpen", "DiffviewClose", "DiffviewFileHistory" },
	},
}
