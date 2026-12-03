local M = {}

function M.setup()
  -- Keep direction window-local: code and Hebrew can be viewed side by side.
  vim.api.nvim_create_user_command("RTL", function()
    vim.wo.rightleft = true
  end, { desc = "Display the current window right to left" })

  vim.api.nvim_create_user_command("LTR", function()
    vim.wo.rightleft = false
  end, { desc = "Display the current window left to right" })

  vim.api.nvim_create_user_command("RTLToggle", function()
    vim.wo.rightleft = not vim.wo.rightleft
  end, { desc = "Toggle right-to-left display in the current window" })

  vim.api.nvim_create_user_command("RTLSplit", function()
    vim.cmd("botright vsplit")
    vim.wo.rightleft = true
  end, { desc = "Open the current buffer in a right-to-left split" })

  vim.keymap.set("n", "<leader>ur", "<cmd>RTLToggle<CR>", {
    desc = "Toggle right-to-left display",
  })
  vim.keymap.set("n", "<leader>uR", "<cmd>RTLSplit<CR>", {
    desc = "Open right-to-left split",
  })
end

return M
