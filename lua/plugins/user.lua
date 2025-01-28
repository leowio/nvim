-- You can also add or configure plugins by creating files in this `plugins/` folder

---@type LazySpec
return {
  -- customize alpha options
  {
    "goolord/alpha-nvim",
    opts = function(_, opts)
      -- customize the dashboard header
      opts.section.header.val = {
        "LEO'S NVIM",
      }
      return opts
    end,
  },

  {
    "rcarriga/nvim-notify",
    enabled = false,
  },

  {
    "akinsho/toggleterm.nvim",
    enabled = false,
  },
}
