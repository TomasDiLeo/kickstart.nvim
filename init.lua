-- Punto de entrada: solo carga módulos. El orden importa.
vim.loader.enable()

-- Base (options va primero: define el leader)
require 'config.options'
require 'config.keymaps'
require 'config.diagnostics'
require 'config.autocmds'
require 'config.hooks'

-- Plugins
require 'plugins.ui'
require 'plugins.editing'
require 'plugins.copilot'
require 'plugins.git'
require 'plugins.ruby'
require 'plugins.telescope'
require 'plugins.lsp'
require 'plugins.format'
require 'plugins.completion'
require 'plugins.treesitter'
require 'plugins.debug'
require 'plugins.lint'

-- Opcionales (descomentá para activar)
-- require 'plugins.optional.indent_line'
-- require 'plugins.optional.autopairs'
-- require 'plugins.optional.neo-tree'

-- vim: ts=2 sts=2 sw=2 et
