local M = {}

function M.setup()
  
  vim.fn.serverstart()
  vim.cmd 'silent detach!' 
end

return M
