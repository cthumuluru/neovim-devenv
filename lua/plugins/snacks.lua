-- snacks.nvim: one plugin providing the picker, dashboard, floating terminal,
-- notifications, indent guides, input/select prompts, word highlighting and
-- lazygit integration, and the file explorer. It replaces nvim-tree, telescope, dashboard-nvim, toggleterm,
-- project.nvim's picker and vim-illuminate.
--
-- Grep tip: everything after " -- " in the grep prompt is passed to ripgrep,
-- e.g. `TenantID -- -g *.go -g !*_test.go`.

local function pick(source, opts)
  return function() Snacks.picker[source](opts) end
end

return {
  "folke/snacks.nvim",
  -- Held at this release: main after it (seen in c3c86b1, 2026-12-11) calls an
  -- undefined `wrap` in picker/source/lsp, so gh/gH silently show nothing. Before
  -- moving to a newer version, check that gh and gH still work.
  tag = "v2.32.0",
  -- Must load before other plugins: it replaces vim.notify and vim.ui.*.
  priority = 1000,
  lazy = false,
  opts = {
    -- Disable heavy features (treesitter, LSP, ...) in very large files.
    bigfile = { enabled = true },
    -- Render the file before plugins load when opening `nvim somefile`.
    quickfile = { enabled = true },
    dashboard = {
      enabled = true,
      preset = {
        keys = {
          { icon = "\u{f002} ", key = "f", desc = "Find File", action = ":lua Snacks.picker.files()" },
          { icon = "\u{f15b} ", key = "n", desc = "New File", action = ":ene | startinsert" },
          { icon = "\u{f121} ", key = "g", desc = "Find Text", action = ":lua Snacks.picker.grep()" },
          { icon = "\u{f017} ", key = "r", desc = "Recent Files", action = ":lua Snacks.picker.recent()" },
          { icon = "\u{f07b} ", key = "p", desc = "Projects", action = ":lua Snacks.picker.projects()" },
          { icon = "\u{f013} ", key = "c", desc = "Config", action = ":lua Snacks.picker.files({ cwd = vim.fn.stdpath('config') })" },
          { icon = "\u{f1b2} ", key = "u", desc = "Update Plugins", action = ":Lazy update" },
          { icon = "\u{f0ad} ", key = "m", desc = "Mason", action = ":Mason" },
          { icon = "\u{f011} ", key = "q", desc = "Quit", action = ":qa" },
        },
      },
      sections = {
        { section = "header" },
        { section = "keys", gap = 1, padding = 1 },
        { icon = "\u{f017} ", title = "Recent Files", section = "recent_files", cwd = true, indent = 2, padding = 1 },
        { icon = "\u{f07b} ", title = "Projects", section = "projects", indent = 2, padding = 1 },
        { section = "startup" },
      },
    },
    explorer = { replace_netrw = true },
    indent = { enabled = true },
    input = { enabled = true },
    notifier = { enabled = true, timeout = 3000 },
    picker = {
      enabled = true,
      -- Use the picker for vim.ui.select (code actions, etc.).
      ui_select = true,
    },
    -- Highlight the current indentation scope; adds ii/ai text objects.
    scope = { enabled = true },
    terminal = { enabled = true },
    -- Highlight other references of the word under the cursor (LSP).
    words = { enabled = true },
    lazygit = { enabled = true },
    styles = {
      -- Ctrl-\ also hides a snacks terminal from inside it.
      terminal = { keys = { hide_terminal = { "<C-\\>", "hide", mode = "t", desc = "Hide terminal" } } },
    },
  },
  config = function(_, opts)
    require("snacks").setup(opts)

    -- Snacks closes each terminal's window in an ExitPre autocmd. When :qa is
    -- run from that window (including the :ClaudeCode float), Neovim sees
    -- that ExitPre closed the current window and silently aborts the quit,
    -- so the first :qa only hides the terminal. Drop that handler; Neovim
    -- kills terminal jobs on exit anyway. term.events is filtered too because
    -- snacks re-registers stored events each time the window is re-shown.
    local open = Snacks.terminal.open
    Snacks.terminal.open = function(...)
      local term = open(...)
      term.events = vim.tbl_filter(function(e) return e.event ~= "ExitPre" end, term.events or {})
      if term.augroup then
        pcall(vim.api.nvim_clear_autocmds, { event = "ExitPre", group = term.augroup })
      end
      return term
    end
  end,
  keys = {
    { "<leader>e", function() Snacks.explorer() end, desc = "File explorer" },
    -- Find
    { "<leader>ff", pick("files"), desc = "Find files" },
    { "<leader>fg", pick("grep"), desc = "Grep" },
    { "<leader>fw", pick("grep_word"), desc = "Grep word under cursor", mode = { "n", "x" } },
    { "<leader>fb", pick("buffers"), desc = "Buffers" },
    { "<leader>fh", pick("help"), desc = "Help pages" },
    { "<leader>fr", pick("recent"), desc = "Recent files" },
    { "<leader>fp", pick("projects"), desc = "Projects" },
    { "<leader>fk", pick("keymaps"), desc = "Keymaps" },
    { "<leader>fc", pick("command_history"), desc = "Command history" },
    { "<leader>fd", pick("diagnostics_buffer"), desc = "Diagnostics (buffer)" },
    { "<leader>fD", pick("diagnostics"), desc = "Diagnostics (all)" },
    { "<leader>fs", pick("lsp_symbols"), desc = "LSP symbols (buffer)" },
    { "<leader>fS", pick("lsp_workspace_symbols"), desc = "LSP symbols (workspace)" },
    { "<leader>f.", pick("resume"), desc = "Resume last picker" },
    -- Git
    { "<leader>gg", function() Snacks.lazygit() end, desc = "Lazygit" },
    { "<leader>gs", pick("git_status"), desc = "Git status" },
    { "<leader>gl", pick("git_log_file"), desc = "Git log (file)" },
    { "<leader>gB", function() Snacks.git.blame_line() end, desc = "Git blame line" },
    -- Misc
    -- Close buffers without closing their window or wrecking the split layout.
    { "<leader>bd", function() Snacks.bufdelete() end, desc = "Close buffer" },
    { "<leader>bo", function() Snacks.bufdelete.other() end, desc = "Close other buffers" },
    { "<leader>n", function() Snacks.notifier.show_history() end, desc = "Notification history" },
    { "]]", function() Snacks.words.jump(vim.v.count1) end, desc = "Next reference" },
    { "[[", function() Snacks.words.jump(-vim.v.count1) end, desc = "Prev reference" },
    -- Floating terminal; same key as the old toggleterm mapping.
    { "<C-\\>", function() Snacks.terminal.toggle(nil, { win = { position = "float" } }) end, desc = "Toggle terminal" },
  },
}
