local function setup()
  require('gitsigns').setup {
    -- Highlight groups (GitSignsAdd, GitSignsAddNr, GitSignsAddLn, ...) are
    -- derived from the sign name, so only the text is configured here.
    signs = {
      add = { text = "\u{f457} " },
      change = { text = "\u{f459} " },
      delete = { text = "\u{f458} " },
      topdelete = { text = "\u{f1141} " },
      changedelete = { text = "\u{f0377} " },
    },
    signcolumn = true,  -- Toggle with `:Gitsigns toggle_signs`
    numhl      = false, -- Toggle with `:Gitsigns toggle_numhl`
    linehl     = false, -- Toggle with `:Gitsigns toggle_linehl`
    word_diff  = false, -- Toggle with `:Gitsigns toggle_word_diff`
    watch_gitdir = {
      follow_files = true
    },
    attach_to_untracked = true,
    current_line_blame = false, -- Toggle with `:Gitsigns toggle_current_line_blame`
    current_line_blame_opts = {
      virt_text = true,
      virt_text_pos = 'eol', -- 'eol' | 'overlay' | 'right_align'
      delay = 1000,
      ignore_whitespace = false,
      virt_text_priority = 100,
    },
    current_line_blame_formatter = '<author>, <author_time:%Y-%m-%d> - <summary>',
    sign_priority = 6,
    update_debounce = 100,
    status_formatter = nil, -- Use default
    max_file_length = 40000, -- Disable if file is longer than this (in lines)
    preview_config = {
      -- Options passed to nvim_open_win
      border = 'single',
      style = 'minimal',
      relative = 'cursor',
      row = 0,
      col = 1
    },
  }
end

return {
  "lewis6991/gitsigns.nvim",
  config = setup,
}
