-- Rust: rustaceanvim se encarga de levantar rust-analyzer
vim.g.rustaceanvim = {
  server = {
    default_settings = {
      ['rust-analyzer'] = {
        cargo = { allFeatures = true },
        checkOnSave = true,
      },
    },
  },
}

vim.pack.add { 'https://github.com/mrcjkb/rustaceanvim' }
