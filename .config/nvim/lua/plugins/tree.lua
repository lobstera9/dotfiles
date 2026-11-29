return {
	{
		"nvim-neo-tree/neo-tree.nvim",
		branch = "v3.x",
		dependencies = {
			"nvim-lua/plenary.nvim",
			"MunifTanjim/nui.nvim",
			"nvim-tree/nvim-web-devicons",
		},
		cmd = "Neotree",
		keys = {
			{ "<leader>e", "<CMD>Neotree toggle reveal<CR>", desc = "Explorer: toggle file tree" },
			{ "<leader>E", "<CMD>Neotree float toggle reveal<CR>", desc = "Explorer: file tree (float)" },
		},
		opts = {
			window = {
				position = "left",
				width = 30,
				mappings = {
					-- free <Space> so <leader> maps (e.g. <leader>cs) work inside the tree
					["<space>"] = "none",
				},
			},
			filesystem = {
				-- keep `-` (oil) and `<leader>-` (netrw) behaving exactly as before
				hijack_netrw_behavior = "disabled",
				follow_current_file = { enabled = true },
				-- refresh the tree when files change on disk (e.g. edited by Claude)
				use_libuv_file_watcher = true,
				filtered_items = {
					hide_dotfiles = false,
					hide_gitignored = false,
				},
			},
		},
	},
}
