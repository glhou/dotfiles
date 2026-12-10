-- Enable faster startup by caching compiled Lua modules
vim.loader.enable()

-- Set <space> as the leader key
-- See `:help mapleader`
--  NOTE: Must happen before plugins are loaded (otherwise wrong leader will be used)
vim.g.mapleader = ' '
vim.g.maplocalleader = ' '

-- Set to true if you have a Nerd Font installed and selected in the terminal
vim.g.have_nerd_font = true

-- [[ Setting options ]]
-- See `:help vim.o`
-- NOTE: You can change these options as you wish!
--  For more options, you can see `:help option-list`

-- Enable mouse mode, can be useful for resizing splits for example!
vim.o.mouse = 'a'

-- Don't show the mode, since it's already in the status line
vim.o.showmode = false

-- Don't show the tabline
vim.o.showtabline = 0

-- Sync clipboard between OS and Neovim.
--  Schedule the setting after `UiEnter` because it can increase startup-time.
--  Remove this option if you want your OS clipboard to remain independent.
--  See `:help 'clipboard'`
vim.schedule(function() vim.o.clipboard = 'unnamedplus' end)

-- Enable undo/redo changes even after closing and reopening a file
vim.o.undofile = true

-- Don't store backup while overwriting the file
vim.o.backup = false
vim.o.writebackup = false

-- Enable all filetype plugins
vim.cmd 'filetype plugin indent on'

-- # Appearance
vim.o.breakindent = true -- Enable break indent
vim.o.cursorline = true -- Show which line your cursor is on
vim.o.linebreak = true
vim.o.number = true
vim.o.relativenumber = true
vim.o.numberwidth = 5
vim.o.splitbelow = true -- Horizontal splits will be below
vim.o.splitright = true -- Vertical splits will be to the right

vim.o.ruler = false -- Don't show cursor position in command line
vim.o.showmode = false -- Don't show mode in command line
vim.o.wrap = true -- Display long lines as multiple lines

vim.o.signcolumn = 'yes' -- Keep signcolumn on by default
vim.o.fillchars = 'eob: ' -- Don't show `~` outside of buffer

vim.opt.colorcolumn = '88'

vim.opt.tabstop = 2
vim.opt.shiftwidth = 2
vim.opt.expandtab = true

vim.o.scrolloff = 8 -- Minimal number of screen lines to keep above and below the cursor.

vim.o.inccommand = 'split' -- Preview substitutions live, as you type!

vim.o.foldmethod = 'indent' -- folding
vim.o.foldenable = false -- folding
vim.o.foldlevelstart = 99 -- folding

-- # Editing
vim.o.ignorecase = true -- Ingore case when searching (use `\C` to force not doing that)
vim.o.incsearch = true -- Show search results while typing
vim.o.infercase = true -- Infer letter cases for a richer built-in keyword completion
vim.o.smartcase = true -- Don't ignore case when search if pattern has upper case
vim.o.smartindent = true -- Make indenting smart

vim.o.completeopt = 'menuone,noselect' -- Customize completions
vim.o.virtualedit = 'block' -- Allow going past the end of line in visual block mode
vim.o.formatoptions = 'qjl1' -- Don't autoformat comments

vim.o.splitkeep = 'screen'

-- # Opinioneted
vim.o.pumblend = 0 -- Make builtin completion menus slightly transparent
vim.o.pumheight = 10 -- Make popup menu smaller
vim.o.winblend = 0 -- Make floating windows slightly transparents

-- NOTE: Having `tab` present is needed because `^I` will be shown if
-- omitted (documented in `:h listchars`).
-- Having it equal to a default value should be less intrusive.
vim.o.list = true
vim.opt.listchars = { tab = '» ', trail = '·', nbsp = '␣' }

if vim.fn.exists 'syntax_on' ~= 1 then vim.cmd [[syntax enable]] end

----

-- Decrease update time
vim.o.updatetime = 250

-- Decrease mapped sequence wait time
vim.o.timeoutlen = 300

-- if performing an operation that would fail due to unsaved changes in the buffer (like `:q`),
-- instead raise a dialog asking if you wish to save the current file(s)
-- See `:help 'confirm'`
vim.o.confirm = true

--- Auto detach by default -> create a session
vim.cmd('silent detach!')
