-- Additional Mason tools for formatting
return {
  {
    "mason.nvim",
    opts = function(_, opts)
      vim.list_extend(opts.ensure_installed, {
        -- Formatters for various languages
        "prettier",     -- JavaScript, TypeScript, HTML, CSS, JSON, YAML, Markdown
        "stylua",       -- Lua formatter
        "shfmt",        -- Shell script formatter
        "black",        -- Python formatter
        "isort",        -- Python import sorter
        "rustfmt",      -- Rust formatter (usually comes with Rust toolchain)
        "gofumpt",      -- Go formatter (enhanced gofmt)
        "goimports",    -- Go import organizer
        
        -- Linters (optional, for additional code quality)
        "eslint_d",     -- JavaScript/TypeScript linter
        "flake8",       -- Python linter
        "shellcheck",   -- Shell script linter
        
        -- Specialized tools
        "codespell",    -- Spell checker for code
        "xmlformatter", -- XML formatter
      })
    end,
  },
}
