-- Remove Search
vim.keymap.set('n', '<Esc>', '<cmd>nohlsearch<CR>')
--Escape with 'jk'
vim.keymap.set('i', 'jk', '<Esc>', { noremap = true, silent = true})
-- Buffers
vim.keymap.set('n', '<Tab>', ':bnext<CR>', opts)
vim.keymap.set('n', '<S-Tab>', ':bprevious<CR>', opts)
vim.keymap.set('n', '<leader>x', ':bdelete<CR>', opts) -- close buffer
vim.keymap.set('n', '<leader>b', '<cmd> enew <CR>', opts) -- new buffer
--Terminal
vim.keymap.set('n', '<leader>t', function()
vim.cmd('belowright split')
vim.cmd('resize 15')
vim.cmd('terminal')
vim.cmd('startinsert')
end, { silent = true })
-- Exit terminal mode with Esc
vim.keymap.set('t', '<Esc>', [[<C-\><C-n>]], { silent = true })
-- Fuzzy Finder
local builtin = require('telescope.builtin')
vim.keymap.set('n', '<leader>ff', builtin.find_files, { desc = 'Telescope find files' })
vim.keymap.set('n', '<leader>fg', builtin.live_grep, { desc = 'Telescope live grep' })
vim.keymap.set('n', '<leader>fb', builtin.buffers, { desc = 'Telescope buffers' })
vim.keymap.set('n', '<leader>fh', builtin.help_tags, { desc = 'Telescope help tags' })
-- NeoTree
vim.keymap.set('n', '<C-n>', ':Neotree filesystem toggle left<CR>', { silent = true })
vim.keymap.set('n', '<C-h>', ':Neotree filesystem focus left<CR>', { silent = true })
-- Aerial
require("aerial").setup({
  on_attach = function(bufnr)
    -- Jump forwards/backwards with '{' and '}'
    vim.keymap.set("n", "{", "<cmd>AerialPrev<CR>", { buffer = bufnr })
    vim.keymap.set("n", "}", "<cmd>AerialNext<CR>", { buffer = bufnr })
    vim.keymap.set("n", "<leader>n", "<cmd>AerialToggle!<CR>")
    vim.keymap.set("n", "<leader>j", "<cmd>AerialNavOpen<CR>")
  end,
})
-- DAP
vim.keymap.set('n', '<F5>', function() require('dap').continue() end)
vim.keymap.set('n', '<F10>', function() require('dap').step_over() end)
vim.keymap.set('n', '<F11>', function() require('dap').step_into() end)
vim.keymap.set('n', '<F12>', function() require('dap').step_out() end)
vim.keymap.set('n', '<Leader>b', function() require('dap').toggle_breakpoint() end)
