-- Override LazyVim root detection to always use the original startup directory.
-- LazyVim.root is a callable table (has methods + __call), so we must preserve
-- the table interface while overriding the call behavior.
vim.api.nvim_create_autocmd("User", {
  pattern = "VeryLazy",
  once = true,
  callback = function()
    local startup_cwd = vim.g.startup_cwd
    if LazyVim and type(LazyVim) == "table" and LazyVim.root then
      local orig_root = LazyVim.root
      LazyVim.root = setmetatable({}, {
        __index = orig_root,
        __call = function()
          return startup_cwd
        end,
      })
    end
  end,
})

vim.api.nvim_create_autocmd({ "FocusGained", "BufEnter", "CursorHold", "CursorHoldI" }, {
  group = vim.api.nvim_create_augroup("auto_reload", { clear = true }),
  pattern = "*",
  callback = function()
    if vim.fn.getcmdwintype() == "" then
      vim.cmd("checktime")
    end
  end,
})

-- Disable LazyVim's spell checking autocmd
vim.api.nvim_clear_autocmds({
  group = "lazyvim_wrap_spell",
})

if not _G.auto_reload_timer then
  _G.auto_reload_timer = vim.uv.new_timer()
  _G.auto_reload_timer:start(
    1000,
    1000,
    vim.schedule_wrap(function()
      local mode = vim.api.nvim_get_mode().mode
      if mode == "n" and vim.fn.getcmdwintype() == "" and not vim.bo.modified then
        vim.cmd("silent! checktime")
      end
    end)
  )
end
