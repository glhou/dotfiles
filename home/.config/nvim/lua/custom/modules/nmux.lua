local M = {}

function M.setup()
  local dir = vim.fs.basename(vim.fs.getcwd())
  vim.fn.serverstart()
  vim.cmd 'silent detach!'
end

return M
