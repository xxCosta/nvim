vim.api.nvim_create_autocmd('VimEnter', {
  callback = function()
    vim.api.nvim_set_hl(0, 'lualine_c_buffers_active',
      { fg = '#1e1e2e', bg = '#f5c2e7', bold = true })
  end
})
