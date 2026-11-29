-- NOTE: to make any of this work you need a language server.
-- If you don't know what that is, you should do some research.

-- Reserve a space in the gutter
vim.opt.signcolumn = 'yes'

-- Add cmp_nvim_lsp capabilities to every language server (Neovim 0.11+ API).
-- Must run before mason-lspconfig enables the servers.
vim.lsp.config('*', {
  capabilities = require('cmp_nvim_lsp').default_capabilities(),
})

local builtin = require('telescope.builtin')

-- This is where you enable features that only work
-- if there is a language server active in the file
vim.api.nvim_create_autocmd('LspAttach', {
	desc = 'LSP actions',
	callback = function(event)
		-- buffer-local opts with a description (shown by which-key)
		local function opts(desc) return {buffer = event.buf, desc = desc} end

		vim.keymap.set('n', 'K', '<cmd>lua vim.lsp.buf.hover()<cr>', opts('LSP hover'))
		vim.keymap.set('n', 'gd', '<cmd>lua vim.lsp.buf.definition()<cr>', opts('LSP go to definition'))
		--vim.keymap.set('n', 'gd', builtin.lsp_type_definitions, opts)
		vim.keymap.set('n', 'gD', '<cmd>lua vim.lsp.buf.declaration()<cr>', opts('LSP go to declaration'))
		--vim.keymap.set('n', 'gD', builtin.lsp_definitions, opts)
		--vim.keymap.set('n', 'gi', '<cmd>lua vim.lsp.buf.implementation()<cr>', opts)
		vim.keymap.set('n', 'gi', builtin.lsp_implementations, opts('LSP implementations'))
		vim.keymap.set('n', 'go', '<cmd>lua vim.lsp.buf.type_definition()<cr>', opts('LSP go to type definition'))
		vim.keymap.set('n', 'gr', '<cmd>lua vim.lsp.buf.references()<cr>', opts('LSP references'))
		vim.keymap.set('n', 'gr',builtin.lsp_references, opts('LSP references'))
		vim.keymap.set('n', 'gs', '<cmd>lua vim.lsp.buf.signature_help()<cr>', opts('LSP signature help'))
		vim.keymap.set({'n','v'}, '<leader>ar', '<cmd>lua vim.lsp.buf.rename()<cr>', opts('LSP rename'))
		vim.keymap.set({'n','x','v'}, '<leader>af', '<cmd>lua vim.lsp.buf.format({async = true})<cr>', opts('LSP format'))
		vim.keymap.set({'n','v'}, '<leader>aa', '<cmd>lua vim.lsp.buf.code_action()<cr>', opts('LSP code action'))
		vim.keymap.set('n','gb',builtin.buffers,opts('Telescope buffers'));
		-- Keymap to show diagnostic message under the cursor
		vim.keymap.set('n', '<leader>ae', vim.diagnostic.open_float, {
			desc = 'Show diagnostic message',
			noremap = true,
			silent = true,
		})
	end,
})

-- You'll find a list of language servers here:
-- https://github.com/neovim/nvim-lspconfig/blob/master/doc/configs.md
-- These are example language servers. 
-- require('lspconfig').gleam.setup({})
-- require('lspconfig').rust_analyzer.setup({})
-- require('lspconfig').pyright.setup({})

require('mason').setup({})
require('mason-lspconfig').setup({
  -- Replace the language servers listed here 
  -- with the ones you want to install
    ensure_installed = {'lua_ls', 'rust_analyzer', 'pyright', 'jdtls'},
    -- mason-lspconfig v2 starts installed servers itself (vim.lsp.enable);
    -- the old `handlers` option is no longer read
    -- jdtls is started by nvim-jdtls in ftplugin/java.lua, so don't start it twice
    automatic_enable = { exclude = { 'jdtls' } },
})

local cmp = require('cmp')
local luasnip = require('luasnip')
-- load VS Code style snippets from friendly-snippets
require('luasnip.loaders.from_vscode').lazy_load()

cmp.setup({
  sources = {
    {name = 'nvim_lsp'},
    {name = 'luasnip'},
    {name = 'nvim_lua'},
    {name = 'path'},
    {name = 'buffer'},
  },
  snippet = {
    expand = function(args)
      luasnip.lsp_expand(args.body)
    end,
  },
  mapping = cmp.mapping.preset.insert({}),
})

