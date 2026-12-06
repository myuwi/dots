vim.pack.add({ "https://github.com/catgoose/nvim-colorizer.lua" })

require("colorizer").setup({
  options = {
    parsers = {
      css = true,
      tailwind = { enable = true },
    },
    display = {
      mode = "virtualtext",
      virtualtext = { char = "󰝤", position = "before" },
    },
  },
})
