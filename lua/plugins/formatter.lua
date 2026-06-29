return {
  {
    "stevearc/conform.nvim",
    config=function()
      require("conform").setup({
        formatters_by_ft={
          python={"black"},
          cpp={"clang_format"},
          c={"clang_format"},
          lua={"stylua"},
          sh={"shfmt"},
          json={"jq"},
          markdown={},
        },

        format_on_save={
          timeout_ms=500,
          lsp_fallback=true,
        },
      })
    end,
  }
}
