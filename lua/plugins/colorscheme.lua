return {
  -- Add your preferred colorscheme plugin here
  -- {
  --   "catppuccin/nvim",
  --   name = "catppuccin",
  --   priority = 1000, -- Ensure it loads first
  --   opts = {
  --     flavour = "mocha", -- latte, frappe, macchiato, mocha
  --   },
  -- },

  -- Configure LazyVim to load the colorscheme
  {
    "LazyVim/LazyVim",
    opts = {
      colorscheme = "retrobox",
    },
  },
}
