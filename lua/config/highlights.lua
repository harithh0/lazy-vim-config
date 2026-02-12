local set = vim.api.nvim_set_hl

-- Bold
set(0, "@markup.strong", {
  fg = "#ff8700", -- warm gold
  bold = true,
})

-- Italic
set(0, "@markup.emphasis", {
  fg = "#a6d189",
  italic = true,
})

-- Inline code
set(0, "@markup.raw.inline", {
  fg = "#e78284",
  bg = "#2a2a2a",
})

-- Headings
set(0, "@markup.heading", {
  fg = "#8caaee",
  bold = true,
})

-- Links
set(0, "@markup.link.label", {
  fg = "#ca9ee6",
  underline = true,
})

-- Wiki links ([[Note]])
set(0, "@markup.link", {
  fg = "#99d1db",
  underline = true,
})

-- ==highlight==
set(0, "@markup.highlight", {
  bg = "#3a3a00",
  fg = "#f9e2af",
})
