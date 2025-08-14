-- Conform.nvim configuration with auto-format on save (LazyVim compatible)
return {
  {
    "stevearc/conform.nvim",
    dependencies = { "mason.nvim" },
    lazy = true,
    event = { "BufReadPre", "BufNewFile" },
    cmd = { "ConformInfo" },
    keys = {
      {
        "<leader>cF",
        function()
          require("conform").format({ formatters = { "injected" }, timeout_ms = 3000 })
        end,
        mode = { "n", "v" },
        desc = "Format Injected Langs",
      },
    },
    init = function()
      -- Install package manager and formatters automatically
      vim.o.formatexpr = "v:lua.require'conform'.formatexpr()"
    end,
    opts = function()
      local opts = {
        -- Define your formatters
        formatters_by_ft = {
          -- C# formatting
          cs = { "csharpier" },
          
          -- Web development
          javascript = { "prettier" },
          typescript = { "prettier" },
          javascriptreact = { "prettier" },
          typescriptreact = { "prettier" },
          html = { "prettier" },
          css = { "prettier" },
          scss = { "prettier" },
          json = { "prettier" },
          jsonc = { "prettier" },
          yaml = { "prettier" },
          yml = { "prettier" },
          markdown = { "prettier" },
          
          -- System languages
          lua = { "stylua" },
          python = { "isort", "black" },
          rust = { "rustfmt" },
          go = { "gofumpt", "goimports" },
          
          -- Shell scripts
          sh = { "shfmt" },
          bash = { "shfmt" },
          
          -- XML and similar
          xml = { "xmlformat" },
          
          -- Use the "*" filetype to run formatters on all filetypes
          ["*"] = { "codespell" },
          -- Use the "_" filetype to run formatters on filetypes that don't
          -- have other formatters configured
          ["_"] = { "trim_whitespace" },
        },
        
        -- Custom formatter configurations
        formatters = {
          csharpier = {
            command = "dotnet-csharpier",
            args = { "--write-stdout" },
            stdin = true,
            cwd = function(ctx)
              return vim.fs.dirname(vim.fs.find({ ".csproj", ".sln" }, { path = ctx.filename, upward = true })[1])
            end,
          },
          shfmt = {
            prepend_args = { "-i", "2", "-ci" },
          },
        },
        
        -- Set default options
        default_format_opts = {
          lsp_format = "fallback",
          timeout_ms = 3000,
          quiet = false,
        },
        
        -- Note: LazyVim handles format_on_save automatically
        -- We just need to define formatters_by_ft and LazyVim will use them
      }
      
      return opts
    end,
  },
}
