return {
	{
		"folke/which-key.nvim",
		event = "VeryLazy",
		opts = {
			spec = {
				-- groups
				{ "<leader>a", group = "Actions (LSP, terminal)" },
				{ "<leader>c", group = "Claude" },
				{ "<leader>g", group = "Git" },
				{ "<leader>p", group = "Project" },
				-- labels for existing maps without a desc (labels only, the maps are unchanged)
				{ "<leader>at", desc = "Toggle terminal (toggleterm)", mode = { "n", "x", "s" } },
				{ "<leader>ps", desc = "Grep string in project (ripgrep)" },
				{ "<leader>-", desc = "File explorer (netrw)" },
			},
		},
	},
}
