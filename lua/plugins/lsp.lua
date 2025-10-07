return{
{
  "neovim/nvim-lspconfig",
  dependencies = {
    "williamboman/mason.nvim", -- optional, for managing LSP servers
    "williamboman/mason-lspconfig.nvim", -- bridges mason & lspconfig
  },
  config = function()
    require("mason").setup()
    require("mason-lspconfig").setup {
      ensure_installed = { "clangd" }, -- auto installs clangd
    }
  end,
}
}



