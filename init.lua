-- nvim-treesitter and the built-in message UI need 0.12. Stop early with a
-- clear message instead of a wall of plugin errors.
if vim.fn.has("nvim-0.12") == 0 then
  vim.api.nvim_echo({ { "This config needs Neovim 0.12 or newer. See README.md.\n", "ErrorMsg" } }, true, {})
  return
end

vim.loader.enable() -- cache compiled Lua for faster startup

vim.g.mapleader = " "
vim.g.maplocalleader = " "
-- The snacks explorer replaces netrw; disable it before plugins load.
vim.g.loaded_netrw = 1
vim.g.loaded_netrwPlugin = 1
-- No plugin here is a remote plugin, so skip the Python/Node/Perl/Ruby hosts
-- (and their :checkhealth warnings).
vim.g.loaded_python3_provider = 0
vim.g.loaded_node_provider = 0
vim.g.loaded_perl_provider = 0
vim.g.loaded_ruby_provider = 0

require("config.settings")
require("config.keymaps")
require("config.autocommands")
require("config.lazy") -- Bootstrap lazy.nvim and import plugins
