return{


{
  "hrsh7th/nvim-cmp",
  dependencies = {
    "hrsh7th/cmp-nvim-lsp",
    "hrsh7th/cmp-buffer",
    "hrsh7th/cmp-path",
    "L3MON4D3/LuaSnip",
  },
  config = function()
local cmp = require("cmp")

cmp.setup({
  mapping = cmp.mapping.preset.insert({
    ["<CR>"] = cmp.mapping.confirm({ select = true }), -- Accept selected item
    ["<C-Space>"] = cmp.mapping.complete(),           -- Trigger menu
    ["<C-e>"] = cmp.mapping.abort(),                  -- Close menu

    -- Use N and P instead of <C-n>/<C-p>
    ["N"] = cmp.mapping.select_next_item({ behavior = cmp.SelectBehavior.Insert }),
    ["P"] = cmp.mapping.select_prev_item({ behavior = cmp.SelectBehavior.Insert }),
  }),
  sources = cmp.config.sources({
    { name = "nvim_lsp" },
    { name = "buffer" },
    { name = "path" },
  }),
})
  end,
}
}
