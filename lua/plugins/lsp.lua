return {
  {
    "williamboman/mason.nvim",
    config=function()
      require("mason").setup()
    end,
  },

  {
    "williamboman/mason-lspconfig.nvim",
    dependencies={
      "williamboman/mason.nvim",
      "neovim/nvim-lspconfig",
    },
    config=function()
      require("mason-lspconfig").setup({
        ensure_installed={
          "pyright",
          "lua_ls",
          "bashls",
          "jsonls",
          "marksman",
        },
      })
    end,
  },

  {
    "neovim/nvim-lspconfig",
    config=function()
      vim.lsp.enable("pyright")
      vim.lsp.enable("lua_ls")
      vim.lsp.enable("bashls")
      vim.lsp.enable("jsonls")
      vim.lsp.enable("marksman")
      vim.lsp.enable("clangd")
    end,
  },

  {
    "hrsh7th/nvim-cmp",
    dependencies={
      "hrsh7th/cmp-nvim-lsp",
      "L3MON4D3/LuaSnip",
    },
    config=function()
      local cmp=require("cmp")

      cmp.setup({
        mapping=cmp.mapping.preset.insert({
          ["<C-Space>"]=cmp.mapping.complete(),
          ["<CR>"]=cmp.mapping.confirm({select=true}),
        }),
        sources={
          {name="nvim_lsp"},
        },
      })
    end,
  },
}
