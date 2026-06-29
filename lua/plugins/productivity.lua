return {
  {
    "akinsho/toggleterm.nvim",
    version="*",
    config=function()
      require("toggleterm").setup({
        size=15,
        open_mapping=[[<c-\>]],
        direction="horizontal",
        shade_terminals=true,
      })
    end,
  },

  {
    "lewis6991/gitsigns.nvim",
    config=function()
      require("gitsigns").setup()
    end,
  },

  {
    "tpope/vim-fugitive",
  }
}
