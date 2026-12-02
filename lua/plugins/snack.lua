return {
  "folke/snacks.nvim",
  opts = {
    picker = {
      sources = {
        files = {
          hidden = true,
          config = function(opts)
            opts.cwd = vim.g.startup_cwd
            return opts
          end,
        },
        grep = {
          hidden = true,
          config = function(opts)
            opts.cwd = vim.g.startup_cwd
            return opts
          end,
        },
        grep_word = {
          config = function(opts)
            opts.cwd = vim.g.startup_cwd
            return opts
          end,
        },
        explorer = {
          hidden = true,
        },
      },
      layout = {
        layout = {
          backdrop = true,
        },
      },
      actions = {
        toggle_cwd = function() end,
        qflist_fallback = function(picker)
          -- Use fallback to include current item if nothing is selected
          local items = picker:selected({ fallback = true })
          if #items == 0 then
            return
          end

          -- Convert picker items to quickfix format
          local qf_items = {}
          for _, item in ipairs(items) do
            -- Handle items with file property
            if item.file then
              local qf_item = {
                filename = item.file,
                lnum = (item.pos and item.pos.row) or 1,
                col = (item.pos and item.pos.col) or 1,
                text = item.text or "",
              }
              table.insert(qf_items, qf_item)
            -- Handle items with LSP location
            elseif item.loc and item.loc.uri then
              local uri = item.loc.uri
              local filename = vim.uri_to_fname(uri)
              local range = item.loc.range or {}
              local start = range.start or {}
              local qf_item = {
                filename = filename,
                lnum = (start.line or 0) + 1,
                col = (start.character or 0) + 1,
                text = item.text or "",
              }
              table.insert(qf_items, qf_item)
            end
          end

          if #qf_items > 0 then
            vim.fn.setqflist(qf_items, "a")
            vim.notify(string.format("Added %d item(s) to quickfix list", #qf_items), vim.log.levels.INFO)
          end
        end,
      },
      win = {
        input = {
          keys = {
            ["<C-q>"] = { "qflist_fallback", mode = { "n", "i" }, desc = "Add to Quickfix List" },
            ["<C-Q>"] = { "qflist_all", mode = { "n", "i" }, desc = "Add All to Quickfix List" },
            ["H"] = { "toggle_hidden", mode = { "n" }, desc = "Toggle Hidden Files" },
            ["I"] = { "toggle_ignored", mode = { "n" }, desc = "Toggle Ignored Files" },
          },
        },
      },
    },
  },
}
