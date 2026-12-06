vim.api.nvim_create_user_command("PackUpdate", function()
  vim.pack.update()
end, { desc = "Review and apply plugin updates" })

vim.api.nvim_create_user_command("PackClean", function()
  local orphans = vim
    .iter(vim.pack.get())
    :filter(function(p)
      return not p.active
    end)
    :map(function(p)
      return p.spec.name
    end)
    :totable()

  if #orphans > 0 then
    vim.pack.del(orphans)
  end
end, { desc = "Delete plugins not added by the config" })
