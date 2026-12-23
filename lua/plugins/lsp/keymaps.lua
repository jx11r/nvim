local M = {}

M.setup = function(bufnr)
  local function map(mode, lhs, rhs, desc)
    vim.keymap.set(mode, lhs, rhs, { buffer = bufnr, desc = desc })
  end
  -- diagnostics
  map("n", "gl", vim.diagnostic.open_float, "Show line diagnostic")

  -- lsp
  map("i", "<C-k>", vim.lsp.buf.signature_help, "Signature help")
  map("n", "K", vim.lsp.buf.hover, "Hover documentation")

  -- actions
  map({ "n", "x" }, "<leader>ca", vim.lsp.buf.code_action, "Code action")
  map("n", "<leader>cr", vim.lsp.buf.rename, "Rename symbol")
end

return M
