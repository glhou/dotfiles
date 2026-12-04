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
