local M = {}

---@alias pack_hooks.Checkout { kind: "install"|"update", spec: vim.pack.Spec, path: string, active: boolean }

---@type table<string, fun(data: pack_hooks.Checkout)>
local checkout_hooks = {}
---@type table<string, pack_hooks.Checkout>
local pending_checkouts = {}

---@param data pack_hooks.Checkout
local function run_checkout_hook(data)
  local name = data.spec.name
  if not vim.pack.get({ name }, { info = false })[1].active then
    vim.cmd.packadd(name)
  end
  checkout_hooks[name](data)
end

vim.api.nvim_create_autocmd("PackChanged", {
  callback = function(ev)
    local data = ev.data
    if data.kind == "delete" then
      return
    end
    if checkout_hooks[data.spec.name] then
      run_checkout_hook(data)
    else
      pending_checkouts[data.spec.name] = data
    end
  end,
})

---@param name string Plugin name.
---@param fn fun(data: pack_hooks.Checkout)
function M.post_checkout(name, fn)
  checkout_hooks[name] = fn
  local pending = pending_checkouts[name]
  if pending then
    pending_checkouts[name] = nil
    run_checkout_hook(pending)
  end
end

return M
