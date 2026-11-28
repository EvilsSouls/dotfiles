-- return {
--   {
--     'nvim-neo-tree/neo-tree.nvim',
--     branch = 'v3.x',
--     dependencies = {
--       'nvim-lua/plenary.nvim',
--       'MunifTanjim/nui.nvim',
--       'nvim-tree/nvim-web-devicons',
--     },
--
--     ---@module 'neo-tree'
--     ---@type neotree.Config
--     opts = {
--       source_selector = {
--         winbar = false,
--         truncation_character = '...',
--       },
--     },
--
--     keys = {
--       {
--         '<leader>et',
--         function()
--           vim.cmd('Neotree')
--         end,
--         desc = 'Open Neotree',
--       },
--     },
--   },
--
--   {
--     'Crysthamus/nvim-file-operations',
--     dependencies = {
--       'nvim-neo-tree/neo-tree.nvim', -- makes sure that this loads after Neo-tree.
--     },
--     config = function()
--       require('nvim-file-operations').setup()
--     end,
--   },
--
--   {
--     's1n7ax/nvim-window-picker',
--     version = '2.*',
--     config = function()
--       require('window-picker').setup {
--         filter_rules = {
--           include_current_win = false,
--           autoselect_one = true,
--           -- filter using buffer options
--           bo = {
--             -- if the file type is one of following, the window will be ignored
--             filetype = { 'neo-tree', 'neo-tree-popup', 'notify' },
--             -- if the buffer type is one of following, the window will be ignored
--             buftype = { 'terminal', 'quickfix' },
--           },
--         },
--       }
--     end,
--   },
-- }

---@type LazySpec
return {
  'mikavilpas/yazi.nvim',
  version = '*', -- use the latest stable version
  event = 'VeryLazy',
  dependencies = {
    { 'nvim-lua/plenary.nvim', lazy = true },
  },
  keys = {
    -- 👇 in this section, choose your own keymappings!
    {
      '<leader>et',
      mode = { 'n', 'v' },
      '<cmd>Yazi<cr>',
      desc = 'Open yazi file tree',
    },
    {
      -- Open in the current working directory
      '<leader>ef',
      '<cmd>Yazi cwd<cr>',
      desc = "Open the file manager in nvim's working directory",
    },
    {
      '<c-up>',
      '<cmd>Yazi toggle<cr>',
      desc = 'Resume the last yazi session',
    },
  },
  ---@type YaziConfig | {}
  opts = {
    -- if you want to open yazi instead of netrw, see below for more info
    open_for_directories = true,
    keymaps = {
      show_help = '<f1>',
    },
  },
  -- 👇 if you use `open_for_directories=true`, this is recommended
  init = function()
    -- mark netrw as loaded so it's not loaded at all.
    --
    -- More details: https://github.com/mikavilpas/yazi.nvim/issues/802
    vim.g.loaded_netrwPlugin = 1
  end,
}
