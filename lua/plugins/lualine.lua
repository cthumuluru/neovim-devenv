-- Statusline: one global line across all splits, "bubble" separators.
local function setup()
  require("lualine").setup {
    options = {
      icons_enabled = true,
      theme = "auto",
      globalstatus = true,
      component_separators = { left = "\u{e0b5}", right = "\u{e0b7}" },
      section_separators = { left = "\u{e0b4}", right = "\u{e0b6}" },
      disabled_filetypes = { statusline = { "snacks_dashboard" } },
    },
    sections = {
      lualine_a = { { "mode", separator = { left = "\u{e0b6}" }, right_padding = 2 } },
      lualine_b = { "branch", "diff" },
      lualine_c = {
        "diagnostics",
        { "filename", path = 1 }, -- path relative to cwd
      },
      lualine_x = {
        -- "recording @q" while recording a macro ('showmode' is off).
        {
          function() return "recording @" .. vim.fn.reg_recording() end,
          cond = function() return vim.fn.reg_recording() ~= "" end,
        },
        -- Claude Code connection indicator.
        {
          function() return "\u{f0e7} Claude" end,
          cond = function()
            local cc = package.loaded["claudecode"]
            return cc and cc.is_claude_connected and cc.is_claude_connected()
          end,
        },
        "lsp_status",
        "filetype",
      },
      lualine_y = { "progress" },
      lualine_z = { { "location", separator = { right = "\u{e0b4}" }, left_padding = 2 } },
    },
    inactive_sections = {
      lualine_c = { "filename" },
      lualine_x = { "location" },
    },
    extensions = { "lazy", "mason", "quickfix", "man" },
  }
end

return {
  "nvim-lualine/lualine.nvim",
  event = "VeryLazy",
  dependencies = { "nvim-tree/nvim-web-devicons" },
  config = setup,
}
