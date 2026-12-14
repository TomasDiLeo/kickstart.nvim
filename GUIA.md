# Dónde está cada cosa

| Quiero cambiar...                  | Archivo (dentro de `lua/`)     |
|------------------------------------|--------------------------------|
| Opciones (números, clipboard...)   | `config/options.lua`           |
| Atajos generales                   | `config/keymaps.lua`           |
| Errores y warnings                 | `config/diagnostics.lua`       |
| Autocomandos                       | `config/autocmds.lua`          |
| Colores, statusline, íconos        | `plugins/ui.lua`               |
| Surround, textobjects, indentación | `plugins/editing.lua`          |
| Copilot                            | `plugins/copilot.lua`          |
| Gitsigns y Diffview                | `plugins/git.lua`              |
| Rails y ctags                      | `plugins/ruby.lua`             |
| Búsqueda (Telescope)               | `plugins/telescope.lua`        |
| Agregar un language server         | `plugins/lsp/servers.lua`      |
| Atajos de LSP                      | `plugins/lsp/keymaps.lua`      |
| Rust                               | `plugins/rust.lua`             |
| Formateo                           | `plugins/format.lua`           |
| Autocompletado                     | `plugins/completion.lua`       |
| Treesitter                         | `plugins/treesitter.lua`       |
| Debugger / linter                  | `plugins/debug.lua`, `lint.lua`|

Plugin nuevo: creá `lua/plugins/nombre.lua` (con `vim.pack.add` + `setup`)
y sumá `require 'plugins.nombre'` en `init.lua`. Los atajos de un plugin van en su archivo.

`_sin_usar/` no se carga; son los archivos que ya estaban desconectados.
