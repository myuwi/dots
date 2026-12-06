vim.pack.add({ "https://github.com/stevearc/conform.nvim" })

local function javascript_formatters(bufnr)
  local conform = require("conform")
  local git_root = vim.fs.root(bufnr, ".git") or ""
  local closest, closest_root = "oxfmt", ""

  for _, name in ipairs({ "oxfmt", "prettierd", "biome-check", "deno_fmt" }) do
    local root = conform.get_formatter_info(name, bufnr).cwd or ""
    if #root >= #git_root and #root > #closest_root then
      closest, closest_root = name, root
    end
  end

  return { closest }
end

---@type table<string, function|table>
local formatters_by_ft = {
  go = { "goimports", "gofmt" },
  lua = { "stylua" },
  fennel = { "fnlfmt" },
  nix = { "nixfmt" },
  nu = { "nufmt" },
  qml = { "qmlformat", "qmljsfmt" },
  sh = { "shfmt" },
  toml = { "oxfmt" },
  typst = { "typstyle" },

  graphql = { "prettierd" },
  handlebars = { "prettierd" },
}

local js_like = {
  "html",
  "css",
  "sass",
  "scss",
  "less",
  "javascript",
  "javascriptreact",
  "typescript",
  "typescriptreact",

  "astro",
  "vue",
  "svelte",

  "json",
  "json5",
  "jsonc",
  "yaml",
  "markdown",
  "markdown.mdx",
}

for _, ft in ipairs(js_like) do
  formatters_by_ft[ft] = javascript_formatters
end

require("conform").setup({
  default_format_opts = {
    lsp_format = "fallback",
  },
  formatters_by_ft = formatters_by_ft,
  formatters = {
    ["biome-check"] = { append_args = { "--indent-style=space" } },
    deno_fmt = { cwd = require("conform.util").root_file({ "deno.json", "deno.jsonc" }) },
    nufmt = { args = { "--stdin" }, stdin = true },
    shfmt = { prepend_args = { "-i", "2" } },
    qmljsfmt = { command = "qmljsfmt" },
  },
})

-- stylua: ignore
vim.keymap.set("n", "<A-F>", function() require("conform").format({ async = true }) end, { desc = "Format buffer" })
