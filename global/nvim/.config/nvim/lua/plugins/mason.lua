return {

  {
    "mason-org/mason.nvim",
    dependencies = {
      --NOTE: UNCOMMENT FOR AUTOMATIC INSTALLTIONS
      -- LSP: mason-lspconfig
      -- FORMATTERS/LINTERS: mason-tool-installer

      --"mason-org/mason-lspconfig.nvim",
      --"WhoIsSethDaniel/mason-tool-installer.nvim",
    },
    config = function()
      require("mason").setup({
        ui = {
          icons = {
            package_installed = "✓",
            package_pending = "➜",
            package_uninstalled = "✗",
          },
        },
      })

      --[[*
      require("mason-lspconfig").setup({
        ensure_installed = {
          "jsonls",
          "tailwindcss",
          "ts_ls",
          "cssls",
          "lua_ls",
          "clangd",
          "pyright",
          "gopls",
          "postgres_lsp",
          "svelte",
          "laravel_ls",
          "roslyn_ls", --csharp
        },
      })
      --]]

      --[[*
      require("mason-tool-installer").setup({
        ensure_installed = {
          --everything
          "semgrep",

          --shell
          "shellcheck",
          "shfmt",

          --lua
          "stylua",

          --json
          "jq",

          --c/c++
          "clang-format",

          --python
          "black",

          -- go
          "goimports",
          "gofumpt",

          --make
          "checkmake",

          --psql
          "pgformatter",

          --c#
          "csharpier",

          --js
          -- "prettier",
          "oxlint",
          "oxfmt",
        },
      })
      --]]
    end,
  },
}
