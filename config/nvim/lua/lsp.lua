-- Language servers (requires Neovim 0.11+ for vim.lsp.config / vim.lsp.enable).
-- Completion popups come from blink.cmp (see plugins.lua), which hooks into these.

-- Rust: install the server with `rustup component add rust-analyzer`.
vim.lsp.config("rust_analyzer", {
  cmd = { "rust-analyzer" },
  filetypes = { "rust" },
  root_markers = { "Cargo.toml" },
})
vim.lsp.enable("rust_analyzer")

-- Neovim 0.12+ reports LSP progress (e.g. rust-analyzer's check on save) to the
-- terminal as an OSC 9;4 progress bar. Terminals that don't understand it, like
-- kitty < 0.40 from apt, show it as a desktop notification ("4;1;0") instead.
vim.api.nvim_create_autocmd("UIEnter", {
  once = true,
  callback = function()
    pcall(vim.api.nvim_del_augroup_by_name, "nvim.progress")
  end,
})
