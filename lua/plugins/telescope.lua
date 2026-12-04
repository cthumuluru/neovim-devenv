-- TODO(chandrat) add LSP picker later
--
-- ripgrep and fd are external binaries that telescope shells out to (install
-- them with `brew install ripgrep fd`); they are not neovim plugins.
return {
  "nvim-telescope/telescope.nvim",
  dependencies = {
    "nvim-lua/plenary.nvim",
    "nvim-treesitter/nvim-treesitter",
    "nvim-tree/nvim-web-devicons",
    -- Native fzf sorter; much faster than the Lua sorter on large repos.
    { "nvim-telescope/telescope-fzf-native.nvim", build = "make" },
    -- Pinned to 1.x so updates never pull in breaking changes. For major
    -- updates, this must be adjusted manually.
    { "nvim-telescope/telescope-live-grep-args.nvim", version = "^1.0.0" },
  },
  config = function()
    local telescope = require("telescope")
    telescope.setup {
      defaults = {
        file_ignore_patterns = {
          ".git/.*",
          "%.class",
        },
      },
      pickers = {
        find_files = { theme = "dropdown" },
        live_grep = { theme = "dropdown" },
        buffers = { theme = "dropdown" },
      },
    }
    telescope.load_extension("fzf")
    telescope.load_extension("live_grep_args")
  end,
}
