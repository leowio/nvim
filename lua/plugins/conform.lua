return {
  {
    "mason-org/mason.nvim",
    opts = { ensure_installed = { "eslint_d", "oxfmt" } },
  },
  {
    "stevearc/conform.nvim",
    optional = true,
    opts = function(_, opts)
      local ft_with_oxfmt = {
        "javascript",
        "javascriptreact",
        "typescript",
        "typescriptreact",
        "json",
        "jsonc",
        "yaml",
        "markdown",
        "markdown.mdx",
        "css",
        "scss",
        "less",
        "html",
        "graphql",
      }

      opts.formatters_by_ft = opts.formatters_by_ft or {}

      for _, ft in ipairs(ft_with_oxfmt) do
        opts.formatters_by_ft[ft] = { "oxfmt", "eslint_d" }
      end
    end,
  },
}
