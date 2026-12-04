-- blink.cmp: completion. Replaces nvim-cmp and its eight source plugins
-- (lsp, buffer, path, cmdline, luasnip, nvim_lua, signature help, lspkind).
-- The keymaps below reproduce the old nvim-cmp ones.
return {
  "saghen/blink.cmp",
  -- Release tags ship a prebuilt Rust fuzzy matcher; no build step needed.
  version = "1.*",
  event = { "InsertEnter", "CmdlineEnter" },
  dependencies = {
    { "L3MON4D3/LuaSnip", version = "v2.*" },
  },
  opts = {
    snippets = { preset = "luasnip" },
    keymap = {
      preset = "none",
      ["<C-Space>"] = { "show", "show_documentation", "hide_documentation" },
      ["<C-e>"] = { "hide", "fallback" },
      ["<CR>"] = { "accept", "fallback" },
      ["<C-y>"] = { "select_and_accept" },
      ["<Tab>"] = { "select_next", "snippet_forward", "fallback" },
      ["<S-Tab>"] = { "select_prev", "snippet_backward", "fallback" },
      -- "fallback" hands the key to the LuaSnip insert-mode mappings in
      -- config/keymaps.lua when the menu is closed.
      ["<C-j>"] = { "select_next", "fallback" },
      ["<C-k>"] = { "select_prev", "fallback" },
      ["<C-b>"] = { "scroll_documentation_up", "fallback" },
      ["<C-f>"] = { "scroll_documentation_down", "fallback" },
    },
    appearance = { nerd_font_variant = "mono" },
    completion = {
      -- Preselect the first item so <CR> accepts it, as before.
      list = { selection = { preselect = true, auto_insert = false } },
      menu = {
        border = "rounded",
        draw = { treesitter = { "lsp" } },
      },
      documentation = {
        auto_show = true,
        auto_show_delay_ms = 200,
        window = { border = "rounded" },
      },
    },
    signature = { enabled = true, window = { border = "rounded" } },
    sources = {
      default = { "lsp", "path", "snippets", "buffer" },
    },
    fuzzy = { implementation = "prefer_rust_with_warning" },
  },
}
