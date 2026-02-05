local plugins = {
  -- FLASH

{
  "folke/flash.nvim",
  event = "VeryLazy",
  opts = {
    modes = {
      search = {
        enabled = true,   
        highlight = { backdrop = false },
        jump = { history = true, register = true, nohlsearch = true },
      },
    },
  },
  keys = {
    { "s", mode = { "n", "x", "o" }, function() require("flash").jump() end, desc = "Flash" },
    { "S", mode = { "n", "x", "o" }, function() require("flash").treesitter() end, desc = "Flash Treesitter" },
    { "r", mode = { "o" }, function() require("flash").remote() end, desc = "Remote Flash" },
    { "R", mode = { "o", "x" }, function() require("flash").treesitter_search() end, desc = "Treesitter Search" },
    { "<c-s>", mode = { "c" }, function() require("flash").toggle() end, desc = "Toggle Flash Search" },
  },
},
  -- LSP
  {
    "neovim/nvim-lspconfig",
    config = function()
      require "plugins.configs.lspconfig"
      require "custom.configs.lspconfig"
    end,
  },

  -- 99.nvim
  {
    "ThePrimeagen/99",
    config = function()
      local _99 = require("99")
      local cwd = vim.uv.cwd()
      local basename = vim.fs.basename(cwd)

      _99.setup({
        logger = {
          level = _99.DEBUG,
          path = "/tmp/" .. basename .. ".99.debug",
          print_on_error = true,
        },
        completion = {
          custom_rules = { "scratch/custom_rules/" },
          source = "cmp",
        },
        md_files = { "AGENT.md" },
      })

      vim.keymap.set("n", "<leader>9f", _99.fill_in_function)
      vim.keymap.set("v", "<leader>9v", _99.visual)
      vim.keymap.set("v", "<leader>9s", _99.stop_all_requests)
      vim.keymap.set("n", "<leader>9fd", _99.fill_in_function)
    end,
  },

  -- FILETREE
  {
    "nvim-tree/nvim-tree.lua",
    opts = {
      filters = { dotfiles = false, git_ignored = false },
    },
  },

  -- MARKDOWN PREVIEW
  {
    "iamcco/markdown-preview.nvim",
    cmd = { "MarkdownPreviewToggle", "MarkdownPreview", "MarkdownPreviewStop" },
    build = "cd app && yarn install",
    init = function()
      vim.g.mkdp_filetypes = { "markdown" }
    end,
    ft = { "markdown" },
  },

  -- IMAGE.NVIM
  {
    "3rd/image.nvim",
    build = false,
    opts = { processor = "magick_cli" },
  },

  -- CORD
  {
    "vyfor/cord.nvim",
    build = ":Cord update",
    event = "VeryLazy",
    config = function()
      require("cord").setup({
        editor = { tooltip = "Better than VSCode!" },
        assets = {},
      })
    end,
  },

  -- RENDER MARKDOWN
  {
    "MeanderingProgrammer/render-markdown.nvim",
    ft = { "markdown" },
    dependencies = { "nvim-treesitter/nvim-treesitter", "nvim-mini/mini.nvim" },
    opts = {},
  },

  -- DRESSING
  { "stevearc/dressing.nvim", event = "VeryLazy" },

  -- TMUX NAVIGATOR
  { "christoomey/vim-tmux-navigator", lazy = false },

  -- MASON
  {
    "williamboman/mason.nvim",
    opts = {
      ensure_installed = {
        "html-lsp",
        "css-lsp",
        "typescript-language-server",
        "eslint-lsp",
        "clangd",
        "prisma-language-server",
        "jdtls",
        "dockerfile-language-server",
        "pyright",
        "tailwindcss-language-server",
        "emmet-ls",
        "prettierd",
        "stylua",
        "lemminx",
      },
    },
  },

  -- TS AUTOTAG
  {
    "windwp/nvim-ts-autotag",
    ft = { "javascript", "typescript", "html", "javascriptreact", "typescriptreact", "jsx", "tsx" },
    config = function()
      require("nvim-ts-autotag").setup {}
    end,
  },

  -- SURROUND
  { "tpope/vim-surround", lazy = false },

  -- CLOSETAG
  { "alvan/vim-closetag", lazy = false },

  -- COLORIZER
  {
    "norcalli/nvim-colorizer.lua",
    ft = { "javascript", "typescript", "html", "javascriptreact", "typescriptreact", "dart", "css", "scss", "jsx", "tsx" },
    config = function()
      require("colorizer").setup({
        "css", "scss", "javascript", "typescript", "javascriptreact",
        "typescriptreact", "dart", "html", "jsx", "tsx",
      }, {
        mode = "background",
        RRGGBBAA = true,
        rgb_fn = true,
        hsl_fn = true,
        css = true,
        css_fn = true,
        dart = { rgb_0x = true },
      })
    end,
  },

  -- TAILWIND CMP COLORIZER
  {
    "roobert/tailwindcss-colorizer-cmp.nvim",
    ft = { "html", "css", "javascript", "typescript", "javascriptreact", "typescriptreact", "vue", "svelte", "rust" },
    config = function()
      require("tailwindcss-colorizer-cmp").setup { color_square_width = 2 }
    end,
  },

  -- COPILOT
  { "github/copilot.vim", lazy = false },

  -- CONFORM
  {
    "stevearc/conform.nvim",
    config = function()
      require("conform").setup({
        formatters_by_ft = {
          lua = { "stylua" },
          dart = { "dartformat" },
        },
        formatters = {
          dartformat = {
            command = "dart",
            args = function()
              return { "format", vim.api.nvim_buf_get_name(0) }
            end,
            stdin = false,
          },
        },
      })
    end,
  },

  -- NULL-LS
  {
    "jose-elias-alvarez/null-ls.nvim",
    dependencies = { "nvim-lua/plenary.nvim" },
    config = function()
      local null_ls = require("null-ls")
      null_ls.setup({
        debug = true,
        sources = { null_ls.builtins.formatting.stylua, null_ls.builtins.formatting.prettierd },
        on_attach = function(client)
          if client.name == "null-ls" then
            client.server_capabilities.documentFormattingProvider = true
            client.server_capabilities.documentRangeFormattingProvider = true
          else
            client.server_capabilities.documentFormattingProvider = false
            client.server_capabilities.documentRangeFormattingProvider = false
          end
        end,
      })
    end,
  },

  -- PRISMA
  { "prisma/vim-prisma", ft = { "prisma" } },

  -- COPILOT CHAT
  {
    "CopilotC-Nvim/CopilotChat.nvim",
    lazy = false,
    dependencies = { "github/copilot.vim" },
    ft = { "markdown", "vimwiki", "text", "dart" },
    config = function()
      require("CopilotChat").setup()
    end,
  },

  -- TODO COMMENTS
  { "folke/todo-comments.nvim", lazy = false, dependencies = { "nvim-lua/plenary.nvim" }, opts = {} },

  -- TROUBLE
  {
    "folke/trouble.nvim",
    opts = {},
    cmd = "Trouble",
    keys = {
      { "<leader>xx", "<cmd>Trouble diagnostics toggle<cr>", desc = "Diagnostics (Trouble)" },
      { "<leader>xX", "<cmd>Trouble diagnostics toggle filter.buf=0<cr>", desc = "Buffer Diagnostics (Trouble)" },
      { "<leader>cs", "<cmd>Trouble symbols toggle focus=false<cr>", desc = "Symbols (Trouble)" },
      { "<leader>cl", "<cmd>Trouble lsp toggle focus=false win.position=right<cr>", desc = "LSP Definitions / references" },
      { "<leader>fr", "<cmd>Trouble loclist toggle<cr>", desc = "Location List (Trouble)" },
      { "<leader>xQ", "<cmd>Trouble qflist toggle<cr>", desc = "Quickfix List (Trouble)" },
    },
  },
}

return plugins
