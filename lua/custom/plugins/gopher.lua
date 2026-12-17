return {
  'olexsmir/gopher.nvim',
  ft = 'go',
  dependencies = {
    'nvim-lua/plenary.nvim',
    'nvim-treesitter/nvim-treesitter',
  },
  opts = {},
  keys = {
    -- Struct-Tags
    { '<leader>hj', '<cmd>GoTagAdd json<cr>', ft = 'go', desc = 'Go: json-Tags hinzufügen' },
    { '<leader>hd', '<cmd>GoTagAdd db<cr>', ft = 'go', desc = 'Go: db-Tags hinzufügen' },
    { '<leader>hr', '<cmd>GoTagRm json<cr>', ft = 'go', desc = 'Go: json-Tags entfernen' },

    -- Fehlerbehandlunh / Interfaces / Tests
    { '<leader>he', '<cmd>GoIfErr<cr>', ft = 'go', desc = 'Go: if err einfügen' },
    { '<leader>hi', ':GoImpl ', ft = 'go', desc = 'Go: Interface implementieren' },
    { '<leader>ht', '<cmd>GoTestAdd<cr>', ft = 'go', desc = 'Go: Test für Funktion' },
    { '<leader>hT', '<cmd>GoTestsExp<cr>', ft = 'go', desc = 'Go: Tests für exportierte Funktionen' },

    -- Modul / Doku
    { '<leader>hm', '<cmd>GoMod tidy<cr>', ft = 'go', desc = 'Go: mod tidy' },
    { '<leader>hc', '<cmd>GoCmt<cr>', ft = 'go', desc = 'Go: Doc-Kommentar' },
  },
}
