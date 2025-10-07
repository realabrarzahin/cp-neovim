return{
{
  'windwp/nvim-autopairs',
  -- 1. Load the plugin ONLY when entering Insert mode
  event = "InsertEnter",
  
  -- 2. Configure the plugin
  config = function()
    require('nvim-autopairs').setup({})
    
    -- OPTIONAL: Integration with nvim-cmp
    -- If you use the nvim-cmp completion plugin, add this for better pairing/completion harmony:
    -- local cmp = require('cmp')
    -- cmp.event:on(
    --   'confirm_done',
    --   require('nvim-autopairs.completion.cmp').on_confirm_done()
    -- )
  end,
}
}
