local M = {}

local function set_name()
  local path = vim.fn.getcwd()
  path = path:gsub('[/\\]+', '.'):gsub('^%.+', ''):gsub('%.+$', '')
  vim.fn.serverstart(path)
end

function M.setup()
  set_name()
  vim.cmd 'silent detach!'
end

return M
