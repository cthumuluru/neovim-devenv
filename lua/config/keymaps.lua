-- General keymaps. Plugin keymaps live with their plugin in lua/plugins/.
local function map(mode, lhs, rhs, desc, opts)
  opts = vim.tbl_extend("force", { silent = true, desc = desc }, opts or {})
  vim.keymap.set(mode, lhs, rhs, opts)
end

map("", "<Space>", "<Nop>")

-- Window navigation
for key, where in pairs { h = "left", j = "lower", k = "upper", l = "right" } do
  local lhs = "<C-" .. key .. ">"
  map("n", lhs, "<C-w>" .. key, "Go to " .. where .. " window")
  -- In a floating terminal (Claude, lazygit) there is no neighbouring window,
  -- so the key goes to the program: Claude uses Ctrl-J for a newline.
  map("t", lhs, function()
    if vim.api.nvim_win_get_config(0).relative ~= "" then
      return lhs
    end
    return "<C-\\><C-n><C-w>" .. key
  end, "Go to " .. where .. " window", { expr = true })
end

-- Resize with arrows
map("n", "<S-Up>", "<cmd>resize +5<CR>", "Taller window")
map("n", "<S-Down>", "<cmd>resize -5<CR>", "Shorter window")
map("n", "<S-Left>", "<cmd>vertical resize -5<CR>", "Narrower window")
map("n", "<S-Right>", "<cmd>vertical resize +5<CR>", "Wider window")

-- Buffers
map("n", "<S-l>", "<cmd>bnext<CR>", "Next buffer")
map("n", "<S-h>", "<cmd>bprevious<CR>", "Previous buffer")

-- Press jk or kj fast to leave insert mode
map("i", "jk", "<Esc>", "Leave insert mode")
map("i", "kj", "<Esc>", "Leave insert mode")

-- Move lines up and down
map("n", "<A-j>", "<cmd>m .+1<CR>==", "Move line down")
map("n", "<A-k>", "<cmd>m .-2<CR>==", "Move line up")
for _, key in ipairs { "J", "<A-j>" } do
  map("x", key, ":m '>+1<CR>gv=gv", "Move selection down")
end
for _, key in ipairs { "K", "<A-k>" } do
  map("x", key, ":m '<-2<CR>gv=gv", "Move selection up")
end

-- These use "x" (visual only), not "v": "v" includes select mode, where they
-- would swallow characters typed over a snippet placeholder.
map("x", "<", "<gv^", "Unindent, keep selection")
map("x", ">", ">gv^", "Indent, keep selection")
map("x", "p", '"_dP', "Paste without overwriting the register")
