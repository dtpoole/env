require('opts')
require('keymaps')
require('lz.n').load('plugins')

-- nvim only auto-starts treesitter for a few builtin filetypes; start it for
-- any buffer whose language has an installed parser. pcall: no parser -> no-op.
vim.api.nvim_create_autocmd('FileType', {
  group = vim.api.nvim_create_augroup('treesitter-start', { clear = true }),
  callback = function(args)
    pcall(vim.treesitter.start, args.buf)
  end,
})
