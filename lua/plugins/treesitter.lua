local function setup()
  require("nvim-treesitter.configs").setup({
    -- vim and regex are used by noice to highlight the cmdline popup.
    ensure_installed = { "lua", "c", "cpp", "java", "go", "bash", "python", "markdown", "markdown_inline", "vim", "regex" },
    sync_install = false,
    highlight = {
      enable = true,
      disable = { "css", "vimdoc" },
      additional_vim_regex_highlighting = true,
    },
    indent = {
      enable = true,
      disable = { "yaml" },
    },
  })
end

return {
  {
    "nvim-treesitter/nvim-treesitter",
    -- `master` is the stable API used here (nvim-treesitter.configs). The
    -- `main` branch is an incompatible rewrite; moving to it needs a config
    -- rewrite, so stay on master explicitly. Do not pin a tag: old tags break
    -- on newer Neovim releases (v0.9.2 errors on Neovim 0.11).
    branch = "master",
    build = ":TSUpdate",
    lazy = false,
    config = setup,
  },
  -- Rainbow-colored brackets, using treesitter. Works with no setup call.
  -- Commenting (gc/gcc) is built into Neovim 0.10+ and picks the right
  -- comment syntax for embedded languages through treesitter, so neither
  -- Comment.nvim nor nvim-ts-context-commentstring is needed.
  {
    "HiPhish/rainbow-delimiters.nvim",
    dependencies = { "nvim-treesitter/nvim-treesitter" },
  },
}
