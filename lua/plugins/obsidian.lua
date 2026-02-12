return {
  {
    "epwalsh/obsidian.nvim",
    enabled = false,
    version = "*",
    lazy = false, -- 🔴 REQUIRED
    dependencies = {
      "nvim-lua/plenary.nvim",
    },
    config = function()
      require("obsidian").setup({
        workspaces = {
          {
            name = "main",
            path = vim.fn.expand("/home/harith/MEGA/MEGA/Obsidian/MainVault"),
          },
        },

        -- You do NOT have nvim-cmp installed
        completion = {
          nvim_cmp = false,
        },

        ui = {
          enable = false,
        },
        -- disable automatic frontmatter
        note_frontmatter = false,
      })
    end,
  },
}
