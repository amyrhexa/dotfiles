-- Neovim 0.11.3+ configuration
vim.loader.enable()

vim.g.mapleader = " "
vim.g.maplocalleader = " "

-- Disable netrw before the file explorer is loaded.
vim.g.loaded_netrw = 1
vim.g.loaded_netrwPlugin = 1

require("config.options")
require("config.diagnostics")
require("config.keymaps")
require("config.autocmds")
require("config.lazy")
