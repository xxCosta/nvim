return {
  -- install ripgrep, fd,
  {
    'nvim-telescope/telescope.nvim',
    version = '*',
    dependencies = {
      'nvim-lua/plenary.nvim',
      "nvim-tree/nvim-web-devicons",
      { 'nvim-telescope/telescope-fzf-native.nvim', build = 'make' },
    },
    opts = {
      defaults = {
        sorting_strategy = "ascending",
        layout_config = {
          horizontal = {
            prompt_position = "top",
            height = 0.6,
            preview_width = 0.6
          }
        }
      }
    },
    config = function(_, opts)
      require('telescope').setup(opts)
      local builtin = require('telescope.builtin')
      vim.keymap.set('n', '<leader>ff',
        function()
          builtin.find_files({
            hidden = true,
            no_ignore = false,
            no_ignore_parent = false
          })
        end,
        { desc = 'Telescope find files' })
      vim.keymap.set('n', '<leader>fg', builtin.live_grep, { desc = 'Telescope live grep' })
      vim.keymap.set('n', '<leader>fc', function()
        builtin.find_files({
          cwd = vim.fn.stdpath("config") .. "/lua/plugins"
        })
      end, { desc = 'config files' })
      vim.keymap.set('n', '<leader>fh', builtin.help_tags, { desc = 'Telescope help tags' })
      vim.keymap.set('n', '<leader>b', builtin.buffers, { desc = 'Telescope buffers' })
    end
  }
}
