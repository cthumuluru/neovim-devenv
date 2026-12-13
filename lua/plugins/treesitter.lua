-- nvim-treesitter (`main` branch, the rewrite for Neovim 0.12+) only installs
-- parsers and queries. Neovim itself does the highlighting and folding; the
-- FileType autocmd below turns highlighting on. Folding is in config/settings.lua.

-- Add a language here and restart to install its parser.
local parsers = {
  "bash", "c", "cpp", "css", "diff", "dockerfile", "fish", "go", "gomod", "gosum", "html",
  "java", "javascript", "json", "lua", "make", "markdown", "markdown_inline", "proto",
  "python", "query", "regex", "rust", "sql", "toml", "tsx", "typescript", "vim", "vimdoc", "yaml",
}

-- Filetypes whose treesitter indentation is worse than the default.
local no_indent = { yaml = true }

local function install_missing()
  local ts = require("nvim-treesitter")
  local have = ts.get_installed("parsers")
  local missing = vim.tbl_filter(function(p) return not vim.list_contains(have, p) end, parsers)
  if #missing == 0 then
    return
  end
  if vim.fn.executable("tree-sitter") == 1 then
    ts.install(missing)
    return
  end
  -- Parsers are compiled with the tree-sitter CLI; get it from mason.
  local registry = require("mason-registry")
  registry.refresh(function()
    local pkg = registry.get_package("tree-sitter-cli")
    if pkg:is_installed() or pkg:is_installing() then
      return
    end
    pkg:install({}, vim.schedule_wrap(function(ok)
      if ok then
        ts.install(missing)
      else
        vim.notify("Could not install tree-sitter-cli; see :Mason", vim.log.levels.ERROR)
      end
    end))
  end)
end

return {
  {
    "nvim-treesitter/nvim-treesitter",
    branch = "main",
    lazy = false, -- the plugin does not support lazy loading
    build = ":TSUpdate",
    dependencies = { "mason-org/mason.nvim" }, -- puts the tree-sitter CLI on PATH
    config = function()
      vim.api.nvim_create_autocmd("FileType", {
        group = vim.api.nvim_create_augroup("user_treesitter", { clear = true }),
        callback = function(ev)
          -- Fails harmlessly when the filetype has no parser.
          if pcall(vim.treesitter.start, ev.buf) and not no_indent[ev.match] then
            vim.bo[ev.buf].indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"
          end
        end,
      })
      install_missing()
    end,
  },
  -- Rainbow-colored brackets, using treesitter. Works with no setup call.
  "HiPhish/rainbow-delimiters.nvim",
}
