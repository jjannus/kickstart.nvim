vim.pack.add { 'https://github.com/stevearc/conform.nvim' }
require('conform').setup {
  notify_on_error = false,
  default_format_opts = {
    lsp_format = 'fallback',
  },
  formatters_by_ft = {
    htmldjango = { 'djlint' },
    json = { 'fixjson' },
    sh = { 'shfmt', 'shellcheck' },
    xml = { 'xmllint' },
    yaml = { 'yamlfmt' },
    python = { 'isort', 'black' },
  },
}

vim.keymap.set({ 'n', 'v' }, '<leader>f', function() require('conform').format { async = true } end, { desc = '[F]ormat buffer' })
