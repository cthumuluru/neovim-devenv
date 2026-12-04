-- noice.nvim: floating command line and search prompt, message history
-- (:Noice), and markdown-rendered LSP hover docs.
return {
  "folke/noice.nvim",
  event = "VeryLazy",
  dependencies = { "MunifTanjim/nui.nvim" },
  opts = {
    lsp = {
      -- Render LSP docs with treesitter markdown highlighting.
      override = {
        ["vim.lsp.util.convert_input_to_markdown_lines"] = true,
        ["vim.lsp.util.stylize_markdown"] = true,
      },
      -- blink.cmp already shows signature help while typing.
      signature = { enabled = false },
    },
    presets = {
      bottom_search = true,         -- `/` and `?` stay at the bottom
      command_palette = true,       -- `:` cmdline and popupmenu together, centered
      long_message_to_split = true, -- long messages open in a split
      lsp_doc_border = true,        -- border around hover docs
    },
  },
}
