return {
  "williamboman/mason.nvim",
  dependencies = {
    "williamboman/mason-lspconfig.nvim",
    "WhoIsSethDaniel/mason-tool-installer.nvim",
  },
  config = function()
    -- import mason
    local mason = require("mason")

    -- import mason-lspconfig
    local mason_lspconfig = require("mason-lspconfig")

    local mason_tool_installer = require("mason-tool-installer")

    -- enable mason and configure icons
    mason.setup({})

    mason_lspconfig.setup({
      -- list of servers for mason to install
      ensure_installed = {
        "fsautocomplete",
        -- "omnisharp",
        "roslyn_ls",
        -- "c-sharp-language-server",
        -- "csharp_ls",
        "ts_ls",
        "html",
        "cssls",
        "tailwindcss",
        "svelte",
        "lua_ls",
        "graphql",
        "emmet_ls",
        "prismals",
        "pyright",
      },
    })

    mason_tool_installer.setup({
      ensure_installed = {
        "prettier", -- prettier formatter
        "prettierd", -- prettier formatter
        "stylua", -- lua formatter
        "black", -- python formatter
        "autopep8", -- python formatter"
        "pylint",
        "eslint_d",
        "fantomas",
        "csharpier",
        "spring-javaformat",
      },
    })
  end,
}
