local M = {}

function M.setup(gh)
  -- vim.pack.add{gh 'NMAC427/guess-indent.nvim'}
  -- require('guess-indent').setup{}

  vim.pack.add { gh 'lewis6991/gitsigns.nvim' }
  require('gitsigns').setup {
    signs = {
      add = { text = '+' }, ---@diagnostic disable-line: missing-fields
      change = { text = '~' }, ---@diagnostic disable-line: missing-fields
      delete = { text = '_' }, ---@diagnostic disable-line: missing-fields
      topdelete = { text = '‾' }, ---@diagnostic disable-line: missing-fields
      changedelete = { text = '~' }, ---@diagnostic disable-line: missing-fields
    },
  }

  vim.pack.add { gh 'folke/which-key.nvim' }
  require('which-key').setup {
    -- delay between pressing a key and opening which-key (milliseconds)
    delay = 0,
    icons = { mappings = vim.g.have_nerd_font },

    -- Document existing key chains
    spec = {
      { '<leader>s', group = '[S]earch', mode = { 'n', 'v' } },
      { '<leader>t', group = '[T]est' },
      { '<leader>c', group = '[C]ode' },
      { '<leader>b', group = '[B]uffer' },
      { '<leader>g', group = '[G]it' },
      { '<leader>u', group = '[U]i' },
      { '<leader>f', group = '[F]ile' },
    },
  }

  -- [[ mini.nvim ]]
  -- A collection of various small independent plugins/modules
  vim.pack.add { gh 'nvim-mini/mini.nvim' }

  if vim.g.have_nerd_font then
    require('mini.icons').setup()
    MiniIcons.mock_nvim_web_devicons()
  end

  -- require('mini.notify').setup {
  --   lsp_progress = {
  --     enable = false,
  --   },
  -- }
  require('vim._core.ui2').enable {
    enable = true,
    msg = {
      targets = {
        default = 'cmd',
        progress = 'msg',
      },
    },
  }

  -- Better Around/Inside textobjects
  --
  -- Examples:
  --  - va)  - [V]isually select [A]round [)]paren
  --  - yinq - [Y]ank [I]nside [N]ext [Q]uot
  --  - ci'  - [C]hange [I]nside [']quote
  require('mini.ai').setup {
    n_lines = 500,
  }

  -- Add/delete/replace surroundings (brackets, quotes, etc.)
  --
  -- - saiw) - [S]urround [A]dd [I]nner [W]ord [)]Paren
  -- - sd'   - [S]urround [D]elete [']quotes
  -- - sr)'  - [S]urround [R]eplace [)] [']
  require('mini.surround').setup()

  local hipatterns = require 'mini.hipatterns'
  hipatterns.setup {
    highlighters = {
      todo = { pattern = '%f[%w]()TODO()%f[%W]', group = 'MiniHipatternsTodo' },
      note = { pattern = '%f[%w]()NOTE()%f[%W]', group = 'MiniHipatternsNote' },
      wip = { pattern = '%f[%w]()WIP()%f[%W]', group = 'MiniHipatternsWip' },
      fix = { pattern = '%f[%w]()FIX()%f[%W]', group = 'MiniHipatternsFix' },
      warn = { pattern = '%f[%w]()WARN()%f[%W]', group = 'MiniHipatternsWarn' },

      hex_color = hipatterns.gen_highlighter.hex_color(),
    },
  }

  local statusline = require 'mini.statusline'
  statusline.setup { use_icons = vim.g.have_nerd_font }

  ---@diagnostic disable-next-line: duplicate-set-field
  statusline.section_location = function() return '%2l:%-2v' end
  require('mini.pairs').setup()
end

return M
