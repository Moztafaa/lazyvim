return {
  "stevearc/conform.nvim",
  event = { "BufWritePre", "BufNewFile" },
  cmd = { "ConformInfo" },
  keys = {
    {
      "<leader>mp",
      function()
        require("conform").format({ async = true, lsp_fallback = true })
      end,
      mode = "",
      desc = "Format buffer",
    },
    {
      "<leader>mP",
      function()
        require("conform").format({ formatters = { "injected" } })
      end,
      mode = { "n", "v" },
      desc = "Format injected langs",
    },
    {
      "<leader>cFI",
      function()
        vim.g.format_on_idle_enabled = not vim.g.format_on_idle_enabled
        if vim.g.format_on_idle_enabled then
          vim.notify("Format on idle: Enabled", vim.log.levels.INFO)
        else
          vim.notify("Format on idle: Disabled", vim.log.levels.INFO)
        end
      end,
      desc = "Toggle format on idle",
    },
  },
  -- This will provide type hinting with LuaLS
  ---@module "conform"
  ---@type conform.setupOpts
  opts = {
    -- Define your formatters
    formatters_by_ft = {
      lua = { "stylua" },
      python = { "isort", "black" },
      javascript = { { "prettierd", "prettier" } },
      typescript = { { "prettierd", "prettier" } },
      javascriptreact = { { "prettierd", "prettier" } },
      typescriptreact = { { "prettierd", "prettier" } },
      json = { { "prettierd", "prettier" } },
      jsonc = { { "prettierd", "prettier" } },
      yaml = { { "prettierd", "prettier" } },
      markdown = { { "prettierd", "prettier" } },
      html = { { "prettierd", "prettier" } },
      css = { { "prettierd", "prettier" } },
      scss = { { "prettierd", "prettier" } },
      sh = { "shfmt" },
      bash = { "shfmt" },
      zsh = { "shfmt" },
      toml = { "taplo" },
      -- Note: For languages not listed here, LSP formatting will be used as fallback
    },
    -- Set default options
    default_format_opts = {
      lsp_fallback = true,
    },
    -- LazyVim handles format_on_save automatically, so we don't set it here
    -- Customize formatters
    formatters = {
      shfmt = {
        prepend_args = { "-i", "2" },
      },
    },
  },
  init = function()
    -- Enable format on idle by default
    vim.g.format_on_idle_enabled = true
    
    -- If you want the formatexpr, here is the place to set it
    vim.o.formatexpr = "v:lua.require'conform'.formatexpr()"

    -- Create autocommand for format on idle
    vim.api.nvim_create_autocmd({ "CursorHold", "CursorHoldI" }, {
      group = vim.api.nvim_create_augroup("conform_format_on_idle", { clear = true }),
      callback = function()
        -- Only format if toggle is enabled, buffer is modified, and not in certain filetypes
        if vim.g.format_on_idle_enabled and vim.bo.modified and vim.bo.buftype == "" then
          require("conform").format({
            async = true,
            lsp_fallback = true,
            timeout_ms = 500,
          })
        end
      end,
    })

    -- Adjust the idle time (default is 4000ms)
    vim.opt.updatetime = 2000 -- 2 seconds
  end,
}
