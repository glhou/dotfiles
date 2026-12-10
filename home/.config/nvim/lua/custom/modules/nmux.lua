local M = {}

local funciton getcwd()
  local pwd = os.getenv("PWD") or os.getenv("CD")
  if pwd then return pwd end

local cmd = 
end

function M.setup()
  vim.fn.serverstart()
  vim.cmd 'silent detach!'
end

return M
