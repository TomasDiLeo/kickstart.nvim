-- GitHub Copilot: atajos y color de las sugerencias

local gh = require('config.util').gh

-- [[ GitHub Copilot ]]
vim.pack.add { gh 'zbirenbaum/copilot.lua' }
require('copilot').setup {
  suggestion = {
    enabled = true,
    auto_trigger = true,
    debounce = 75,
    keymap = {
      accept = '<Tab>',
      accept_word = '<C-w>',
      accept_line = '<C-j>',
      next = '<M-]>',
      prev = '<M-[>',
      dismiss = '<C-]>',
    },
  },
  panel = { enabled = false },
}

local function set_copilot_suggestion_hl()
  vim.api.nvim_set_hl(0, 'CopilotSuggestion', {
    fg = '#FF85CC',
    ctermfg = 60,
    italic = true,
  })
end

set_copilot_suggestion_hl()
vim.api.nvim_create_autocmd('ColorScheme', {
  pattern = '*',
  callback = set_copilot_suggestion_hl,
})
