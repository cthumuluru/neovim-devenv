return {
  "folke/which-key.nvim",
  event = "VeryLazy",
  opts = {
    preset = "modern",
    -- Group labels shown in the popup when you press <leader>.
    spec = {
      { "<leader>a", group = "claude" },
      { "<leader>b", group = "buffer" },
      { "<leader>c", group = "claude" },
      { "<leader>f", group = "find" },
      { "<leader>g", group = "git" },
      { "<leader>l", group = "lsp" },
    },
  },
  keys = {
    {
      "<leader>?",
      function ()
        require("which-key").show({ global = false })
      end,
      desc = "Buffer Local Keymaps (which-key)",
    },
  },
}
