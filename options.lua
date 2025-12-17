require "nvchad.options"

local o = vim.o

-- =========================================================================
--  VISUALS
-- =========================================================================
o.cursorlineopt = 'both' -- Highlight the current line number and text
o.relativenumber = true  -- Show relative numbers (0, 1, 2...) for fast jumps
o.number = true          -- Show the actual number on the current line

-- =========================================================================
--  BEHAVIOR
-- =========================================================================
o.clipboard = "unnamedplus" -- Sync with system clipboard (Ctrl+C / Ctrl+V works outside)
o.scrolloff = 8             -- Keep 8 lines of context above/below cursor when scrolling
o.updatetime = 250          -- Faster diagnostic updates (shows errors quicker)

-- =========================================================================
--  INDENTATION (Rust Standard)
-- =========================================================================
o.expandtab = true      -- Use spaces instead of tabs
o.shiftwidth = 4        -- Size of an indent
o.tabstop = 4           -- Number of spaces tabs count for