vim.pack.add({
  "https://github.com/b0o/schemastore.nvim",
  "https://github.com/folke/neoconf.nvim",
  "https://github.com/folke/lazydev.nvim",
  "https://github.com/neovim/nvim-lspconfig",
})

require("neoconf").setup()
require("lazydev").setup({
  library = {
    { path = "${3rd}/luv/library", words = { "vim%.uv" } },
  },
})

local function on_attach(bufnr)
  ---@param desc string
  ---@param extra? vim.keymap.set.Opts
  local function opts(desc, extra)
    return vim.tbl_extend("force", { buffer = bufnr, desc = desc, noremap = true, silent = true }, extra or {})
  end

  local function hover()
    vim.lsp.buf.hover({ border = "single" })
    vim.lsp.buf.document_highlight()
    vim.api.nvim_create_autocmd("CursorMoved", {
      buffer = bufnr,
      once = true,
      callback = function()
        vim.lsp.buf.clear_references()
      end,
    })
  end

  vim.keymap.set("n", "<leader>e", vim.diagnostic.open_float, opts("Show diagnostics"))
  vim.keymap.set("n", "K", hover, opts("Hover symbol"))
  vim.keymap.set("n", "<leader>q", vim.diagnostic.setloclist, opts("Add diagnostics to location list"))
  vim.keymap.set("n", "gd", vim.lsp.buf.definition, opts("Go to definition"))
  vim.keymap.set("n", "gD", vim.lsp.buf.declaration, opts("Go to declaration"))
  vim.keymap.set("n", "gt", vim.lsp.buf.type_definition, opts("Go to type definition"))
  vim.keymap.set("n", "gr", vim.lsp.buf.references, opts("Find references", { nowait = true }))
  vim.keymap.set("n", "gi", vim.lsp.buf.implementation, opts("Find implementations"))
  vim.keymap.set("n", "<leader>rn", vim.lsp.buf.rename, opts("Rename symbol"))
  vim.keymap.set("n", "<F2>", vim.lsp.buf.rename, opts("Rename symbol"))
  vim.keymap.set("n", "<C-.>", vim.lsp.buf.code_action, opts("Code action"))
end

vim.api.nvim_create_autocmd("LspAttach", {
  group = vim.api.nvim_create_augroup("lsp-attach", { clear = true }),
  callback = function(args)
    on_attach(args.buf)
  end,
})

vim.lsp.enable({
  "biome",
  "clojure_lsp",
  "denols",
  "elixirls",
  "emmet_ls",
  "eslint",
  "fennel_ls",
  "gleam",
  "gopls",
  "jsonls",
  "lua_ls",
  "marksman",
  "nixd",
  "nushell",
  "oxlint",
  "qmlls",
  "rust_analyzer",
  "svelte",
  "tailwindcss",
  "taplo",
  "tinymist",
  "ts_ls",
  "tsrs",
  "yamlls",
})

vim.diagnostic.config({
  virtual_text = true,
  update_in_insert = true,
  underline = true,
  severity_sort = true,
  float = {
    border = "single",
  },
  signs = {
    text = {
      [vim.diagnostic.severity.ERROR] = "",
      [vim.diagnostic.severity.WARN] = "",
      [vim.diagnostic.severity.HINT] = "",
      [vim.diagnostic.severity.INFO] = "",
    },
  },
})
