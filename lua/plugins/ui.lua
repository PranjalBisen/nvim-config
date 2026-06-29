return {
  {
    "nvim-tree/nvim-web-devicons",
    lazy=true,
  },

  {
    "akinsho/bufferline.nvim",
    dependencies={"nvim-tree/nvim-web-devicons"},
    config=function()
      require("bufferline").setup({
        options={
          separator_style="slant",
          diagnostics="nvim_lsp",
        }
      })
    end,
  },

  {
    "nvim-lualine/lualine.nvim",
    dependencies={"nvim-tree/nvim-web-devicons"},
    config=function()
      require("lualine").setup({
        options={
          theme="gruvbox-material",
          component_separators={"|","|"},
          section_separators={"",""},
        }
      })
    end,
  },

  {
    "folke/which-key.nvim",
    event="VeryLazy",
    config=function()
      require("which-key").setup({})
    end,
  },

  {
    "goolord/alpha-nvim",
    dependencies={"nvim-tree/nvim-web-devicons"},
    config=function()
      local alpha=require("alpha")
      local dashboard=require("alpha.themes.dashboard")

      dashboard.section.header.val={
        "██╗  ██╗███████╗██╗  ██╗███████╗██╗  ██╗███████╗",
        "██║  ██║██╔════╝██║  ██║██╔════╝██║  ██║██╔════╝",
        "███████║█████╗  ███████║█████╗  ███████║█████╗",
        "██╔══██║██╔══╝  ██╔══██║██╔══╝  ██╔══██║██╔══╝",
        "██║  ██║███████╗██║  ██║███████╗██║  ██║███████╗",
        "╚═╝  ╚═╝╚══════╝╚═╝  ╚═╝╚══════╝╚═╝  ╚═╝╚══════╝",
        "",
        "Code. Build. Optimize. Repeat.",
      }

      dashboard.section.buttons.val={
        dashboard.button("e","  New file",":ene<CR>"),
        dashboard.button("f","󰱼  Find file",":Telescope find_files<CR>"),
        dashboard.button("r","󰄉  Recent",":Telescope oldfiles<CR>"),
        dashboard.button("q","  Quit",":qa<CR>"),
      }

      alpha.setup(dashboard.opts)
    end,
  },

  {
    "rcarriga/nvim-notify",
    config=function()
      vim.notify=require("notify")
    end,
  },

  {
    "folke/noice.nvim",
    event="VeryLazy",
    dependencies={
      "MunifTanjim/nui.nvim",
      "rcarriga/nvim-notify",
    },
    config=function()
      require("noice").setup({})
    end,
  },
}
