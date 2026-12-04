-- conform.nvim: formatting. Go files are formatted on save; other filetypes
-- only on <leader>lf (falls back to the LSP formatter).
--
-- Inside the CockroachDB repo Go files go through crlfmt, the repo's own
-- formatter (100-column code, 80-column comments, import grouping); elsewhere
-- they go through gofmt.

-- Reports whether `dir` is inside a checkout of CockroachDB, by checking the
-- module path in the nearest go.mod. Results are cached per go.mod path.
local cockroach_cache = {}
local function in_cockroach(dir)
  local gomod = vim.fs.find("go.mod", { upward = true, path = dir })[1]
  if not gomod then
    return false
  end
  if cockroach_cache[gomod] == nil then
    local first = vim.fn.readfile(gomod, "", 1)[1] or ""
    cockroach_cache[gomod] = first == "module github.com/cockroachdb/cockroach"
  end
  return cockroach_cache[gomod]
end

return {
  "stevearc/conform.nvim",
  event = "BufWritePre",
  cmd = "ConformInfo",
  opts = {
    formatters_by_ft = {
      go = { "crlfmt", "gofmt", stop_after_first = true },
    },
    formatters = {
      crlfmt = {
        command = "crlfmt",
        args = { "-w", "-tab", "2", "$FILENAME" },
        -- crlfmt rewrites a file in place; conform hands it a temp copy of
        -- the buffer and reads the result back.
        stdin = false,
        condition = function(_, ctx)
          return in_cockroach(ctx.dirname)
        end,
      },
    },
    format_on_save = function(bufnr)
      if vim.bo[bufnr].filetype ~= "go" then
        return nil
      end
      return { timeout_ms = 3000, lsp_format = "fallback" }
    end,
  },
}
