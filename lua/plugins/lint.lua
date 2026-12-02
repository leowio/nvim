return {
  {
    "mfussenegger/nvim-lint",
    opts = {
      linters_by_ft = {
        markdown = {},
        javascript = { "eslint" },
        javascriptreact = { "eslint" },
        typescript = { "eslint" },
        typescriptreact = { "eslint" },
      },
    },
    config = function(_, opts)
      local lint = require("lint")
      lint.linters_by_ft = vim.tbl_deep_extend("force", lint.linters_by_ft, opts.linters_by_ft or {})

      _G.toggle_markdown_lint = function()
        if vim.tbl_isempty(lint.linters_by_ft.markdown or {}) then
          lint.linters_by_ft.markdown = { "markdownlint-cli2" }
          vim.notify("Markdown linting enabled")
        else
          lint.linters_by_ft.markdown = {}
          vim.notify("Markdown linting disabled")
        end
        if vim.bo.filetype == "markdown" then
          lint.try_lint()
        end
      end

      vim.api.nvim_create_user_command("ToggleMarkdownLint", toggle_markdown_lint, {})
    end,
  },
}