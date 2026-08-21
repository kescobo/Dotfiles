return {
  {
    "nvim-treesitter/nvim-treesitter",
    opts = {
      ensure_installed = { "julia" },
    },
  },
  {
    "neovim/nvim-lspconfig",
    opts = {
      -- jetls is configured/enabled directly in config/options.lua;
      -- prevent mason-lspconfig from also auto-enabling the unused julials
      servers = {
        julials = { enabled = false },
      },
    },
  },
}
