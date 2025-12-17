local options = {
  formatters_by_ft = {
    -- Rust: Uses the official 'rustfmt' (Standard community style)
    rust = { "rustfmt" },

    -- Lua: Uses stylua (Fast and opinionated)
    lua = { "stylua" },

    -- Web Dev (HTML/CSS/JS): Uses Prettier (Industry standard)
    html = { "prettier" },
    css = { "prettier" },
    javascript = { "prettier" },
    typescript = { "prettier" },

    -- C/C++: Uses clang-format
    c = { "clang-format" },
    cpp = { "clang-format" },

    -- Python: Uses Black (The "uncompromising" formatter)
    python = { "black" },
  },

  -- This enables "Format on Save"
  format_on_save = {
    -- These options ensure it doesn't freeze your editor if formatting is slow
    timeout_ms = 500,
    lsp_fallback = true,
  },
}

return options