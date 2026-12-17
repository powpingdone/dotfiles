-- neovim configuration
-- note that plugs are not installed here, thats in default.nix

-- vanilla vimconfig
vim.opt.smartindent = true
vim.opt.autocomplete = true
vim.opt.autocompletedelay = 300
vim.opt.spell = true 
vim.opt.number = true
vim.opt.numberwidth = 6
vim.opt.completeopt = 'preview,noselect,noinsert,nearest,menu,fuzzy'

-- theme stuffs
require('onedark').setup {
  style = darker
}
require('onedark').load()
require('lualine').setup {
  theme = 'onedark',
  sections = {
    lualine_a = {'mode'},
    lualine_b = {'branch', 'diff', 'diagnostics'},
    lualine_c = {'filename'},
    lualine_x = {'encoding', 'fileformat', 'filetype'},
    lualine_y = {
      function () 
        return require('direnv').statusline()
      end, 
      'progress'
    },
    lualine_z = {'location'}
  },
}

-- direnv
require('direnv').setup {
  autoload_direnv = true,
  notifications = {
    silent_autoload = true,
  }
}

-- lsp
vim.lsp.enable("rust_analyzer")

vim.api.nvim_create_autocmd('LspAttach', {
  group = vim.api.nvim_create_augroup('my.lsp'),
  callback = function(ev)
    local client = assert(vim.lsp.get_client_by_id(ev.data.client_id))
    if client:supports_method('textDocument/implementation') then
      -- Create a keymap for vim.lsp.buf.implementation ...
    end

    -- Enable auto-completion. Note: Use CTRL-Y to select an item. |complete_CTRL-Y|
    if client:supports_method('textDocument/completion') then
      -- Optional: trigger autocompletion on EVERY keypress. May be slow!
      -- local chars = {}; for i = 32, 126 do table.insert(chars, string.char(i)) end
      -- client.server_capabilities.completionProvider.triggerCharacters = chars

      vim.lsp.completion.enable(true, client.id, ev.buf, {autotrigger = true})
    end

    -- Auto-format ("lint") on save.
    -- Usually not needed if server supports "textDocument/willSaveWaitUntil".
    if not client:supports_method('textDocument/willSaveWaitUntil')
        and client:supports_method('textDocument/formatting') then
      vim.api.nvim_create_autocmd('BufWritePre', {
        group = vim.api.nvim_create_augroup('my.lsp', {clear=false}),
        buffer = ev.buf,
        callback = function()
          vim.lsp.buf.format({ bufnr = ev.buf, id = client.id, timeout_ms = 1000 })
        end,
      })
    end
  end,
})
