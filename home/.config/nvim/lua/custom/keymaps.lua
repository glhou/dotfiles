-- [[ Basic Keymaps ]]
--  See `:help vim.keymap.set()`

-- Clear highlights on search when pressing <Esc> in normal mode
--  See `:help hlsearch`
vim.keymap.set('n', '<Esc>', '<cmd>nohlsearch<CR>')

-- Multicursor leave <C-L> alone
local mc_ns = vim.api.nvim_create_namespace 'nvim.multicursor'
vim.keymap.set('n', '<C-[>', function() vim.api.nvim_buf_clear_namespace(0, mc_ns, 0, -1) end)

-- Revert Q is last macro and M is multicursor
vim.keymap.set('n', 'Q', '@@')
vim.keymap.set('n', 'M', function()
  local row, col = vim.pos.cursor(0):to_extmark()
  vim.api.nvim_buf_set_extmark(0, mc_ns, row, col, {})
  vim.cmd 'normal j'
end)

-- Diagnostic Config & Keymaps
-- See :help vim.diagnostic.Opts
vim.diagnostic.config {
  update_in_insert = false,
  severity_sort = true,
  float = { border = 'rounded', source = 'if_many' },
  underline = { severity = { min = vim.diagnostic.severity.WARN } },

  -- Can switch between these as you prefer
  virtual_text = false, -- Text shows up at the end of the line
  virtual_lines = false, -- Text shows up underneath the line, with virtual lines
  signs = true,

  -- Auto open the float, so you can easily read the errors when jumping with `[d` and `]d`
  jump = { float = true },
}

-- Override htmldjango detection for .html files with Jinja
vim.filetype.add {
  extension = {
    html = 'html',
  },
}

-- Smoother incremental selection
vim.keymap.set('x', 'v', function() require('vim.treesitter._select').select_parent() end)

vim.keymap.set('x', '<BS>', function() require('vim.treesitter._select').select_child() end)

-- Oil keymap
vim.keymap.set('n', '-', '<CMD>Oil<CR>', { desc = 'Open parent directory' })

-- Vim diagnostics
vim.keymap.set('n', '<leader>cd', function() vim.diagnostic.setloclist() end, { desc = 'Open diagnostic is loclist' })

-- Move
vim.keymap.set('n', '<C-u>', '<C-u>zz', { desc = 'Scroll up and center' })
vim.keymap.set('n', '<C-d>', '<C-d>zz', { desc = 'Scroll down and center' })

vim.keymap.set('n', 'H', '25zh', { noremap = true, silent = true, desc = 'Scroll left' })
vim.keymap.set('n', 'L', '25zl', { noremap = true, silent = true, desc = 'Scroll right' })

vim.keymap.set({ 'n', 'x' }, 'gh', '0', { desc = 'jump to the begining of the line' })
vim.keymap.set({ 'n', 'x' }, 'gl', '$', { desc = 'jump to the end of the line' })
vim.keymap.set({ 'n', 'x' }, 'gs', '^', { desc = 'jump to the start of the line' })

vim.keymap.set('n', '<leader>fn', ':enew<CR>', { desc = 'New file' })

vim.keymap.set('n', '<leader>W', ':noautocmd w<CR>', { desc = 'Save no formatting' })

vim.keymap.set('n', '<leader>bd', function()
  local current = vim.api.nvim_get_current_buf()
  vim.api.nvim_buf_delete(current, { force = false })
end, { desc = 'Delete current buffer' })
vim.keymap.set('n', '<leader>bo', function()
  local current = vim.api.nvim_get_current_buf()
  for _, buf in ipairs(vim.api.nvim_list_bufs()) do
    if buf ~= current and vim.api.nvim_buf_is_loaded(buf) then vim.api.nvim_buf_delete(buf, { force = false }) end
  end
end, { desc = 'Delete other buffer' })
vim.keymap.set('n', '<leader>bD', function()
  for _, buf in ipairs(vim.api.nvim_list_bufs()) do
    if vim.api.nvim_buf_is_loaded(buf) then vim.api.nvim_buf_delete(buf, { force = false }) end
  end
end, { desc = 'Delete all buffers' })

-- Exit terminal mode in the builtin terminal with a shortcut that is a bit easier
-- for people to discover. Otherwise, you normally need to press <C-\><C-n>, which
-- is not what someone will guess without a bit more experience.
--
-- NOTE: This won't work in all terminal emulators/tmux/etc. Try your own mapping
-- or just use <C-\><C-n> to exit terminal mode
vim.keymap.set('t', '<C-[>', '<C-\\><C-n>', { desc = 'Exit terminal mode' })
vim.keymap.set('t', '<Esc>', '<Esc>', { desc = 'Send ESC to the terminal' })

-- Remove some default lsp keymaps
vim.keymap.del('n', 'gra')
vim.keymap.del('n', 'grn')
vim.keymap.del('n', 'grt')
vim.keymap.del('n', 'gri')
vim.keymap.del('n', 'grr')
vim.keymap.del('n', 'grx')

-- TIP: Disable arrow keys in normal mode
-- vim.keymap.set('n', '<left>', '<cmd>echo "Use h to move!!"<CR>')
-- vim.keymap.set('n', '<right>', '<cmd>echo "Use l to move!!"<CR>')
-- vim.keymap.set('n', '<up>', '<cmd>echo "Use k to move!!"<CR>')
-- vim.keymap.set('n', '<down>', '<cmd>echo "Use j to move!!"<CR>')

-- Keybinds to make split navigation easier.
--  Use CTRL+<hjkl> to switch between windows
--
--  See `:help wincmd` for a list of all window commands
-- vim.keymap.set('n', '<C-h>', '<C-w><C-h>', { desc = 'Move focus to the left window' })
-- vim.keymap.set('n', '<C-l>', '<C-w><C-l>', { desc = 'Move focus to the right window' })
-- vim.keymap.set('n', '<C-j>', '<C-w><C-j>', { desc = 'Move focus to the lower window' })
-- vim.keymap.set('n', '<C-k>', '<C-w><C-k>', { desc = 'Move focus to the upper window' })

-- NOTE: Some terminals have colliding keymaps or are not able to send distinct keycodes
-- vim.keymap.set('n', '<C-S-h>', '<C-w>H', { desc = 'Move window to the left' })
-- vim.keymap.set('n', '<C-S-l>', '<C-w>L', { desc = 'Move window to the right' })
-- vim.keymap.set('n', '<C-S-j>', '<C-w>J', { desc = 'Move window to the lower' })
-- vim.keymap.set('n', '<C-S-k>', '<C-w>K', { desc = 'Move window to the upper' })

-- Custom command to open notes file
vim.api.nvim_create_user_command('Notes', function() vim.cmd.edit(vim.fn.expand '~/notes.md') end, { desc = 'Open shared note file' })

-- Custom python json parser
vim.api.nvim_create_user_command('PythonJson', function() require('custom.functions.clean_python_json').python_pretty_json() end, {
  desc = 'Transform selected Python dict into json',
  range = true,
})

-- Custom command to get github review comments in quicklist
vim.api.nvim_create_user_command('PRComments', function() require('custom.functions.github_pr').get_pr_comments() end, {
  desc = 'Open GitHub PR view comments of current branch',
})

-- Custom command to edit macros

vim.api.nvim_create_user_command('EM', function(opts)
  if opts.args == '' then
    vim.notify('Usage: :EM <register>', vim.log.levels.ERROR)
    return
  end
  local reg = opts.args
  local macro = vim.fn.getreg(reg)
  if macro == '' then
    vim.notify(('Register "%s" is empty'):format(reg), vim.log.levels.WARN)
    return
  end
  local buf = vim.api.nvim_create_buf(false, true)
  vim.api.nvim_buf_set_lines(buf, 0, -1, false, vim.split(vim.fn.keytrans(macro), '\n'))
  vim.bo[buf].buftype = 'acwrite'
  vim.bo[buf].bufhidden = 'wipe'
  vim.bo[buf].swapfile = false
  vim.api.nvim_set_current_buf(buf)

  vim.notify('q/Esc to quit | Enter to save', vim.log.levels.INFO)

  vim.keymap.set('n', 'q', '<cmd>bd!<cr>', { buffer = buf })
  vim.keymap.set('n', '<Esc>', '<cmd>bd!<cr>', { buffer = buf })

  vim.keymap.set('n', '<CR>', function()
    local lines = vim.api.nvim_buf_get_lines(buf, 0, -1, false)
    local text = table.concat(lines, '\n')

    vim.fn.setreg(reg, vim.api.nvim_replace_termcodes(text, true, true, true))

    vim.cmd 'bd!'
  end, { buffer = buf })
end, {
  nargs = 1,
  desc = 'Edit macro register in a temporary buffer',
})

-- [[ Basic Autocommands ]]
--  See `:help lua-guide-autocommands`

-- Highlight when yanking (copying) text
--  Try it with `yap` in normal mode
--  See `:help vim.hl.on_yank()`
vim.api.nvim_create_autocmd('TextYankPost', {
  desc = 'Highlight when yanking (copying) text',
  group = vim.api.nvim_create_augroup('kickstart-highlight-yank', { clear = true }),
  callback = function() vim.hl.on_yank() end,
})

-- textDocument/rename triggers an event
local orig_rename = vim.lsp.handlers['textDocument/rename']
vim.lsp.handlers['textDocument/rename'] = function(err, result, ctx, config)
  orig_rename(err, result, ctx, config)
  if not err and result then vim.schedule(function() vim.api.nvim_exec_autocmds('User', { pattern = 'LspRenameDone' }) end) end
end

-- Autosave hidden buffers
local function save_buf(buf)
  if not vim.api.nvim_buf_is_valid(buf) then return end
  if vim.bo[buf].buftype == '' and vim.bo[buf].modified and vim.fn.filereadable(vim.fn.bufname(buf)) == 1 then
    vim.api.nvim_buf_call(buf, function() vim.cmd 'silent! update' end)
  end
end
-- save on hide/focus lost
vim.api.nvim_create_autocmd({ 'BufHidden', 'FocusLost' }, {
  pattern = '*',
  callback = function(args) save_buf(args.buf) end,
  desc = 'Auto-save on hide or focus lost',
})

-- save all touched bufs after LSP rename
vim.api.nvim_create_autocmd('User', {
  pattern = 'LspRenameDone',
  callback = function()
    vim.schedule(function()
      for _, buf in ipairs(vim.api.nvim_list_bufs()) do
        save_buf(buf)
      end
    end)
  end,
  desc = 'Auto-save all bufs after LSP rename',
})
