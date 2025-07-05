-- autopairs
-- https://github.com/windwp/nvim-autopairs

return {
  'windwp/nvim-autopairs',
  event = 'InsertEnter',
  -- Optional dependency
  dependencies = { 'hrsh7th/nvim-cmp' },
  config = function()
    require('nvim-autopairs').setup {
      map_tab = true, -- ermöglicht das Springen mit Tab
      fast_wrap = {
        map = '<C-s>',
        chars = { '{', '[', '(', '"', "'" },
        pattern = [=[[%'%"%>%]%)%}%,]]=],
        end_key = '$',
        before_key = 'h',
        after_key = 'l',
        cursor_pos_before = true,
        avoid_move_to_end = true, -- stay for direct end_key use
        keys = 'qwertyuiopzxcvbnmasdfghjkl',
        manual_position = true,
        highlight = 'Search',
        highlight_grey = 'Comment',
      },
    }
    -- If you want to automatically add `(` after selecting a function or method
    local cmp_autopairs = require 'nvim-autopairs.completion.cmp'
    local cmp = require 'cmp'
    cmp.event:on('confirm_done', cmp_autopairs.on_confirm_done())

    -- Smart Tab Mapping
    vim.keymap.set('i', '<Tab>', function()
      -- Hole die aktuelle Cursorposition (Zeile, Spalte)
      local col = vim.api.nvim_win_get_cursor(0)[2]
      -- Hole die aktuelle Zeile als String
      local line = vim.api.nvim_get_current_line()
      -- Extrahiere das nächste Zeichen rechts vom Cursor
      local next_char = line:sub(col + 1, col + 1)
      -- Definiere eine Liste von Zeichen, über die wir "springen" wollen
      local skip_chars = { ')', ']', '}', '"', "'", '`' }

      if vim.tbl_contains(skip_chars, next_char) then
        vim.api.nvim_feedkeys(vim.api.nvim_replace_termcodes('<Right>', true, true, true), 'n', false)
      else
        vim.api.nvim_feedkeys(vim.api.nvim_replace_termcodes('<Tab>', true, true, true), 'n', false)
      end
    end, { desc = 'Smart Tab für Autopairs', silent = true })
  end,
}
