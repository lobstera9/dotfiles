return {
	-- {"mason-org/mason.nvim",opts={}},
	{
		'stevearc/oil.nvim',
		---@module 'oil'
		---@type oil.SetupOpts
		opts={
		view_options={
			show_hidden = true,
			is_hidden_file = function(name, bufnr)
				return vim.startswith(name, ".")
			end,
		},
		},
		-- Optional dependencies
		dependencies = { { "echasnovski/mini.icons", opts = {} } },
		-- dependencies = { "nvim-tree/nvim-web-devicons" }, -- use if you prefer nvim-web-devicons
		-- Lazy loading is not recommended because it is very tricky to make it work correctly in all situations.
		lazy = false,
	},
	{ "EdenEast/nightfox.nvim" }, -- lazy
	{
		'nvim-telescope/telescope.nvim', branch = 'master', -- master works with nvim-treesitter's main branch; 0.1.x calls the removed ft_to_lang
		dependencies = { 'nvim-lua/plenary.nvim' }
	},
	{"mfussenegger/nvim-jdtls"},
	{'nvim-tree/nvim-web-devicons'},
	{"f-person/git-blame.nvim"},
	-- LSP Support
	{ "neovim/nvim-lspconfig"},
	{ "williamboman/mason.nvim" },
	{ "williamboman/mason-lspconfig.nvim" },
	-- Autocompletion
	{ "hrsh7th/nvim-cmp" },
	{ "hrsh7th/cmp-buffer" },
	{ "hrsh7th/cmp-path" },
	{ "saadparwaiz1/cmp_luasnip" },
	{ "hrsh7th/cmp-nvim-lsp" },
	{ "hrsh7th/cmp-nvim-lua" },
	-- Snippets
	{ "L3MON4D3/LuaSnip" },
	{ "rafamadriz/friendly-snippets" },
	{"nvim-telescope/telescope-ui-select.nvim"},
	{
	'MeanderingProgrammer/render-markdown.nvim',
	dependencies = {
		{
			'nvim-treesitter/nvim-treesitter',
			branch = 'main',
			lazy = false,
			build = ':TSUpdate',
			config = function()
				require('nvim-treesitter').install({ 'markdown', 'markdown_inline', 'lua', 'vim', 'vimdoc', 'java', 'rust', 'python' })
				vim.api.nvim_create_autocmd('FileType', {
					callback = function(args)
						pcall(vim.treesitter.start, args.buf)
					end,
				})
			end,
		},
		'echasnovski/mini.nvim',
	},
	---@module 'render-markdown'
	---@type render.md.UserConfig
	opts = {},
},
{'akinsho/toggleterm.nvim', version = "*", config = true},
{
	"3rd/image.nvim",
	build = false, -- avoids luarocks build errors by using the ImageMagick CLI
	opts = {
		processor = "magick_cli",
		integrations = {
			--markdown = {
			--	only_render_image_at_cursor = false, -- keeps rendered diagrams visible when moving away
			--},
		},
	},
},
{
	"3rd/diagram.nvim",
	dependencies = { "3rd/image.nvim" },
	ft = { "markdown" },
	opts = {
		events = {
			-- diagram.nvim's own (blocking) render loop is disabled;
			-- lua/diagram_async.lua drives rendering instead.
			render_buffer = {},
			clear_buffer = {},
		},
		renderer_options = {
			mermaid = {
				background = "transparent",
				theme = "dark",
				scale = 1,
				cli_args = { "--size", "1200" }, -- this mmdc has no --width; --size caps max width/height
			},
		},
	},
	config = function(_, opts)
		require("diagram").setup(opts)
		require("diagram_async").setup(opts.renderer_options)
	end,
},



}
