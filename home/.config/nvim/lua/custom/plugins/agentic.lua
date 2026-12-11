vim.pack.add {
  'https://github.com/carlos-algms/agentic.nvim',
}

require('agentic').setup {
  provider = 'mistral-vibe-acp',
  diff_preview = {
    enabled = true,
    layout = 'inline', -- "split" (side-by-side) or "inline"
  },
}

local agentic = require 'agentic'
vim.keymap.set({ 'n', 'v' }, '<leader>aa', agentic.toggle, { desc = 'Toggle Agentic chat' })
vim.keymap.set({ 'n', 'v' }, '<leader>ac', agentic.add_selection_or_file_to_context, { desc = 'Add file/selection to context' })
vim.keymap.set('n', '<leader>an', agentic.new_session, { desc = 'New Agentic session' })
vim.keymap.set('n', '<leader>ar', agentic.restore_session, { desc = 'Restore last Agentic session' })
vim.keymap.set('n', '<leader>ad', agentic.add_buffer_diagnostics, { desc = 'Add buffer diagnostics' })
