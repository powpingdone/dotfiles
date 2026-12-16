-- neovim configuration
-- note that plugs are not installed here, thats in default.nix
require('onedark').setup {
    style = darker
}
require('onedark').load()
require('lualine').setup {
    theme = 'onedark',
    component_separators = { left = '░', right = '░' },
    section_separators = { left = '░', right = '░' },
}
