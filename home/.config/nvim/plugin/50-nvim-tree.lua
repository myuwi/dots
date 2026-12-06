---@module "snacks"

vim.pack.add({
  "https://github.com/nvim-tree/nvim-web-devicons",
  "https://github.com/folke/snacks.nvim",
  { src = "https://github.com/nvim-tree/nvim-tree.lua", version = "v1.16.0" },
})

vim.g.loaded_netrw = 1
vim.g.loaded_netrwPlugin = 1

local prev = { new_name = "", old_name = "" } -- Prevents duplicate events
vim.api.nvim_create_autocmd("User", {
  pattern = "NvimTreeSetup",
  callback = function()
    local events = require("nvim-tree.api").events
    events.subscribe(events.Event.NodeRenamed, function(data)
      if prev.new_name ~= data.new_name or prev.old_name ~= data.old_name then
        prev = data
        Snacks.rename.on_rename_file(data.old_name, data.new_name)
      end
    end)
  end,
})

require("nvim-tree").setup({
  sync_root_with_cwd = true,
  actions = {
    change_dir = {
      global = true,
    },
  },
  filters = {
    git_ignored = false,
  },
  diagnostics = {
    enable = true,
    show_on_dirs = true,
    show_on_open_dirs = false,
    icons = {
      hint = "H",
      info = "I",
      warning = "W",
      error = "E",
    },
  },
  renderer = {
    root_folder_label = false,
  },
  view = {
    signcolumn = "no",
  },
})

vim.keymap.set("n", "<C-b>", "<cmd>NvimTreeToggle<CR>", { desc = "Toggle Nvim-Tree" })
