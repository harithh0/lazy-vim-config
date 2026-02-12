return {
  {
    "akinsho/toggleterm.nvim",
    version = "*",
    opts = {
      -- size can be a number or function which is passed the current terminal
      size = 20,
      -- This is the shortcut to toggle the terminal manually
      open_mapping = [[<c-\>]],
      hide_numbers = true,
      shade_terminals = true,
      shading_factor = 2,
      start_in_insert = true,
      insert_mappings = true,
      persist_size = true,
      direction = "horizontal", -- This makes it open at the bottom
      close_on_exit = true,
      shell = vim.o.shell,
      float_opts = {
        border = "curved",
        winblend = 0,
      },
    },
  },
}
