local M = {}

local function getcwd()
  local pwd = os.getenv 'PWD' or os.getenv 'CD'
  if pwd then return pwd end

  -- Fallback: run shell command (Unix `pwd` or Windows `cd`)
  local cmd = package.config:sub(1, 1) == '\\' and 'cd' or 'pwd'
  local handle = io.popen(cmd)
  if not handle then return nil end
  local result = handle:read '*l'
  handle:close()
  return result
end

function M.setup()
  local path = vim.fn.getcwd()
  path = path:gsub('[/\\]+', ':'):gsub('^%.+', ''):gsub('%.+$', '')
  vim.fn.serverstart(path)
  vim.cmd 'silent detach!'
end

return M
