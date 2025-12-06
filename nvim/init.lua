require("theprimeagen")

-- Map leader shortcuts for window navigation
vim.api.nvim_set_keymap('n', '<leader>h', '<C-w>h', { noremap = true, silent = true })
vim.api.nvim_set_keymap('n', '<leader>j', '<C-w>j', { noremap = true, silent = true })
vim.api.nvim_set_keymap('n', '<leader>k', '<C-w>k', { noremap = true, silent = true })
vim.api.nvim_set_keymap('n', '<leader>l', '<C-w>l', { noremap = true, silent = true })

-- Set copy + paste to be same as system.
vim.opt.clipboard:append { 'unnamedplus' }

vim.api.nvim_set_keymap('n', '<leader>b', ':e#<CR>', { noremap = true, silent = true })
vim.api.nvim_set_keymap("n","<leader>nf",":Neotree<CR>",{ noremap = true, silent = true })
vim.api.nvim_set_keymap("n",'"',":Neotree toggle<CR>",{ noremap = true, silent = true })
