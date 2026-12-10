local M = {}

function M.setup()
  local path = vim.fn.getcwd()
  path = path:gsub('[/\\]+', '.'):gsub('^%.+', ''):gsub('%.+$', '')
  vim.fn.serverstart(path)
  vim.cmd 'silent detach!'
end

return M
