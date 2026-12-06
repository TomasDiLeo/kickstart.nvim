-- lua/plugins/rust.lua

-- 1. Install rustaceanvim using Neovim's native package manager
vim.pack.add { 'https://github.com/mrcjkb/rustaceanvim' }

-- 2. Configure rust-analyzer language server
local servers = {
  rust_analyzer = {
    settings = {
      ['rust-analyzer'] = {
        cargo = { allFeatures = true },
        -- checkOnSave accepts a boolean (true) or a table configuration
        checkOnSave = true,
      },
    },
  },
}

for server_name, server_config in pairs(servers) do
  server_config.capabilities = vim.tbl_deep_extend('force', {}, vim.lsp.protocol.make_client_capabilities(), server_config.capabilities or {})
  vim.lsp.config[server_name] = server_config
  vim.lsp.enable(server_name)
end
