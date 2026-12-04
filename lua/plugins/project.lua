return {
  "ahmedkhalf/project.nvim",
  config = function()
    require("project_nvim").setup {
      -- Root detection by markers (.git, go.mod, ...) only. The "lsp" method
      -- calls vim.lsp.buf_get_clients(), which is deprecated in Neovim 0.11
      -- and slated for removal. This plugin is unmaintained; if it breaks,
      -- the maintained fork is DrKJeff16/project.nvim (different API).
      detection_methods = { "pattern" },
      sync_root_with_cwd = true,
      respect_buf_cwd = true,
      update_focused_file = {
        enable = true,
        update_root = true
      },
    }

    -- Telescope integration
    local status_ok, telescope = pcall(require, "telescope")
    if not status_ok then
      return
    end
    telescope.load_extension('projects')

  end
}
