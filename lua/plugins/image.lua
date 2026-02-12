return {
  {
    "3rd/image.nvim",
    lazy = false,
    build = false,
    opts = {
      backend = "kitty",
      processor = "magick_cli",
      integrations = {
        markdown = {
          enabled = true,

          resolve_image_path = function(document_path, image_path)
            -- 🔑 strip Obsidian size syntax: |700, |300x200, etc
            local clean_path = image_path:match("^[^|]+")

            -- absolute path → leave it alone
            if clean_path:match("^/") then
              return clean_path
            end

            -- project root
            local root = vim.fn.getcwd()

            -- images directory at project root
            local assets_dir = root .. "/999-Attachments"

            -- first try: assets/<image>
            local candidate = assets_dir .. "/" .. clean_path
            if vim.fn.filereadable(candidate) == 1 then
              return candidate
            end

            -- fallback: relative to markdown file
            local doc_dir = vim.fn.fnamemodify(document_path, ":h")
            return doc_dir .. "/" .. clean_path
          end,
        },
      },
    },
  },
}
