-- One Dark, matching the Ghostty and Zed themes. To try another, run
-- `:lua Snacks.picker.colorschemes()`, then change it here and in
-- config/lazy.lua.
return {
  "olimorris/onedarkpro.nvim",
  lazy = false,
  priority = 1000, -- before anything that reads highlight groups
  config = function()
    require("onedarkpro").setup({
      styles = { comments = "italic" },
      options = { cursorline = true },
    })
    vim.cmd.colorscheme("onedark")
  end,
}
