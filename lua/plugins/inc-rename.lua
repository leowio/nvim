return {
  "smjonas/inc-rename.nvim",
  keys = {
    {
      "<leader>cr",
      function()
        local inc_rename = require("inc_rename")
        return ":" .. inc_rename.config.cmd_name .. " " .. vim.fn.expand("<cword>")
      end,
      expr = true,
      desc = "Incremental Rename",
    },
  },
  opts = {},
}
