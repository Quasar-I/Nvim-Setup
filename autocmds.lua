require "nvchad.autocmds"

local autocmd = vim.api.nvim_create_autocmd

-- =========================================================================
--  RESTORE CURSOR POSITION
-- =========================================================================
autocmd("BufReadPost", {
  pattern = "*",
  callback = function()
    local line = vim.fn.line "'\""
    if line > 1 and line <= vim.fn.line "$" then
      vim.cmd "normal! g'\""
    end
  end,
})

-- =========================================================================
--  AUTO-RESIZE SPLITS (Useful for Terminals)
-- =========================================================================
-- If you resize your terminal window, this ensures the splits adapt automatically
autocmd("VimResized", {
  pattern = "*",
  command = "tabdo wincmd =",
})