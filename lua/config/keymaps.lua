-- Keymaps are automatically loaded on the VeryLazy event
-- Default keymaps that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/keymaps.lua
-- Add any additional keymaps here
--

local function set_keymap(mode, lhs, rhs, opts)
  opts = opts or { noremap = true, silent = true }
  vim.keymap.set(mode, lhs, rhs, opts)
end

set_keymap("n", "<C-a>", "ggVG") -- select all

set_keymap("t", "<C-k>", "<C-\\><C-N>") -- exit terminal mode and enter normal mode

-- Helper to run commands in Snacks.terminal at the bottom
-- local function run_in_bottom_term(cmd)
--   vim.cmd("write")
--   Snacks.terminal.open(cmd, {
--     win = {
--       position = "bottom",
--       height = 0.4, -- Adjust this to change how much screen it takes (40%)
--     },
--   })
-- end

-- Python Runner
-- run Python in a horizontal split terminal at the bottom
-- vim.keymap.set("n", "<leader>r", function()
--   -- save file
--   vim.cmd("write")
--   -- open new horizontal split and start terminal
--   vim.cmd("split")
--   vim.cmd("resize 12") -- optional: set height of bottom terminal
--   vim.cmd("terminal python3 " .. vim.fn.expand("%"))
-- end, { silent = true, desc = "Run Python in bottom terminal" })
-- Run current Python file in a Snacks terminal
-- Helper to run commands in ToggleTerm (direction set in plugin opts)
local function run_in_toggleterm(cmd)
  vim.cmd("write")
  -- The "1" refers to terminal ID 1
  require("toggleterm").exec(cmd, 1)
end

-- Python Runner
vim.keymap.set("n", "<leader>r", function()
  if vim.bo.filetype == "python" then
    local venv_python = "./env/bin/python3"
    local python_exec = vim.fn.filereadable(venv_python) == 1 and venv_python or "python3"
    run_in_toggleterm(python_exec .. " " .. vim.fn.expand("%"))
  else
    vim.notify("Not a Python file!", vim.log.levels.WARN)
  end
end, { desc = "Run Python (ToggleTerm)" })

-- C Runner
vim.keymap.set("n", "<leader>z", function()
  if vim.bo.filetype == "c" then
    local filename = vim.fn.expand("%:t:r")
    local outfile = filename .. ".out"
    local filepath = vim.fn.expand("%")
    run_in_toggleterm("gcc " .. filepath .. " -o " .. outfile .. " && ./" .. outfile)
  else
    vim.notify("Not a C file!", vim.log.levels.WARN)
  end
end, { desc = "Run C (ToggleTerm)" })

-- Java Runner
vim.keymap.set("n", "<leader>j", function()
  if vim.bo.filetype == "java" then
    local dirpath = vim.fn.expand("%:p:h")
    run_in_toggleterm("javac " .. dirpath .. "/Main.java && cd " .. dirpath .. " && java Main && cd -")
  else
    vim.notify("Not a Java file!", vim.log.levels.WARN)
  end
end, { desc = "Run Java (ToggleTerm)" })

local term = require("toggleterm")

-- ToggleTerm Stuff
-- Helper for specific language terminals
local function toggle_special_term(cmd, id)
  term.exec(cmd, id)
end

-- Register the group with Which-Key (Optional but recommended for the menu labels)
local wk = require("which-key")
wk.add({
  { "<leader>m", group = "My Terminals" },
})

-- Node
vim.keymap.set("n", "<leader>mn", function()
  toggle_special_term("node", 10)
end, { desc = "ToggleTerm Node" })

-- Python
vim.keymap.set("n", "<leader>mp", function()
  -- Using your logic to check for venv first
  local venv_python = "./env/bin/python3"
  local python_exec = vim.fn.filereadable(venv_python) == 1 and venv_python or "python3"
  toggle_special_term(python_exec, 11)
end, { desc = "ToggleTerm Python" })

-- Toggle term stuff
local Terminal = require("toggleterm.terminal").Terminal

local float_term = Terminal:new({ direction = "float" })
local horiz_term = Terminal:new({ direction = "horizontal" })
local vert_term = Terminal:new({ direction = "vertical" })

vim.keymap.set("n", "<leader>mf", function()
  float_term:toggle()
end, { desc = "ToggleTerm Float" })

vim.keymap.set("n", "<leader>mh", function()
  horiz_term:toggle()
end, { desc = "ToggleTerm Horizontal" })

vim.keymap.set("n", "<leader>mv", function()
  vert_term:toggle()
end, { desc = "ToggleTerm Vertical" })
