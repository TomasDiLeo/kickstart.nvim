-- Ruby / Rails: ctags y vim-rails

local gh = require('config.util').gh

-- [[ Ctags y Rails support ]]
vim.pack.add { gh 'ludovicchabant/vim-gutentags' }
vim.g.gutentags_enabled = 0 -- Disable automatic tag generation on save
vim.g.gutentags_ctags_exclude = {
  '*.git',
  '*.svg',
  '*.json',
  'node_modules',
  'log',
  'tmp',
  'public',
  'vendor',
}
-- Argumentos avanzados para mejorar la definición de clases/métodos en Ruby
vim.g.gutentags_ctags_extra_args = {
  '--extra=+q',
  '--fields=+afmikKzS',
}

vim.pack.add { gh 'tpope/vim-rails' }
