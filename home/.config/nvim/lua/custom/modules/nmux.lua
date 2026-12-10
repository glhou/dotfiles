local M = {}

function M.setup()
  local dir = vim.fs.dirname()
  vim.fn.serverstart()
  vim.cmd 'silent detach!' 
end

return M
