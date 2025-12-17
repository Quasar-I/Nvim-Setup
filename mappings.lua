-- lua/mappings.lua

-- 1. Load standard NvChad defaults (files, windows, tabs, etc.)
require "nvchad.mappings"

local map = vim.keymap.set

-- =========================================================================
--  GENERAL & EDITING (Quality of Life)
-- =========================================================================

-- Exit Insert Mode fast
map("i", "jk", "<ESC>", { desc = "Exit insert mode" })

-- Save file with Ctrl + S (works in Normal, Insert, and Visual modes)
map({ "n", "i", "v" }, "<C-s>", "<cmd> w <cr>", { desc = "Save file" })

-- Clear search highlights with Esc (removes the yellow blocks)
map("n", "<Esc>", "<cmd> noh <cr>", { desc = "Clear highlights" })

-- Map semicolon to colon (saves holding Shift for commands)
map("n", ";", ":", { desc = "Enter command mode", nowait = true })


-- =========================================================================
--  RUST DEVELOPMENT
-- =========================================================================

-- Cargo Run (Opens a split terminal at the bottom)
map("n", "<leader>rr", function() 
  require("nvchad.term").runner {
    cmd = "cargo run", 
    id = "cargo_run", 
    title = "Cargo Run",
    pos = "sp", 
    size = 0.3
  } 
end, { desc = "Cargo Run" })

-- Cargo Test
map("n", "<leader>rt", function() 
  require("nvchad.term").runner {
    cmd = "cargo test", 
    id = "cargo_test", 
    title = "Cargo Test", 
    pos = "sp", 
    size = 0.3
  } 
end, { desc = "Cargo Test" })

-- Rust specific LSP commands (Requires rustaceanvim or similar setup)
map("n", "<leader>rc", function()
  vim.cmd.RustLsp('codeAction') -- Fix errors/Apply suggestions
end, { desc = "Rust Code Action" })

map("n", "<leader>rd", function()
  vim.cmd.RustLsp('debuggables') -- Start debugging
end, { desc = "Rust Debug" })

map("n", "<leader>rh", function()
  vim.cmd.RustLsp('hover', 'actions') -- Advanced hover docs
end, { desc = "Rust Hover" })


-- =========================================================================
--  GITHUB COPILOT
-- =========================================================================

-- Accept Suggestion: Ctrl + l
map('i', '<C-l>', function()
  vim.fn.feedkeys(vim.fn['copilot#Accept'](), '')
end, { desc = "Copilot Accept", replace_keycodes = true, nowait = true, silent = true, expr = true, noremap = true })

-- Next Suggestion: Alt + ]
map("i", "<A-]>", "<Plug>(copilot-next)", { desc = "Copilot Next" })

-- Previous Suggestion: Alt + [
map("i", "<A-[>", "<Plug>(copilot-previous)", { desc = "Copilot Prev" })

-- Dismiss Suggestion: Ctrl + ]
map("i", "<C-]>", "<Plug>(copilot-dismiss)", { desc = "Copilot Dismiss" })