-- ~/.config/nvim/lua/plugins/colorscheme.lua

return {
  {
    "folke/tokyonight.nvim",
    lazy = false,
    priority = 1000,
    opts = {
      style = "night", -- or 'moon', 'night', 'day'
    },
    config = function(_, opts)
      require("tokyonight").setup(opts)
      -- Set the colorscheme right after setup
      vim.cmd.colorscheme("tokyonight")
    end,
  },
}
