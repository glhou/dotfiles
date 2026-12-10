local M = {}

local function set_name()
  local path = vim.fn.getcwd()
  path = path:gsub('[/\\]+', '.'):gsub('^%.+', ''):gsub('%.+$', '')
  vim.fn.serverstart(path)
end

local function set_keybind() vim.keymap.set('n', '<leader>h', '<CMD>:connect<CR>') end

function M.setup()
  set_name()
  vim.cmd 'silent detach!'
  set_keybind()
end

return M
