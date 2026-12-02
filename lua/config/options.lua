-- Share yanks with the system clipboard.
vim.opt.clipboard = "unnamedplus"
-- Options are automatically loaded before lazy.nvim startup
-- Default options that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/options.lua
-- Add any additional options here

-- Lock root to the directory where Neovim was originally opened
vim.g.startup_cwd = vim.uv.cwd()
vim.opt.autochdir = false

-- Automatically reload files when changed externally
vim.opt.autoread = true
vim.opt.spell = false
