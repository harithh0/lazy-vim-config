return {
  {
    "MeanderingProgrammer/render-markdown.nvim",
    -- enabled = false,
    -- load on Markdown files
    ft = { "markdown" },
    dependencies = {
      "nvim-treesitter/nvim-treesitter",
      "nvim-mini/mini.nvim", -- preferred icon provider
      -- or if you use standalone icons:
      -- "nvim-tree/nvim-web-devicons",
    },
    opts = {
      -- optional settings here
      enabled = true,
      -- e.g., turn on images inline only when cursor on them:
      -- only_render_image_at_cursor = true,
    },
  },
}
