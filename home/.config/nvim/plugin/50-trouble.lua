vim.pack.add({
  "https://github.com/nvim-tree/nvim-web-devicons",
  "https://github.com/folke/trouble.nvim",
})

require("which-key").add({
  { "<leader>x", group = "Trouble" },
})

local trouble = require("trouble")

trouble.setup()

-- stylua: ignore start
vim.keymap.set("n", "<leader>xx", function() trouble.toggle() end, { desc = "Trouble: Toggle" })
vim.keymap.set("n", "<leader>xw", function() trouble.toggle("workspace_diagnostics") end, { desc = "Trouble: Workspace Diagnostics" })
vim.keymap.set("n", "<leader>xd", function() trouble.toggle("document_diagnostics") end, { desc = "Trouble: Document Diagnostics" })
vim.keymap.set("n", "<leader>xq", function() trouble.toggle("quickfix") end, { desc = "Trouble: Quickfix" })
vim.keymap.set("n", "<leader>xl", function() trouble.toggle("loclist") end, { desc = "Trouble: Loclist" })
-- stylua: ignore end
