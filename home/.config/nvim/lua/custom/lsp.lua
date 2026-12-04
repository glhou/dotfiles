local M = {}
function M.setup(gh)
  -- [[ LSP Configuration ]]

  -- Useful status updates for LSP.
  vim.pack.add { gh 'j-hui/fidget.nvim' }
  require('fidget').setup {}

  --  This function gets run when an LSP attaches to a particular buffer.
  --    That is to say, every time a new file is opened that is associated with
  --    an lsp (for example, opening `main.rs` is associated with `rust_analyzer`) this
  --    function will be executed to configure the current buffer
  vim.api.nvim_create_autocmd('LspAttach', {
    group = vim.api.nvim_create_augroup('kickstart-lsp-attach', { clear = true }),
    callback = function(event)
      local map = function(keys, func, desc, mode)
        mode = mode or 'n'
        vim.keymap.set(mode, keys, func, { buffer = event.buf, desc = 'LSP: ' .. desc })
      end

      local client = vim.lsp.get_client_by_id(event.data.client_id)
      if client and client:supports_method('textDocument/documentHighlight', event.buf) then
        local highlight_augroup = vim.api.nvim_create_augroup('kickstart-lsp-highlight', { clear = false })
        vim.api.nvim_create_autocmd({ 'CursorHold', 'CursorHoldI' }, {
          buffer = event.buf,
          group = highlight_augroup,
          callback = vim.lsp.buf.document_highlight,
        })

        vim.api.nvim_create_autocmd({ 'CursorMoved', 'CursorMovedI' }, {
          buffer = event.buf,
          group = highlight_augroup,
          callback = vim.lsp.buf.clear_references,
        })

        vim.api.nvim_create_autocmd('LspDetach', {
          group = vim.api.nvim_create_augroup('kickstart-lsp-detach', { clear = true }),
          callback = function(event2)
            vim.lsp.buf.clear_references()
            vim.api.nvim_clear_autocmds { group = 'kickstart-lsp-highlight', buffer = event2.buf }
          end,
        })
      end

      -- inlay hints
      if client and client:supports_method('textDocument/inlayHint', event.buf) then
        vim.lsp.inlay_hint.enable(true)
        map('<leader>uh', function() vim.lsp.inlay_hint.enable(not vim.lsp.inlay_hint.is_enabled { bufnr = event.buf }) end, '[U]i Toggle Inlay [H]ints')
      end
    end,
  })

  vim.pack.add { gh 'neovim/nvim-lspconfig' }
  -- Enable language servers
  vim.lsp.config('jinja_lsp', {
    filetypes = { 'html', 'jinja' },
  })
  vim.lsp.config('gopls', {
    settings = {
      gopls = {
        gofumpt = true,
        staticcheck = true,
        analyses = {
          unusedparams = true,
          shadow = true,
        },
      },
    },
  })

  vim.lsp.config('lua_ls', {
    on_init = function(client)
      client.server_capabilities.documentFormattingProvider = false -- Disable formatting (formatting is done by stylua)
      if client.workspace_folders then
        local path = client.workspace_folders[1].name
        if path ~= vim.fn.stdpath 'config' and (vim.uv.fs_stat(path .. '/.luarc.json') or vim.uv.fs_stat(path .. '/.luarc.jsonc')) then return end
      end

      client.config.settings.Lua = vim.tbl_deep_extend('force', client.config.settings.Lua, {
        runtime = {
          version = 'LuaJIT',
          path = { 'lua/?.lua', 'lua/?/init.lua' },
        },
        workspace = {
          checkThirdParty = false,
          -- NOTE: this is a lot slower and will cause issues when working on your own configuration.
          --  See https://github.com/neovim/nvim-lspconfig/issues/3189
          library = vim.tbl_extend('force', vim.api.nvim_get_runtime_file('', true), {
            '${3rd}/luv/library',
            '${3rd}/busted/library',
          }),
        },
      })
    end,
    filetype = { 'lua' },
    settings = {
      Lua = {
        format = { enable = false },
      },
    },
  })
  vim.lsp.config('rust_analyzer', {
    ---@type lspconfig.settings.rust_analyzer
    settings = {
      ['rust_analyzer'] = {
        cargo = {
          allFeatures = true,
          loadOutDirsFromCheck = true,
          buildScripts = {
            enable = true,
          },
        },
        checkOnSave = {
          command = 'clippy',
        },
        diagnostic = {
          enable = true,
        },
        procMacro = {
          enable = true,
        },
      },
    },
  })

  vim.lsp.enable { 'ruff', 'biome', 'vtsls', 'jinja_lsp', 'gopls', 'rust_analyzer', 'lua_ls', 'goimports', 'tailwindcss' }
  vim.lsp.enable 'pyrefly'
  -- vim.lsp.enable 'ty'

  local function lsp_check()
    if vim.fn.executable 'uv' ~= 1 then
      vim.notify "uv isn't installed"
    else
      vim.notify 'uv is installed'
      vim.cmd '!uv tool install ruff'
      vim.cmd '!uv tool install pyrefly'
      -- vim.cmd '!uv tool install ty'
      vim.cmd '!uv tool install djlint'
      vim.cmd '!uv tool install jinja-lsp'
    end
    if vim.fn.executable 'go' == 1 then
      vim.notify 'go is installed'
    else
      vim.notify "go isn't installed"
    end
    if vim.fn.executable 'goimports --help' == 1 then
      vim.notify 'goimports is installed'
    else
      vim.notify "goimports isn't installed"
    end
    if vim.fn.executable 'rust-analyzer' == 1 then
      vim.notify 'rust-analyzer is installed'
    else
      vim.notify "rust-analyzer isn't installed"
    end
    if vim.fn.executable 'npm' == 1 then
      vim.notify 'npm is installed'
    else
      vim.notify "npm isn't installed"
    end
    if vim.fn.executable 'pgformatter' == 1 then
      vim.notify 'pgformatter is installed'
    else
      vim.notify "pgformatter isn't installed"
    end
    if vim.fn.executable 'stylua' == 1 then
      vim.notify 'stylua is installed'
    else
      vim.notify "stylua isn't installed"
    end
    if vim.fn.executable 'lua-language-server' == 1 then
      vim.notify 'lua_ls is installed'
    else
      vim.notify "lua_ls isn't installed"
    end
  end

  vim.api.nvim_create_user_command('LspCheck', lsp_check, { desc = 'Check that LSP server and tools are installed' })
end
return M
