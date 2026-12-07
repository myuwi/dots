vim.pack.add({
  "https://github.com/nvim-lua/plenary.nvim",
  "https://github.com/nvim-telescope/telescope.nvim",
  "https://github.com/nvim-telescope/telescope-fzf-native.nvim",
})

require("pack_hooks").post_checkout("telescope-fzf-native.nvim", function(data)
  vim.system({ "make" }, { cwd = data.path }):wait()
end)

require("which-key").add({
  { "<leader>p", group = "Telescope" },
})

local telescope = require("telescope")
local builtin = require("telescope.builtin")
local layout_strategies = require("telescope.pickers.layout_strategies")

layout_strategies.horizontal_merged = function(picker, max_columns, max_lines, layout_config)
  local layout = layout_strategies.horizontal(picker, max_columns, max_lines, layout_config)

  layout.results.borderchars = { "─", "│", "─", "│", "╭", "╮", "│", "│" }
  layout.results.height = layout.results.height + 1
  layout.results.title = layout.prompt.title

  return layout
end

telescope.setup({
  defaults = {
    file_ignore_patterns = {
      "^.git/",
    },
    entry_prefix = " ",
    selection_caret = " ",
    prompt_prefix = " > ",
    layout_strategy = "horizontal_merged",
  },
  pickers = {
    find_files = {
      hidden = true,
    },
    live_grep = {
      additional_args = { "--hidden" },
    },
  },
})
telescope.load_extension("fzf")

vim.keymap.set("n", "<C-p>", builtin.find_files, { desc = "Telescope: Find Files" })
vim.keymap.set("n", "<leader>pf", builtin.find_files, { desc = "Telescope: Find Files" })
vim.keymap.set("n", "<leader>pg", builtin.live_grep, { desc = "Telescope: Live Grep" })
vim.keymap.set("n", "<leader>ph", builtin.help_tags, { desc = "Telescope: Help Tags" })
vim.keymap.set("n", "<leader>pb", builtin.buffers, { desc = "Telescope: Buffers" })
