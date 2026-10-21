local util = require("util")

local default_config = dofile(vim.api.nvim_get_runtime_file("lsp/ts_ls.lua", false)[1])

---@type vim.lsp.Config
return {
  -- Projects that install tsrs use it as their language server instead.
  root_dir = function(bufnr, on_dir)
    if util.from_node_modules("tsrs", vim.fs.dirname(vim.api.nvim_buf_get_name(bufnr))) then
      return
    end
    default_config.root_dir(bufnr, on_dir)
  end,
}
