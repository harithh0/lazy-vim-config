-- to show markdown headers in symbols "TOC"
return {
  {
    "stevearc/aerial.nvim",
    ft = { "markdown" }, -- 👈 ONLY markdown
    dependencies = {
      "nvim-treesitter/nvim-treesitter",
      "nvim-tree/nvim-web-devicons",
    },
    opts = {
      backends = { "markdown", "treesitter" },
      filter_kind = { "Heading" }, -- 👈 ONLY headings
      layout = {
        min_width = 28,
      },
      show_guides = true,
    },
    keys = {
      { "<leader>o", "<cmd>AerialToggle<cr>", desc = "Markdown TOC" },
    },
  },
}
