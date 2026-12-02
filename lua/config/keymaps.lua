-- Keymaps are automatically loaded on the VeryLazy event
-- Default keymaps that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/keymaps.lua
-- Add any additional keymaps here

-- Make ff/ee always open at project root, remove fF/eE
vim.keymap.set("n", "<leader>ff", function() Snacks.picker.files({ cwd = vim.g.startup_cwd }) end,
  { desc = "Find Files (Root)" })
vim.keymap.del("n", "<leader>fF")
vim.keymap.set("n", "<leader>e", function() Snacks.picker.explorer({ cwd = vim.g.startup_cwd }) end,
  { desc = "Explorer (Root)" })

-- Clear quickfix list
vim.keymap.set("n", "<leader>xcq", function()
  vim.fn.setqflist({}, "r")
  vim.notify("Quickfix list cleared", vim.log.levels.INFO)
end, { desc = "Clear Quickfix List" })
