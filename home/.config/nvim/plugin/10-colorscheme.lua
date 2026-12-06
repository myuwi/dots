vim.pack.add({
  { src = "https://github.com/rose-pine/neovim", name = "rose-pine" },
})

require("rose-pine").setup({
  extend_background_behind_borders = false,
  styles = {
    bold = false,
    italic = true,
    transparency = false,
  },
  groups = {
    border = "highlight_med",
  },
  highlight_groups = {
    NormalFloat = { bg = "none" },
    WinSeparator = { fg = "highlight_low" },
  },
})

vim.cmd.colorscheme("rose-pine")
