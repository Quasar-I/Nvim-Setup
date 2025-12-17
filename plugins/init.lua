local plugins = {

  -- 1. LSP Configuration (The "Brains")
  {
    "neovim/nvim-lspconfig",
    config = function()
      require "nvchad.configs.lspconfig"
      require "configs.lspconfig" 
    end,
  },

  -- 2. Mason (The Installer)
  -- We add "rust_analyzer" here so Mason downloads it,
  -- but we let "rustaceanvim" (plugin below) actually run it.
  {
    "williamboman/mason.nvim",
    opts = {
      ensure_installed = {
        "clangd",
        "pyright",
        "ts_ls",
        "html",
        "cssls",
        "lua_ls",
        "rust_analyzer", -- Must be here to be installed
        "gopls",
      },
    },
  },

  -- 3. Rustaceanvim (The "Cool" Rust setup)
  -- This provides the Run/Test/Debug commands we mapped earlier.
  {
    "mrcjkb/rustaceanvim",
    version = "^5", 
    lazy = false, -- Load immediately so it's ready when you open a file
  },

  -- 4. GitHub Copilot
  {
    "github/copilot.vim",
    lazy = false,
    config = function()
      -- Disable the default Tab mapping so it doesn't break NvChad's autocomplete.
      -- This allows our custom Ctrl+l mapping to work perfectly.
      vim.g.copilot_no_tab_map = true
      vim.g.copilot_assume_mapped = true
    end,
  },

  -- 5. Formatting (Optional but recommended)
  {
    "stevearc/conform.nvim",
    event = "BufWritePre", -- Format on save
    opts = require "configs.conform",
  },
}

return plugins