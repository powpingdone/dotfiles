-- neovim configuration
-- note that plugs are not installed here, thats in default.nix

-- vanilla vimconfig
vim.opt.smartindent = true
vim.opt.autocomplete = true
vim.opt.autocompletedelay = 300
vim.opt.spell = true 
vim.opt.number = true
vim.opt.numberwidth = 6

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
