local util = require("util")

---@type vim.lsp.Config
return {
  filetypes = {
    "javascript",
    "javascriptreact",
    "typescript",
    "typescriptreact",
  },
  root_dir = function(bufnr, on_dir)
    local tsrs_bin_path = util.from_node_modules("tsrs", vim.fs.dirname(vim.api.nvim_buf_get_name(bufnr)))
    if tsrs_bin_path then
      on_dir(vim.fs.dirname(vim.fs.dirname(vim.fs.dirname(tsrs_bin_path))))
    end
  end,
  cmd = function(dispatchers, config)
    return vim.lsp.rpc.start({ vim.fs.joinpath(config.root_dir, "node_modules/.bin/tsrs"), "--lsp", "--stdio" }, dispatchers)
  end,
}
