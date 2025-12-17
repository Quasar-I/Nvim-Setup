-- lua/chadrc.lua
---@type ChadrcConfig
local M = {}

M.base46 = {
  theme = "carbonfox", -- A very clean, modern dark theme
  transparency = true,  -- This makes the background transparent (Hacker aesthetic)
  
  -- If you want your comments to be italic (looks nice in code)
  hl_override = {
     Comment = { italic = true },
     ["@comment"] = { italic = true },
  },
}

-- M.nvdash = { load_on_startup = true }
-- M.ui = {
--       tabufline = {
--          lazyload = false
--      }
--}

return M