return {
  {
    "folke/tokyonight.nvim",
    priority = 1000,
    lazy = false,
    config = function()
      vim.cmd.colorscheme("tokyonight")
    end,
  },
  {
    "saghen/blink.cmp",
    version = "1.*", -- release tag ships a prebuilt binary, no Rust build step
    opts = {
      keymap = { preset = "super-tab" }, -- Tab accepts the highlighted suggestion
    },
  },
}
