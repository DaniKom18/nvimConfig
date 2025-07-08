return {
  'echasnovski/mini.statusline',
  version = false,
  config = function()
    local statusline = require 'mini.statusline'

    -- ============================================================================
    -- 🎨 Highlight-Gruppen
    -- ============================================================================
    local palette = require 'rose-pine.palette'

    -- Git Diff Farben (für die Statusline, nicht SignColumn!)
    vim.api.nvim_set_hl(0, 'MyGitDiffAdd', { fg = '#a6e3a1', bg = palette.overlay })
    vim.api.nvim_set_hl(0, 'MyGitDiffChange', { fg = '#f9e2af', bg = palette.overlay })
    vim.api.nvim_set_hl(0, 'MyGitDiffDelete', { fg = '#f38ba8', bg = palette.overlay })

    -- Diagnostic Farben (für Statusline + Zeichen)
    vim.api.nvim_set_hl(0, 'DiagnosticError', { fg = '#f38ba8', bg = palette.overlay })
    vim.api.nvim_set_hl(0, 'DiagnosticWarn', { fg = '#f9e2af', bg = palette.overlay })
    vim.api.nvim_set_hl(0, 'DiagnosticInfo', { fg = '#89dceb', bg = palette.overlay })
    vim.api.nvim_set_hl(0, 'DiagnosticHint', { fg = '#f9e2af', bg = palette.overlay })

    vim.api.nvim_set_hl(0, 'MiniStatuslineDevinfo', { fg = palette.iris, bg = palette.overlay })
    vim.api.nvim_set_hl(0, 'MiniStatuslineFilename', { fg = palette.iris, bg = palette.overlay })
    vim.api.nvim_set_hl(0, 'MiniStatuslineFileinfo', { fg = palette.iris, bg = palette.overlay })

    -- ============================================================================
    -- 🔧 Konfiguration: Zeichen für Diagnostics (mit Farb-Highlight)
    -- ============================================================================

    local my_signs = {
      ERROR = '%#DiagnosticError#%#MiniStatuslineDevinfo#',
      WARN = '%#DiagnosticWarn#%#MiniStatuslineDevinfo#',
      INFO = '%#DiagnosticInfo#%#MiniStatuslineDevinfo#',
      HINT = '%#DiagnosticHint#%#MiniStatuslineDevinfo#',
    }

    -- ============================================================================
    -- 🔁 Hilfsfunktionen
    -- ============================================================================

    --- Zeigt Git-Diff-Status aus gitsigns.nvim in der Statusline an (z. B. "+3 ~1 -1").
    --- Nutzt eigene Farbgruppen, damit Zeichen in der Datei selbst nicht betroffen sind.
    --- Gibt `''` zurück, wenn keine Änderungen vorliegen.
    local function custom_diff()
      local gitsigns = vim.b.gitsigns_status_dict
      if not gitsigns then
        return ''
      end

      local added = gitsigns.added or 0
      local changed = gitsigns.changed or 0
      local removed = gitsigns.removed or 0

      local parts = {}

      if added > 0 then
        table.insert(parts, '%#MyGitDiffAdd#+' .. added)
      end
      if changed > 0 then
        table.insert(parts, '%#MyGitDiffChange#' .. changed)
      end
      if removed > 0 then
        table.insert(parts, '%#MyGitDiffDelete#-' .. removed)
      end

      if #parts == 0 then
        return ''
      end

      return '| ' .. table.concat(parts, ' ') .. '%#MiniStatuslineDevinfo#' -- Reset HL
    end

    -- Eigene Statusline-Inhalte
    local my_active_content = function()
      local mode, mode_hl = statusline.section_mode { trunc_width = 120 }
      local git = statusline.section_git { trunc_width = 40 }
      local diff = custom_diff()
      local diagnostics = statusline.section_diagnostics {
        trunc_width = 75,
        signs = my_signs,
        icon = '|',
      }
      local filename = statusline.section_filename { trunc_width = 140 }
      local fileinfo = statusline.section_fileinfo { trunc_width = 120 }
      local location = statusline.section_location { trunc_width = 75 }
      local search = statusline.section_searchcount { trunc_width = 75 }

      return statusline.combine_groups {
        { hl = mode_hl, strings = { mode } },
        { hl = 'MiniStatuslineDevinfo', strings = { git, diff, diagnostics } },
        '%<',
        { hl = 'MiniStatuslineFilename', strings = { filename } },
        '%=',
        { hl = 'MiniStatuslineFileinfo', strings = { fileinfo } },
        { hl = mode_hl, strings = { search, location } },
      }
    end

    statusline.setup {
      use_icons = vim.g.have_nerd_font,
      content = {
        active = my_active_content,
      },
    }

    -- Anpassung: Cursor-Location als LINE:COLUMN
    statusline.section_location = function()
      return '%2l:%-2v'
    end
  end,
}
