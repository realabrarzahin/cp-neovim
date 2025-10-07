return{
    
{
  "mhartington/formatter.nvim", -- A popular modern formatter plugin
  config = function()
    require("formatter").setup({
      filetype = {
        -- Define clang-format for C++ files
        cpp = {
          function()
            return {
              exe = "clang-format",
              args = { "--assume-filename", vim.api.nvim_buf_get_name(0), "-" },
              stdin = true,
            }
          end,
        },
      },
    })

    -- Map a key to manually format the buffer
    vim.api.nvim_set_keymap('n', '<leader>f', ':Format<CR>', { noremap = true, silent = true, desc = 'Format C++ file' })
  end,
}
}
