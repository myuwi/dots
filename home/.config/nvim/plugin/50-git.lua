vim.pack.add({
  "https://github.com/nvim-mini/mini.diff",
  "https://github.com/lewis6991/gitsigns.nvim",
})

require("which-key").add({
  { "<leader>g", group = "Git" },
})

require("mini.diff").setup({
  view = { style = "sign" },
  mappings = {
    goto_first = "[G",
    goto_last = "]G",
    goto_prev = "[g",
    goto_next = "]g",
  },
  options = {
    algorithm = "myers",
  },
})

require("gitsigns").setup({
  current_line_blame = true,
})

-- stylua: ignore
vim.keymap.set("n", "<leader>go", function() require("mini.diff").toggle_overlay(0) end, { desc = "Toggle mini.diff overlay" })
