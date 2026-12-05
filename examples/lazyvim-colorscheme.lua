-- Copy to ~/.config/nvim/lua/plugins/colorscheme.lua
-- Replace YOUR_GITHUB_USER with the account you pushed this repo to.
return {
  {
    "malick-tammal/chroma.nvim",
    lazy = false,
    priority = 1000,
    dependencies = {
      -- Loaded first so chroma can find lua/themes/synthwave-2077.lua
      "YOUR_GITHUB_USER/synthwave-2077.nvim",
    },
    opts = {
      theme = "synthwave-2077",
      -- chroma remembers the last theme you picked and prefers it at startup;
      -- turn this off so LazyVim always starts on Synthwave '2077.
      persist = false,
    },
    config = function(_, opts)
      -- setup() applies `opts.theme` on its own
      require("chroma").setup(opts)
    end,
  },

  {
    "LazyVim/LazyVim",
    opts = {
      -- Don't use `colorscheme = "ch-synthwave-2077"` here: that shim calls
      -- chroma.apply(), which runs require("lualine").refresh(). This early in
      -- startup that makes lazy.nvim load lualine before Snacks is ready, and
      -- LazyVim's lualine config fails. Loading chroma is enough, because its
      -- setup() applies the theme without touching lualine.
      colorscheme = function()
        require("chroma")
      end,
    },
  },
}
