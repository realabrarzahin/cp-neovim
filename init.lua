vim.g.mapleader = " "

vim.opt.clipboard = "unnamedplus"
vim.opt.number = true

vim.o.scrolloff = 10

require("config.lazy")

-- My Personal
vim.o.termguicolors = true

vim.keymap.set('i', 'jj', '<Esc>', {})
vim.keymap.set('i', '<C-H>', '<C-w>', { noremap = true })

-- Example in Lua init.lua (for modern Neovim)
vim.cmd [[ highlight Normal guibg=NONE ctermbg=NONE ]]
vim.cmd [[ highlight NormalNC guibg=NONE ctermbg=NONE ]]
vim.cmd [[ highlight EndOfBuffer guibg=NONE ctermbg=NONE ]]

vim.api.nvim_set_hl(0, 'NeoTreeNormal', { bg = 'NONE' })
vim.api.nvim_set_hl(0, 'NeoTreeNormalNC', { bg = 'NONE' })
vim.api.nvim_set_hl(0, 'NeoTreeEndOfBuffer', { bg = 'NONE' })

vim.opt.fillchars = { vert = '│' }

-- Custom highlight for status line
vim.api.nvim_set_hl(0, 'StatusLine', { fg = '#56A0FE', bg = '#0C0F1E', blend = 30 })
vim.api.nvim_set_hl(0, 'StatusLineNC', { fg = '#56A0FE', bg = '#1E2238', blend = 30 })

-- A custom statusline, hand-forged
vim.opt.statusline = ' %f %h%m%r %= %y [%{&fileformat}] %l:%c [%p%%] '

vim.api.nvim_set_hl(0, 'CursorLineNr', { fg = '#56a0fe', bg = 'none', bold = true })
vim.api.nvim_set_hl(0, 'cursorline', { bg = '#060709', blend = 40 })

vim.keymap.set('n', '<leader>pv', vim.cmd.Ex)
vim.keymap.set('n', '<C-h>', '<C-w>h', { desc = 'Move to Left Split' })
vim.keymap.set('n', '<C-j>', '<C-w>j', { desc = 'Move to Down Split' })
vim.keymap.set('n', '<C-k>', '<C-w>k', { desc = 'Move to Up Split' })
vim.keymap.set('n', '<C-l>', '<C-w>l', { desc = 'Move to Right Split' })
vim.keymap.set('n', '<C-c>', '<C-w>c', { desc = 'Close Current Split' })
vim.keymap.set('n', '<leader><space>', ':nohlsearch<CR>', { silent = true })

vim.opt.tabstop = 2 -- A tab character is shown as 4 spaces wide
vim.opt.shiftwidth = 2 -- Indents use 4 spaces
vim.opt.expandtab = true -- Pressing Tab inserts spaces instead of a tab character

vim.opt.splitright = true
vim.opt.splitbelow = true

vim.keymap.set('n', '<leader>ct', function()
  local template = vim.fn.expand '~/.config/nvim/templates/cp_template.cpp'
  vim.cmd('0r ' .. template)
end, { desc = 'Insert CP Template' })

vim.keymap.set('n', '<leader>ex', function()
  vim.cmd("wq")
  vim.cmd("wq")
  vim.cmd("wq")
end)


vim.keymap.set('n', '<leader>si', function()
  local total_cols = vim.opt.columns:get()
  local split_width = math.floor(total_cols / 4)
  vim.cmd(split_width .. 'vsplit in') 
end, { desc = 'Open Vertical Split (1/4 Width)' })

vim.api.nvim_set_keymap(
  "n",
  "<leader>so",
  ":split out<CR>",
  { noremap = true, silent = true }
)

vim.keymap.set('n', '<leader>s', function()
  local total_cols = vim.opt.columns:get()
  local split_width = math.floor(total_cols / 4)
  vim.cmd(split_width .. 'vsplit in') 
  vim.cmd("split out")
  vim.cmd("wincmd h")
end)

local term_buf_nr = nil
vim.keymap.set('n', '<leader>tt', function()
  if term_buf_nr and vim.api.nvim_buf_is_loaded(term_buf_nr) then
    local winid = vim.fn.bufwinid(term_buf_nr)
    if winid ~= -1 then
      vim.api.nvim_win_close(winid, true)
    else
      vim.cmd('split') 
      vim.api.nvim_set_current_buf(term_buf_nr)
    end
  else
    vim.cmd('split') 
    vim.cmd('resize 10')
    vim.cmd('term')
    term_buf_nr = vim.api.nvim_get_current_buf()
    vim.cmd('startinsert')
  end
end, { desc = 'Toggle Horizontal Terminal Split' })

vim.api.nvim_set_keymap(
  "n",
  "<leader>c",

  ":w<CR>:!g++ % && ./a.out < in | > out <CR>"
  ,
  { noremap = true, silent = true }
)



vim.keymap.set("n", "<leader>pi", function()

  local main_win = vim.api.nvim_get_current_win()

  vim.cmd("wincmd l")
  vim.cmd("wincmd k")
  vim.cmd("normal! ggVG\"+p") 
  vim.cmd("w")                

  vim.api.nvim_set_current_win(main_win)
end, { desc = "Paste clipboard into in file" })
  
vim.keymap.set("n", "<leader>ci", function()
  vim.cmd("wincmd l")
  vim.cmd("wincmd k")
  vim.cmd("normal! Go")
  vim.api.nvim_feedkeys("i", "n", false)
end)


-- Capabilities (completion, etc.)
local capabilities = require("cmp_nvim_lsp").default_capabilities()

-- Keymaps when an LSP attaches
local on_attach = function(_, bufnr)
  local opts = { noremap = true, silent = true, buffer = bufnr }
  vim.keymap.set("n", "gd", vim.lsp.buf.definition, opts)
  vim.keymap.set("n", "K", vim.lsp.buf.hover, opts)
  vim.keymap.set("n", "gi", vim.lsp.buf.implementation, opts)
  vim.keymap.set("n", "<leader>rn", vim.lsp.buf.rename, opts)
  vim.keymap.set("n", "<leader>ca", vim.lsp.buf.code_action, opts)
  vim.keymap.set("n", "gr", vim.lsp.buf.references, opts)
end

-- New framework
vim.lsp.config.clangd = {
  cmd = { "clangd", "--background-index", "--clang-tidy" },
  on_attach = on_attach,
  capabilities = capabilities,
}

-- Start clangd automatically for C / C++ files
vim.lsp.enable("clangd")


local signs = { Error = "E", Warn = "W", Hint = "H", Info = "I" }
for type, icon in pairs(signs) do
  local hl = "DiagnosticSign" .. type
  vim.fn.sign_define(hl, { text = icon, texthl = hl, numhl = "" })
end


vim.opt.signcolumn = "yes"

-- Make sign column transparent
vim.cmd [[highlight SignColumn guibg=NONE ctermbg=NONE]]
  

