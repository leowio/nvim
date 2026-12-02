return {
  "nvim-mini/mini.surround",
  opts = {
    mappings = {
      add = "<leader>Sa",
      delete = "<leader>Sd",
      find = "<leader>Sf",
      find_left = "<leader>SF",
      highlight = "<leader>Sh",
      replace = "<leader>Sr",
      update_n_lines = "<leader>Sn",
    },
  },
  keys = {
    { "<leader>Sa", desc = "Add Surrounding", mode = { "n", "v" } },
    { "<leader>Sd", desc = "Delete Surrounding" },
    { "<leader>Sf", desc = "Find Right Surrounding" },
    { "<leader>SF", desc = "Find Left Surrounding" },
    { "<leader>Sh", desc = "Highlight Surrounding" },
    { "<leader>Sr", desc = "Replace Surrounding" },
    { "<leader>Sn", desc = "Update `MiniSurround.config.n_lines`" },
  },
}
