local M = {}

function M.setup()
  vim.cmd 'silent detach!'
  vim.keymap.set('n', '<leader>h', ':connect')
end

return M
