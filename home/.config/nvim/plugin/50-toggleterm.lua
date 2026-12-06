vim.pack.add({ "https://github.com/akinsho/toggleterm.nvim" })

require("toggleterm").setup({
  highlights = require("rose-pine.plugins.toggleterm"),
  float_opts = {
    border = "curved",
  },
})

local function toggle(cmd)
  return function()
    require("toggleterm.terminal").Terminal:new({ cmd = cmd, direction = "float" }):toggle()
  end
end

vim.keymap.set("n", "<leader>lg", toggle("lazygit"), { desc = "Open LazyGit" })
