-- Bootstrap lazy.nvim
local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"
if not vim.uv.fs_stat(lazypath) then
  local out = vim.fn.system({
    "git",
    "clone",
    "--filter=blob:none",
    "https://github.com/folke/lazy.nvim.git",
    "--branch=stable", -- latest stable release
    lazypath,
  })
  if vim.v.shell_error ~= 0 then
    error("Could not clone lazy.nvim:\n" .. out)
  end
end
vim.opt.rtp:prepend(lazypath)

require("lazy").setup("plugins", {
  -- No plugin here needs luarocks; disabling it avoids a checkhealth error
  -- about the missing luarocks/hererocks toolchain.
  rocks = { enabled = false },
  install = { colorscheme = { "onedark", "habamax" } },
  change_detection = { notify = false },
  performance = {
    rtp = {
      -- Built-in plugins this config never uses.
      disabled_plugins = { "gzip", "netrwPlugin", "tarPlugin", "tohtml", "zipPlugin" },
    },
  },
})
