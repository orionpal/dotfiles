-- Language servers (requires Neovim 0.11+ for vim.lsp.config / vim.lsp.enable).
-- Completion popups come from blink.cmp (see plugins.lua), which hooks into these.

-- Rust: install the server with `rustup component add rust-analyzer`.
vim.lsp.config("rust_analyzer", {
  cmd = { "rust-analyzer" },
  filetypes = { "rust" },
  root_markers = { "Cargo.toml" },
})
vim.lsp.enable("rust_analyzer")
