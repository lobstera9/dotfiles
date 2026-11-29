return {
	{
		-- already installed as a render-markdown dependency; this enables two modules
		"echasnovski/mini.nvim",
		lazy = false,
		config = function()
			require("mini.pairs").setup() -- auto-close brackets and quotes in insert mode
			require("mini.statusline").setup() -- mode, git branch, diagnostics, file info
			-- notification window, used only for the startup greeting (vim.notify is not replaced)
			require("mini.notify").setup({
				lsp_progress = { enable = false },
				content = { format = function(notif) return notif.msg end }, -- no timestamp prefix
			})
			-- add/delete/replace surroundings; gz prefix because `s` is vim's and `gs` is LSP signature help
			require("mini.surround").setup({
				mappings = {
					add = "gza",
					delete = "gzd",
					find = "gzf",
					find_left = "gzF",
					highlight = "gzh",
					replace = "gzr",
					update_n_lines = "", -- disabled (rarely needed; the default `sn` would make plain `s` wait)
				},
			})
		end,
	},
}
