return {
  {
    'windwp/nvim-ts-autotag',
    event = 'VeryLazy', -- oder "InsertEnter", wenn du es später laden willst
    config = function()
      require('nvim-ts-autotag').setup {
        opts = {
          enable_close = true,
          enable_rename = true,
          enable_close_on_slash = false,
        },
      }
    end,
  },
}
