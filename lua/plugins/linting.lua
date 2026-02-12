return {
  {
    "mfussenegger/nvim-lint",
    opts = {
      linters_by_ft = {
        c = { "cpplint" },
        cpp = { "cpplint" },

        -- python = { "ruff" },
      },

      -- Customizing linter arguments
      linters = {
        cpplint = {
          args = {
            "--filter=-legal/copyright,-whitespace/blank_line, -whitespace/end_of_line",
            "$FILENAME",
          },
        },
      },
      lint_on_events = { "BufWritePost", "BufReadPost" },
    },
  },
}
