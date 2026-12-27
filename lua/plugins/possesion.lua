return {
  'jedrzejboczar/possession.nvim',
  opts = {
    autosave = {

      current = true,
    },
    autoload = 'last',
    plugins = {
      delete_hidden_buffers = {
        hooks = { 'before_load' }
      }
    }
  },
  config = function(_, opts)
    require("possession").setup(opts)
    vim.keymap.set('n', '<leader>ms', function()
      vim.cmd("PossessionSave")
    end, { desc = "Write Session" })
    vim.keymap.set('n', '<leader>mo', function()
      vim.cmd("PossessionLoad")
    end, { desc = "Load Session" })
    vim.keymap.set('n', '<leader>mp', function()
      vim.cmd("PossessionPick")
    end, { desc = "Pick Session" })
    vim.keymap.set('n', '<leader>md', function()
      vim.cmd("PossessionDelete")
    end, { desc = "Delete Session" })
  end
}
