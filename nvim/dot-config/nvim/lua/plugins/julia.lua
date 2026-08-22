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
    -- auto-inserts "end" after function/if/for/etc, VS Code-style; also works
    -- inside injected code (e.g. a julia fence in a quarto file).
    -- Using a fork with two fixes for upstream bugs that otherwise break the
    -- injected-language case entirely (confirmed working end-to-end):
    -- 1. is_supported() only recognized an injections-query capture literally
    --    named "language", not nvim-treesitter's actual "injection.language".
    -- 2. endwise() looked up the node via vim.treesitter.get_node({lang=...}),
    --    which discards the buffer's cached parser and reparses the *entire*
    --    buffer as the injected language when it differs from the buffer's
    --    own -- nonsense for anything but top-level. Fixed to use the already
    --    -resolved injected LanguageTree's node_for_range() instead.
    "kescobo/nvim-treesitter-endwise",
    dependencies = { "nvim-treesitter/nvim-treesitter" },
    -- the plugin wires itself up via its own FileType autocmd (registered
    -- inside init()), so it must be loaded *at* FileType -- lazy.nvim replays
    -- that event for the triggering buffer once loaded. event = "InsertEnter"
    -- would load too late: by then the buffer's FileType event already fired
    -- and gone, so the plugin's autocmd never attaches to it.
    event = "FileType",
  },
}
