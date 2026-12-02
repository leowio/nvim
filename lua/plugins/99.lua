return {
  "ThePrimeagen/99",
  config = function()
    local _99 = require("99")
    local cwd = vim.uv.cwd()
    local basename = vim.fs.basename(cwd)

    _99.setup({
      provider = _99.Providers.ClaudeCodeProvider,
      model = "claude-sonnet-4-6",
      logger = {
        level = _99.DEBUG,
        path = "/tmp/" .. basename .. ".99.debug",
        print_on_error = true,
      },
    })

    -- Fix 99 windows rendering behind snacks explorer (default zindex is 1).
    -- Wrap exported functions to bump zindex on created windows.
    local win_mod = require("99.window")
    local function patch_zindex(win)
      if win and win.win_id and vim.api.nvim_win_is_valid(win.win_id) then
        local cfg = vim.api.nvim_win_get_config(win.win_id)
        if cfg.zindex and cfg.zindex <= 1 then
          cfg.zindex = 100
          vim.api.nvim_win_set_config(win.win_id, cfg)
        end
      end
      return win
    end

    local orig_capture_input = win_mod.capture_input
    win_mod.capture_input = function(...)
      return patch_zindex(orig_capture_input(...))
    end

    local orig_centered_window = win_mod.create_centered_window
    win_mod.create_centered_window = function(...)
      local win, config = orig_centered_window(...)
      patch_zindex(win)
      return win, config
    end

    local orig_centered_msg = win_mod.display_centered_message
    win_mod.display_centered_message = function(...)
      return patch_zindex(orig_centered_msg(...))
    end

    local orig_fullscreen_msg = win_mod.display_full_screen_message
    win_mod.display_full_screen_message = function(...)
      return patch_zindex(orig_fullscreen_msg(...))
    end

    local orig_display_error = win_mod.display_error
    win_mod.display_error = function(...)
      return patch_zindex(orig_display_error(...))
    end

    vim.keymap.set("n", "<leader>as", function()
      _99.search()
    end, { desc = "99 Search" })

    vim.keymap.set("n", "<leader>ao", function()
      _99.open()
    end, { desc = "99 Open" })

    vim.keymap.set("v", "<leader>av", function()
      _99.visual()
    end, { desc = "99 Visual" })

    vim.keymap.set("n", "<leader>ax", function()
      _99.stop_all_requests()
    end, { desc = "99 Stop All Requests" })
  end,
}
