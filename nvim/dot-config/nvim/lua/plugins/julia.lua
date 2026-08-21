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
      -- inlay_hints.exclude isn't in LazyVim's opts_extend list, so this
      -- replaces (not merges with) the default { "vue" } -- keep it here too
      inlay_hints = {
        exclude = { "vue", "julia" },
      },
    },
  },
  {
    -- auto-inserts "end" after function/if/for/etc, VS Code-style.
    -- Note: does not work inside julia fences in .qmd files -- that's an
    -- upstream bug (github.com/RRethy/nvim-treesitter-endwise), not something
    -- fixable from config; see the drafted issue in the scratchpad.
    "RRethy/nvim-treesitter-endwise",
    dependencies = { "nvim-treesitter/nvim-treesitter" },
    -- the plugin wires itself up via its own FileType autocmd (registered
    -- inside init()), so it must be loaded *at* FileType -- lazy.nvim replays
    -- that event for the triggering buffer once loaded. event = "InsertEnter"
    -- would load too late: by then the buffer's FileType event already fired
    -- and gone, so the plugin's autocmd never attaches to it.
    event = "FileType",
  },
}
