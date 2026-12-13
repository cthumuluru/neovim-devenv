-- coder/claudecode.nvim: Claude Code IDE integration. Neovim runs the same
-- WebSocket server the VS Code/JetBrains extensions use, so Claude sees the
-- current file and selection, can open files, and shows proposed edits as
-- native diffs (accept with <leader>aa, reject with <leader>ad).
--
-- It loads at startup so the server is always running: `claude` started in
-- another terminal can connect to this Neovim with /ide.
return {
  "coder/claudecode.nvim",
  event = "VeryLazy",
  dependencies = { "folke/snacks.nvim" },
  opts = {
    -- Move the cursor to Claude after sending. Its window floats over the code, so
    -- otherwise your prompt would be typed into the file behind it.
    focus_after_send = true,
    terminal = {
      provider = "snacks",
      snacks_win_opts = {
        position = "float",
        width = 0.8,
        height = 0.8,
        border = "rounded",
      },
    },
  },
  keys = {
    { "<leader>cc", "<cmd>ClaudeCode<cr>", desc = "Toggle Claude" },
    { "<leader>ac", "<cmd>ClaudeCode<cr>", desc = "Toggle Claude" },
    { "<leader>af", "<cmd>ClaudeCodeFocus<cr>", desc = "Focus Claude" },
    { "<leader>ar", "<cmd>ClaudeCode --resume<cr>", desc = "Resume Claude session" },
    { "<leader>aC", "<cmd>ClaudeCode --continue<cr>", desc = "Continue last Claude session" },
    { "<leader>am", "<cmd>ClaudeCodeSelectModel<cr>", desc = "Select Claude model" },
    { "<leader>ab", "<cmd>ClaudeCodeAdd %<cr>", desc = "Add buffer to Claude context" },
    { "<leader>as", "<cmd>ClaudeCodeSend<cr>", mode = "v", desc = "Send selection to Claude" },
    { "<leader>as", "<cmd>ClaudeCodeTreeAdd<cr>", desc = "Add file to Claude context", ft = { "snacks_picker_list" } },
    { "<leader>aa", "<cmd>ClaudeCodeDiffAccept<cr>", desc = "Accept Claude diff" },
    { "<leader>ad", "<cmd>ClaudeCodeDiffDeny<cr>", desc = "Reject Claude diff" },
  },
}
