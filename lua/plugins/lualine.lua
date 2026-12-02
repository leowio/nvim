return {
  {
    "nvim-lualine/lualine.nvim",
    init = function()
      -- Disable trouble.nvim symbol information in statusline (must be set before plugin loads)
      vim.g.trouble_lualine = false
    end,
    opts = function(_, opts)
      -- Flat separators instead of angled
      opts.options = opts.options or {}
      opts.options.section_separators = { left = "", right = "" }
      opts.options.component_separators = { left = "|", right = "|" }

      opts.sections = opts.sections or {}

      -- Language/filetype in lualine_z
      opts.sections.lualine_z = {}

      -- Remove snacks from lualine_y, keep progress
      opts.sections.lualine_y = {
        { "progress", padding = { left = 1, right = 1 } },
      }
    end,
  },
}
