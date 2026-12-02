return {
  {
    "mason-org/mason.nvim",
    opts = {},
  },
  {
    "neovim/nvim-lspconfig",
    -- Load before session-restored buffers so their LSP clients are enabled.
    lazy = false,
    opts = function(_, opts)
      -- Disable inlay hints globally — major perf drain on large TS repos
      opts.inlay_hints = { enabled = false }
      opts.servers = opts.servers or {}

      -- Always disable marksman
      opts.servers.marksman = { enabled = false }

      -- TypeScript 7's native LSP is exposed by the stable `tsc` executable.
      -- Keep the `tsgo` server definition for its root and Deno handling, but
      -- bypass Mason's still-preview `tsgo` package.
      opts.servers.tsgo = {
        mason = false,
        cmd = { "tsc", "--lsp", "--stdio" },
      }
      opts.servers.tsserver = { enabled = false }
      opts.servers.ts_ls = { enabled = false }
      opts.servers.vtsls = { enabled = false }
    end,
  },
}
