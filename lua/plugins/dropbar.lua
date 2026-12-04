-- dropbar.nvim: breadcrumbs in the winbar (path › type › function). Each
-- crumb is clickable; <leader>; opens a picker over them.
return {
  "Bekaboo/dropbar.nvim",
  -- Load at startup; with only `keys`, lazy.nvim would defer loading (and the
  -- winbar) until one of the keys is pressed.
  lazy = false,
  opts = {},
  keys = {
    { "<leader>;", function() require("dropbar.api").pick() end, desc = "Pick breadcrumb" },
    { "[;", function() require("dropbar.api").goto_context_start() end, desc = "Start of current context" },
    { "];", function() require("dropbar.api").select_next_context() end, desc = "Select next context" },
  },
}
