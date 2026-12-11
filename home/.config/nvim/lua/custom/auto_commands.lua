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

-- Biome auto organize import
vim.api.nvim_create_autocmd('BufWritePre', {
  pattern = { '*.js', '*.jsx', '*.ts', '*.tsx', '*.json', '*.css' },
  callback = function(args)
    vim.lsp.buf.code_action {
      context = {
        only = {
          'quickfix',
          'source.organizeImports',
        },
        diagnostics = vim.diagnostic.get(args.buf),
      },
      filter = function(action) return action.client_id and vim.lsp.get_client_by_id(action.client_id).name == 'biome' end,
      apply = true,
    }
    vim.lsp.buf.format { name = 'biome', async = false }
  end,
})
