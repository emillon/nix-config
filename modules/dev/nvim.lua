vim.g.mapleader = ','
vim.g.maplocalleader = ','

vim.g.syntastic_always_populate_loc_list = 1
vim.g.syntastic_check_on_open = 1
vim.g.syntastic_rst_checkers = { 'sphinx' }

vim.opt.shiftwidth = 4
vim.opt.expandtab = true
vim.opt.ignorecase = true
vim.opt.smartcase = true
vim.opt.signcolumn = 'yes:1'

vim.keymap.set('i', 'jk', '<Esc>')
vim.keymap.set('n', '<Space>', ':nohlsearch<Bar>:echo<CR>', { silent = true })

vim.api.nvim_set_keymap('n', '<C-p>', '<cmd>Telescope git_files<cr>', { noremap = true, silent = true })
vim.api.nvim_set_keymap('n', '<LocalLeader>f', ':Neoformat<cr>', {})
vim.cmd.colorscheme('catppuccin')

vim.api.nvim_set_keymap('n', '<Leader>ew', ':Oil<cr>', {})
vim.api.nvim_set_keymap('n', '<Leader>es', ':abo Oil<cr>', {})
vim.api.nvim_set_keymap('n', '<Leader>ev', ':vert Oil<cr>', {})
vim.api.nvim_set_keymap('n', '<Leader>et', ':tab Oil<cr>', {})

require 'oil'.setup{
    keymaps = {
        ["<C-p>"] = false,
    },
}
require 'gitsigns'.setup()

vim.lsp.enable('ruff')
vim.api.nvim_create_autocmd("LspAttach", {
  group = vim.api.nvim_create_augroup("lsp", { clear = true }),
  callback = function(args)
    vim.api.nvim_create_autocmd("BufWritePre", {
      buffer = args.buf,
      callback = function()
        vim.lsp.buf.format {async = false, id = args.data.client_id }
      end,
    })
  end
})
