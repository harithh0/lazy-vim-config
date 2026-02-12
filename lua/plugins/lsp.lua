return {
  -- 1. ADD LANGUAGES VIA EXTRAS (The easiest way)
  -- This automatically sets up LSP, Treesitter, and Debuggers for these languages
  -- packaged language setups that bundle LSP + formatter + linter + treesitter + Mason installs + sane defaults, so you don’t have to wire everything manually
  -- { import = "lazyvim.plugins.extras.lang.typescript" },
  { import = "lazyvim.plugins.extras.lang.json" },
  -- { import = "lazyvim.plugins.extras.lang.python" }, -- Added python based on the reference

  -- 2. AUTOMATIC TOOL INSTALLATION
  -- This ensures the binaries are actually downloaded to your machine
  {
    "mason-org/mason.nvim",
    opts = {
      ensure_installed = {
        "stylua", -- Lua formatter
        -- "ruff", -- Python linter
        "pyright",
        "black",
        "isort",
        "clangd",
        "clang-format",
        "cpplint",
      },
    },
  },

  -- 3. MANUAL LSP SERVER CONFIGURATION
  -- Use this to add servers not covered by "Extras" or to customize settings
  {
    "neovim/nvim-lspconfig",
    opts = {
      -- @type lspconfig.options
      servers = {
        pyright = {
          settings = {
            python = {
              analysis = {
                autoSearchPaths = true,
                useLibraryCodeForTypes = true,
              },
            },
          },
        },
        clangd = {},

        -- Add any extra servers here
        -- Example: bashls = {},
      },
      -- You can customize how specific servers are set up here
      setup = {
        -- Example: override a server setup
        -- tsserver = function(_, opts) ... end,
      },
    },
  },

  -- 4. TREESITTER (Syntax Highlighting)
  -- Ensures these languages always have pretty syntax highlighting
  {
    "nvim-treesitter/nvim-treesitter",
    opts = function(_, opts)
      opts.auto_install = true
    end,
  },
}
