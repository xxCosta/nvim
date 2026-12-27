return {
  'nvim-lualine/lualine.nvim',
  dependencies = { 'nvim-tree/nvim-web-devicons' },
  config = function()
    require('lualine').setup({
      options = {
        component_separators = { left = '', right = '|' },
        section_separators = { left = '', right = '' },
        globalstatus = true
      },
      sections = {
        lualine_a = { 'mode' },
        lualine_b = {},
        lualine_c = {
          {
            'buffers',
            buffers_color = {
              active = { fg = '#1e1e2e', bg = '#f5c2e7', gui = 'bold' },
              inactive = { fg = 'Black', bg = 'pink', gui = 'bold' }
            }
          }
        },
        lualine_x = {},
        lualine_y = {},
        lualine_z = { 'branch', 'diff', 'diagnostics' }
      },
    })
  end
}
