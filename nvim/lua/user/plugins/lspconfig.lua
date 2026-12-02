-- Mason installs tools and puts its bin dir on PATH
require('mason').setup()
require('mason-lspconfig').setup({
  ensure_installed = { 'intelephense', 'eslint', 'pyright', 'tailwindcss', 'gopls', 'jsonls' },
})

-- Shared defaults merged into every server config (nvim-lspconfig ships the per-server lsp/*.lua files)
vim.lsp.config('*', {
  capabilities = require('cmp_nvim_lsp').default_capabilities(),
})

-- files.exclude replaces intelephense's defaults, so they're repeated here.
-- .claude/worktrees holds full checkouts with vendor and runs the indexer out of memory.
vim.lsp.config('intelephense', {
  settings = {
    intelephense = {
      files = {
        exclude = {
          '**/.git/**',
          '**/.svn/**',
          '**/.hg/**',
          '**/CVS/**',
          '**/.DS_Store/**',
          '**/node_modules/**',
          '**/bower_components/**',
          '**/vendor/**/{Tests,tests}/**',
          '**/.history/**',
          '**/vendor/**/vendor/**',
          '**/.claude/**',
          '**/tmp/**',
        },
      },
    },
  },
})

vim.lsp.config('jsonls', {
  settings = {
    json = {
      schemas = require('schemastore').json.schemas(),
    },
  },
})

vim.lsp.enable({
  'intelephense', -- PHP
  'eslint', -- JavaScript
  'pyright', -- Python
  'tailwindcss', -- Tailwind CSS
  'gopls', -- Go
  'jsonls', -- JSON
})

-- null-ls
require('null-ls').setup({
  sources = {
    require('null-ls').builtins.diagnostics.trail_space.with({ disabled_filetypes = { 'NvimTree' } }),
    require('null-ls').builtins.formatting.prettierd,
    require('null-ls').builtins.diagnostics.phpcs,
    require('null-ls').builtins.diagnostics.phpstan,
    require('null-ls').builtins.formatting.phpcsfixer,
  },
})

require('mason-null-ls').setup({ automatic_installation = true })

-- Keymaps
vim.keymap.set('n', '<Leader>d', '<cmd>lua vim.diagnostic.open_float()<CR>')
vim.keymap.set('n', 'gd', '<cmd>lua vim.lsp.buf.definition()<CR>')
vim.keymap.set('n', 'gi', ':Telescope lsp_implementations<CR>')
vim.keymap.set('n', 'gr', ':Telescope lsp_references<CR>')
vim.keymap.set('n', '<Leader>rn', '<cmd>lua vim.lsp.buf.rename()<CR>')

-- Commands
vim.api.nvim_create_user_command('Format', function() vim.lsp.buf.format() end, {})

-- Diagnostic configuration
-- Nvim 0.11 ships [d, ]d and K; jump.float keeps the float the old goto_next() opened
vim.diagnostic.config({
  virtual_text = true,
  float = {
    source = true,
  },
  jump = {
    float = true,
  },
  signs = {
    text = {
      [vim.diagnostic.severity.ERROR] = '',
      [vim.diagnostic.severity.WARN] = '',
      [vim.diagnostic.severity.INFO] = '',
      [vim.diagnostic.severity.HINT] = '',
    },
  },
})
