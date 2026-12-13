-- barbar.nvim: the row of open buffers across the top. Only settings that
-- differ from barbar's defaults are listed.
local keys = {
  { "<A-,>", "<cmd>BufferPrevious<CR>", desc = "Previous buffer" },
  { "<A-.>", "<cmd>BufferNext<CR>", desc = "Next buffer" },
  { "<A-<>", "<cmd>BufferMovePrevious<CR>", desc = "Move buffer left" },
  { "<A->>", "<cmd>BufferMoveNext<CR>", desc = "Move buffer right" },
  { "<A-0>", "<cmd>BufferLast<CR>", desc = "Last buffer" },
  { "<A-p>", "<cmd>BufferPin<CR>", desc = "Pin buffer" },
  { "<A-c>", "<cmd>BufferClose<CR>", desc = "Close buffer" },
}
for i = 1, 9 do
  table.insert(keys, { "<A-" .. i .. ">", "<cmd>BufferGoto " .. i .. "<CR>", desc = "Go to buffer " .. i })
end

return {
  "romgrk/barbar.nvim",
  -- Not a release tag: v1.9.1 breaks on Neovim 0.13, and the fix is only on
  -- master so far.
  branch = "master",
  version = false,
  event = "VeryLazy",
  dependencies = { "lewis6991/gitsigns.nvim", "nvim-tree/nvim-web-devicons" },
  init = function() vim.g.barbar_auto_setup = false end,
  keys = keys,
  opts = {
    clickable = false,
    icons = {
      button = "",
      diagnostics = {
        [vim.diagnostic.severity.ERROR] = { enabled = true, icon = "\u{f057}" },
      },
      gitsigns = {
        added = { enabled = true, icon = "+" },
        changed = { enabled = true, icon = "~" },
        deleted = { enabled = true, icon = "-" },
      },
      current = { buffer_index = true },
      inactive = { button = "×" },
      pinned = { button = "\u{f08d}", filename = true },
    },
    sidebar_filetypes = {
      Outline = { event = "BufWinLeave", text = "symbols-outline" },
    },
  },
}
