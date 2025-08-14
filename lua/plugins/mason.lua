return {
  "williamboman/mason.nvim",
  opts = {
    ensure_installed = {
      -- Lua
      "stylua",
      
      -- Python
      "black",
      "isort",
      "flake8",
      
      -- JavaScript/TypeScript
      "prettier",
      "prettierd",
      "eslint_d",
      
      -- Shell
      "shellcheck",
      "shfmt",
      
      -- Additional tools
      "taplo", -- TOML formatter
    },
  },
}
