return {
  "zbirenbaum/copilot.lua",
  cmd = "Copilot",
  event = "InsertEnter",
  config = function()
    require("copilot").setup({
      suggestion = {
        enabled = true,
        auto_trigger = true, -- Muestra las sugerencias automáticamente al escribir
        debounce = 75,
        keymap = {
          accept = "<Tab>",      -- Aceptar toda la sugerencia (podés cambiarlo a <C-l> o <M-l>)
          accept_word = "<C-w>", -- Aceptar solo la siguiente palabra
          accept_line = "<C-j>", -- Aceptar solo la línea actual
          next = "<M-]>",        -- Ver siguiente sugerencia (Alt + ])
          prev = "<M-[>",        -- Ver sugerencia anterior (Alt + [)
          dismiss = "<C-]>",     -- Descartar sugerencia
        },
      },
      panel = { enabled = false }, -- Desactiva el panel lateral para usar solo inline
    })
  end,
}
