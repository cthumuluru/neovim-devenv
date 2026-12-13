-- LSP setup for Neovim 0.11+.
--
-- How the pieces fit together:
--   * nvim-lspconfig ships default configs (cmd, filetypes, root markers) for
--     each server; we never call `require("lspconfig").X.setup` anymore.
--   * `vim.lsp.config(name, {...})` layers our overrides on top of those
--     defaults, and `vim.lsp.enable(name)` starts the server for matching
--     buffers.
--   * mason installs the server binaries and puts them on PATH. Its
--     auto-enable is turned off so that only the servers listed in `enabled`
--     start, even if mason has others installed.
--   * Keymaps are set once, in an LspAttach autocmd, for every server.

-- Servers that are installed and started.
local enabled = { "lua_ls", "gopls", "vtsls" }

-- Per-server overrides, merged over nvim-lspconfig's defaults. A server may
-- have an entry here without being enabled.
local overrides = {
  gopls = {
    settings = {
      gopls = {
        -- Keep gopls from indexing Bazel output trees (the CockroachDB repo
        -- symlinks multi-GB trees under _bazel/) and JS dependencies.
        -- Setting this replaces gopls's default, which is "-**/node_modules".
        directoryFilters = {
          "-**/node_modules",
          "-_bazel",
          "-bazel-bin",
          "-bazel-out",
          "-bazel-testlogs",
        },
      },
    },
  },
  lua_ls = {
    settings = {
      Lua = {
        runtime = { version = "LuaJIT" },
        diagnostics = { globals = { "vim" } },
        workspace = {
          library = { vim.env.VIMRUNTIME },
          checkThirdParty = false,
        },
      },
    },
  },
  -- TypeScript and JavaScript. Use the project's own TypeScript version, so
  -- errors match its `tsc`.
  vtsls = {
    settings = {
      vtsls = { autoUseWorkspaceTsdk = true },
    },
  },
  rust_analyzer = {
    settings = {
      ["rust-analyzer"] = {
        diagnostics = { enable = false },
      },
    },
  },
}

local function setup_diagnostics()
  local sev = vim.diagnostic.severity
  vim.diagnostic.config {
    -- Show the message at the end of the offending line.
    virtual_text = { spacing = 4, prefix = "\u{25cf}", source = "if_many" },
    signs = {
      text = {
        [sev.ERROR] = "\u{f057}",
        [sev.WARN] = "\u{f071}",
        [sev.HINT] = "\u{f06a}",
        [sev.INFO] = "\u{f05a}",
      },
    },
    -- With inline messages, updating while typing is noisy; refresh on
    -- leaving insert mode instead.
    update_in_insert = false,
    underline = true,
    severity_sort = true,
    float = {
      focusable = true,
      style = "minimal",
      border = "rounded",
      source = true,
      header = "",
      prefix = "",
    },
  }
end

local function on_attach(args)
  local bufnr = args.buf
  local function map(lhs, rhs, desc, extra)
    local opts = vim.tbl_extend("force", { buffer = bufnr, silent = true, desc = desc }, extra or {})
    vim.keymap.set("n", lhs, rhs, opts)
  end
  local border = { border = "rounded" }

  -- Navigation goes through the snacks picker: jumps directly when there is
  -- one result, shows a fuzzy list with preview when there are several.
  map("gD", function() Snacks.picker.lsp_declarations() end, "Go to declaration")
  map("gd", function() Snacks.picker.lsp_definitions() end, "Go to definition")
  map("gy", function() Snacks.picker.lsp_type_definitions() end, "Go to type definition")
  map("K", function() vim.lsp.buf.hover(border) end, "Hover")
  map("gI", function() Snacks.picker.lsp_implementations() end, "Go to implementation")
  -- nowait: Neovim 0.11 has global gr* defaults (grr, grn, ...); without it
  -- `gr` would wait for 'timeoutlen' before firing.
  map("gr", function() Snacks.picker.lsp_references() end, "References", { nowait = true })
  map("gl", vim.diagnostic.open_float, "Line diagnostics")
  map("gh", function() Snacks.picker.lsp_incoming_calls() end, "Incoming calls")
  map("gH", function() Snacks.picker.lsp_outgoing_calls() end, "Outgoing calls")
  map("<leader>lf", function()
    require("conform").format { async = true, lsp_format = "fallback" }
  end, "Format")
  map("<leader>li", "<cmd>checkhealth vim.lsp<cr>", "LSP info")
  map("<leader>lI", "<cmd>Mason<cr>", "Mason")
  map("<leader>la", vim.lsp.buf.code_action, "Code action")
  map("<leader>lj", function() vim.diagnostic.jump { count = 1, float = true } end, "Next diagnostic")
  map("<leader>lk", function() vim.diagnostic.jump { count = -1, float = true } end, "Prev diagnostic")
  map("<leader>lr", vim.lsp.buf.rename, "Rename")
  map("<leader>ls", function() vim.lsp.buf.signature_help(border) end, "Signature help")
  map("<leader>lq", vim.diagnostic.setloclist, "Diagnostics to loclist")
end

local function setup()
  setup_diagnostics()

  vim.api.nvim_create_autocmd("LspAttach", {
    group = vim.api.nvim_create_augroup("user_lsp_attach", { clear = true }),
    callback = on_attach,
  })

  -- Advertise blink.cmp's completion capabilities (snippets, etc.) to every
  -- server. Set here because blink itself only loads on InsertEnter, after
  -- servers have started.
  vim.lsp.config("*", {
    capabilities = require("blink.cmp").get_lsp_capabilities(),
  })
  for name, cfg in pairs(overrides) do
    vim.lsp.config(name, cfg)
  end

  require("mason-lspconfig").setup {
    ensure_installed = enabled,
    automatic_enable = false,
  }
  vim.lsp.enable(enabled)
end

return {
  "mason-org/mason-lspconfig.nvim",
  event = { "BufReadPre", "BufNewFile" },
  dependencies = {
    "mason-org/mason.nvim",
    "neovim/nvim-lspconfig",
    "saghen/blink.cmp",
  },
  config = setup,
}
