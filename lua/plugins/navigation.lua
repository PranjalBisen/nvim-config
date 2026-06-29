return {
  {
    "nvim-telescope/telescope.nvim",
    dependencies={"nvim-lua/plenary.nvim"},
  },

  {
    "nvim-neo-tree/neo-tree.nvim",
    branch="v3.x",
    dependencies={
      "nvim-lua/plenary.nvim",
      "nvim-tree/nvim-web-devicons",
      "MunifTanjim/nui.nvim",
    },
    config=function()
      require("neo-tree").setup({})
    end,
  },

  {
    "ThePrimeagen/harpoon",
    dependencies={"nvim-lua/plenary.nvim"},
  },

  {
    "folke/flash.nvim",
    event="VeryLazy",
    config=function()
      require("flash").setup({})
    end,
  }
}
