vim.loader.enable()

-- Runtime paths
vim.opt.rtp = {
  vim.fn.stdpath("config"),
  vim.fn.stdpath("data") .. "/site",
  vim.env.VIMRUNTIME,
  vim.fn.fnamemodify(vim.v.progpath, ":p:h:h") .. "/lib/nvim",
  vim.fn.stdpath("config") .. "/after",
}
vim.opt.packpath = {
  vim.fn.stdpath("data") .. "/site",
  vim.env.VIMRUNTIME,
}

require("pack_hooks")
