return {
  -- friendly-snippets
  { "rafamadriz/friendly-snippets" },

  -- LuaSnip configuration
  {
    "L3MON4D3/LuaSnip",
    dependencies = { "rafamadriz/friendly-snippets" },
    opts = {
      history = true,
      delete_check_events = "TextChanged",
    },
    config = function(_, opts)
      local luasnip = require("luasnip")
      luasnip.setup(opts)

      -- Load VSCode-style snippets from friendly-snippets
      require("luasnip.loaders.from_vscode").lazy_load()

      -- Extend filetypes with React snippets
      luasnip.filetype_extend("javascript", { "javascriptreact" })
      luasnip.filetype_extend("typescript", { "typescriptreact" })
      luasnip.filetype_extend("javascriptreact", { "react" })
      luasnip.filetype_extend("typescriptreact", { "react", "react-ts" })
    end,
  },
}
