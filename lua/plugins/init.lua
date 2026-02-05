return {
  -- Existing plugins
  {
    "stevearc/conform.nvim",
    event = { 'BufReadPre', 'BufNewFile' },
    config = function()
      require("conform").setup(require "configs.conform")
    end,
  },
  {
    "neovim/nvim-lspconfig",
    config = function()
      require "configs.lspconfig"
    end,
  },
  {
    "Djancyp/better-comments.nvim"
  },
  {
    "lewis6991/gitsigns.nvim",
    event = { "BufReadPre", "BufNewFile" },
    config = function()
      require("gitsigns").setup({
        signs = {
          add          = { text = '│' },
          change       = { text = '│' },
          delete       = { text = '_' },
          topdelete    = { text = '‾' },
          changedelete = { text = '~' },
          untracked    = { text = '┆' },
        },
        current_line_blame = true,
        current_line_blame_opts = {
          virt_text = true,
          virt_text_pos = 'eol',
          delay = 500,
        },
        current_line_blame_formatter = '<author>, <author_time:%Y-%m-%d> - <summary>',
      })
    end,
  },

  -- =========================================
  -- PHASE 1: ESSENTIAL PRODUCTIVITY PLUGINS
  -- =========================================

  -- 1. Which Key - Shows keybinding hints
  {
    "folke/which-key.nvim",
    keys = { "<leader>", "<c-w>", '"', "'", "`", "c", "v", "g" },
    config = function()
      require("which-key").setup()
    end,
  },
  -- USAGE: Press <leader> and wait 500ms - you'll see all available keybindings

  -- 2. Auto Pairs - Auto close brackets, quotes
  {
    "windwp/nvim-autopairs",
    event = "InsertEnter",
    config = function()
      require("nvim-autopairs").setup({})
    end,
  },
  -- USAGE: Type ( and it auto-closes with ). Same for {}, [], "", '', ``

  -- 3. Auto Tag - Auto close HTML/JSX tags
  {
    "windwp/nvim-ts-autotag",
    ft = { "html", "javascript", "javascriptreact", "typescriptreact", "xml" },
    config = function()
      require("nvim-ts-autotag").setup()
    end,
  },
  -- USAGE: Type <div> and it auto-closes with </div>

  -- 3.5. TS Context Commentstring - Smart comments for JSX/TSX
  {
    "JoosepAlviste/nvim-ts-context-commentstring",
    event = { "BufReadPre", "BufNewFile" },
    config = function()
      require('ts_context_commentstring').setup {
        enable_autocmd = false,
      }
    end,
  },

  -- 4. Comment - Smart commenting
  {
    "numToStr/Comment.nvim",
    keys = { "gcc", "gbc", "gc", "gb" },
    config = function()
      require("Comment").setup({
        pre_hook = require('ts_context_commentstring.integrations.comment_nvim').create_pre_hook(),
      })
    end,
  },
  -- USAGE: 
  --   gcc - toggle line comment
  --   gbc - toggle block comment
  --   gc in visual mode - comment selection
  --   gcap - comment a paragraph

  -- 5. Todo Comments - Highlight TODO, FIXME, etc
  {
    "folke/todo-comments.nvim",
    event = { "BufReadPre", "BufNewFile" },
    dependencies = { "nvim-lua/plenary.nvim" },
    config = function()
      require("todo-comments").setup()
    end,
  },
  -- USAGE:
  --   Write TODO: something in code and it highlights
  --   :TodoTelescope - search all todos
  --   Supports: TODO, HACK, WARN, PERF, NOTE, FIX

  -- 6. Trouble - Better diagnostics list
  {
    "folke/trouble.nvim",
    cmd = { "Trouble" },
    keys = {
      { "<leader>xx", "<cmd>Trouble diagnostics toggle<cr>", desc = "Diagnostics (Trouble)" },
      { "<leader>xX", "<cmd>Trouble diagnostics toggle filter.buf=0<cr>", desc = "Buffer Diagnostics (Trouble)" },
      { "<leader>xs", "<cmd>Trouble symbols toggle focus=false<cr>", desc = "Symbols (Trouble)" },
      { "<leader>xl", "<cmd>Trouble lsp toggle focus=false win.position=right<cr>", desc = "LSP Definitions / references / ... (Trouble)" },
      { "<leader>xL", "<cmd>Trouble loclist toggle<cr>", desc = "Location List (Trouble)" },
      { "<leader>xQ", "<cmd>Trouble qflist toggle<cr>", desc = "Quickfix List (Trouble)" },
    },
    config = function()
      require("trouble").setup()
    end,
  },
  -- USAGE:
  --   <leader>xx - Show all diagnostics
  --   <leader>xw - Show workspace diagnostics
  --   <leader>xd - Show document diagnostics
  --   <leader>xl - Show location list
  --   <leader>xq - Show quickfix list

  -- 7. Indent Blankline - Show indent guides
  {
    "lukas-reineke/indent-blankline.nvim",
    event = { "BufReadPre", "BufNewFile" },
    main = "ibl",
    config = function()
      require("ibl").setup()
    end,
  },
  -- USAGE: Automatically shows indent lines in code

  -- 8. LazyGit - Git UI
  {
    "kdheepak/lazygit.nvim",
    cmd = "LazyGit",
    keys = {
      { "<leader>gg", "<cmd>LazyGit<cr>", desc = "LazyGit" }
    },
  },
  -- USAGE:
  --   <leader>gg - Open LazyGit UI
  --   Navigate with hjkl, stage with space, commit with c, push with P

  -- 9. Harpoon - Quick file navigation
  {
    "ThePrimeagen/harpoon",
    branch = "harpoon2",
    dependencies = { "nvim-lua/plenary.nvim" },
    keys = {
      { "<leader>a", function() require("harpoon"):list():add() end, desc = "Harpoon Add File" },
      { "<C-e>", function() local harpoon = require("harpoon") harpoon.ui:toggle_quick_menu(harpoon:list()) end, desc = "Harpoon Menu" },
      { "<C-h>", function() require("harpoon"):list():select(1) end, desc = "Harpoon File 1" },
      { "<leader>1", function() require("harpoon"):list():select(1) end, desc = "Harpoon File 1" },
      { "<leader>2", function() require("harpoon"):list():select(2) end, desc = "Harpoon File 2" },
      { "<leader>3", function() require("harpoon"):list():select(3) end, desc = "Harpoon File 3" },
      { "<leader>4", function() require("harpoon"):list():select(4) end, desc = "Harpoon File 4" },
    },
    config = function()
      require("harpoon").setup()
    end,
  },
  -- USAGE:
  --   <leader>a - Add current file to harpoon
  --   <C-e> - Toggle harpoon menu
  --   <leader>1-4 - Jump to harpoon file 1-4

  -- 10. Spectre - Find and Replace in project
  {
    "nvim-pack/nvim-spectre",
    cmd = "Spectre",
    keys = {
      { "<leader>S", function() require("spectre").toggle() end, desc = "Toggle Spectre" },
      { "<leader>sw", function() require("spectre").open_visual({select_word=true}) end, desc = "Search current word" },
      { "<leader>sp", function() require("spectre").open_file_search({select_word=true}) end, desc = "Search in current file" },
    },
    config = function()
      require("spectre").setup()
    end,
  },
  -- USAGE:
  --   <leader>S - Open find and replace UI
  --   <leader>sw - Search current word
  --   Type search term, replacement, then press <leader>R to replace all

  -- 11. Leap - Jump to any location quickly
  {
    "ggandor/leap.nvim",
    keys = { "s", "S" },
    config = function()
      require("leap").create_default_mappings()
    end,
  },
  -- USAGE:
  --   s{char}{char} - leap forward to {char}{char}
  --   S{char}{char} - leap backward to {char}{char}
  --   Example: sab jumps to next occurrence of "ab"

  -- 12. Zen Mode - Distraction free writing
  {
    "folke/zen-mode.nvim",
    cmd = "ZenMode",
    keys = {
      { "<leader>z", "<cmd>ZenMode<cr>", desc = "Toggle Zen Mode" }
    },
    config = function()
      require("zen-mode").setup()
    end,
  },
  -- USAGE:
  --   <leader>z - Toggle zen mode (centers code, hides sidebars)

  -- =========================================
  -- ADDITIONAL PLUGINS
  -- =========================================

  -- 13. Vim Fugitive - Full Git integration
  {
    "tpope/vim-fugitive",
    cmd = { "Git", "G", "Gdiffsplit", "Gvdiffsplit", "Gwrite", "Gread" },
    keys = {
      { "<leader>gs", "<cmd>Git<cr>", desc = "Git Status" },
      { "<leader>gd", "<cmd>Gdiffsplit<cr>", desc = "Git Diff" },
      { "<leader>gw", "<cmd>Gwrite<cr>", desc = "Git Write (stage)" },
      { "<leader>gr", "<cmd>Gread<cr>", desc = "Git Read (checkout)" },
    },
  },
  -- USAGE:
  --   <leader>gs - Git status (interactive)
  --     Inside: s=stage file, u=unstage, cc=commit, ca=commit amend
  --   <leader>gd - Git diff in split view
  --   :Git commit - Commit with message
  --   :Git push - Push changes
  --   :Git pull - Pull changes
  --   :Git blame - Show git blame

  -- 14. DiffView - Advanced diff viewer
  {
    "sindrets/diffview.nvim",
    dependencies = { "nvim-lua/plenary.nvim" },
    cmd = { "DiffviewOpen", "DiffviewClose", "DiffviewFileHistory" },
    keys = {
      { "<leader>dv", "<cmd>DiffviewOpen<cr>", desc = "Open Diffview" },
      { "<leader>dh", "<cmd>DiffviewFileHistory %<cr>", desc = "File History" },
      { "<leader>dc", "<cmd>DiffviewClose<cr>", desc = "Close Diffview" },
    },
    config = function()
      require("diffview").setup()
    end,
  },
  -- USAGE:
  --   <leader>dv - See all changes in project (like git diff but beautiful)
  --   <leader>dh - See file history with diffs
  --   Inside diffview: 
  --     ]c / [c - Navigate changes
  --     q - Quit
  --     <Tab> - Toggle between files

  -- 15. TypeScript Tools - Better TypeScript/JavaScript
  {
    "pmizio/typescript-tools.nvim",
    ft = { "typescript", "typescriptreact", "javascript", "javascriptreact" },
    dependencies = { "nvim-lua/plenary.nvim", "neovim/nvim-lspconfig" },
    config = function()
      require("typescript-tools").setup({
        settings = {
          separate_diagnostic_server = true,
          publish_diagnostic_on = "insert_leave",
          expose_as_code_action = "all",
          tsserver_file_preferences = {
            includeInlayParameterNameHints = "all",
            includeInlayFunctionParameterTypeHints = true,
            includeInlayVariableTypeHints = true,
            includeInlayPropertyDeclarationTypeHints = true,
          },
        },
      })
    end,
  },
  -- USAGE:
  --   Automatic in TS/JS files - provides better completions and diagnostics
  --   :TSToolsOrganizeImports - Organize imports
  --   :TSToolsAddMissingImports - Add missing imports automatically
  --   :TSToolsRemoveUnusedImports - Remove unused imports
  --   :TSToolsFixAll - Fix all issues
  --   :TSToolsRenameFile - Rename file and update imports
  --   :TSToolsGoToSourceDefinition - Go to source definition

  -- 16. Wakatime - Track coding time
  {
    "wakatime/vim-wakatime",
    event = "VeryLazy",
  },
  -- USAGE:
  --   1. Sign up at wakatime.com
  --   2. First time you open nvim, it will ask for API key
  --   3. Paste your API key from wakatime.com/settings/api-key
  --   4. Automatic tracking starts
  --   5. View stats at wakatime.com/dashboard
  --   Shows: time per project, language, file, daily/weekly stats

  -- 17. Discord Presence - Show what you're coding on Discord
  {
    "andweeb/presence.nvim",
    event = "VeryLazy",
    config = function()
      require("presence").setup({
        auto_update = true,
        neovim_image_text = "The One True Text Editor",
        main_image = "neovim",
        client_id = "793271441293967371",
        log_level = nil,
        debounce_timeout = 10,
        enable_line_number = false,
        blacklist = {},
        buttons = true,
        show_time = true,

        -- Rich Presence text options
        editing_text = "Editing %s",
        file_explorer_text = "Browsing %s",
        git_commit_text = "Committing changes",
        plugin_manager_text = "Managing plugins",
        reading_text = "Reading %s",
        workspace_text = "Working on %s",
        line_number_text = "Line %s out of %s",

        -- Custom file assets (logos)
        file_assets = {
          -- NestJS files - try different asset names
          ["module.ts"] = { "NestJS Module", "nest" },
          ["controller.ts"] = { "NestJS Controller", "nest" },
          ["service.ts"] = { "NestJS Service", "nest" },
          ["guard.ts"] = { "NestJS Guard", "nest" },
          ["middleware.ts"] = { "NestJS Middleware", "nest" },
          ["interceptor.ts"] = { "NestJS Interceptor", "nest" },
          ["decorator.ts"] = { "NestJS Decorator", "nest" },
          ["dto.ts"] = { "NestJS DTO", "typescript" },
          ["entity.ts"] = { "NestJS Entity", "typescript" },
          ["nest-cli.json"] = { "NestJS", "nest" },
          
          -- Other popular frameworks
          ["next.config.js"] = { "Next.js Config", "nextjs" },
          ["next.config.ts"] = { "Next.js Config", "nextjs" },
          ["nuxt.config.js"] = { "Nuxt.js Config", "nuxtjs" },
          ["vite.config.js"] = { "Vite Config", "vite" },
          ["vite.config.ts"] = { "Vite Config", "vite" },
          
          -- React/Vue
          [".tsx"] = { "React TypeScript", "react_ts" },
          [".jsx"] = { "React", "react" },
          [".vue"] = { "Vue", "vue" },
          
          -- Other common files
          ["docker-compose.yml"] = { "Docker Compose", "docker" },
          ["Dockerfile"] = { "Docker", "docker" },
          [".env"] = { "Environment", "text" },
        },
      })
    end,
  },
  -- USAGE:
  --   Automatic! Just have Discord running
  --   Shows on Discord:
  --     - What file you're editing (e.g., "Editing user.service.ts")
  --     - NestJS logo for NestJS files
  --     - What project you're working on
  --     - Time elapsed
  --     - Programming language
  --   
  --   Custom logos work for:
  --     - *.module.ts, *.controller.ts, *.service.ts = NestJS logo
  --     - *.tsx, *.jsx = React logo
  --     - *.vue = Vue logo
  --     - docker-compose.yml, Dockerfile = Docker logo
  --   
  --   Privacy options:
  --     Add to blacklist: blacklist = {"secret-project"}
  --     Disable line numbers: enable_line_number = false
  --   
  --   Commands:
  --     :PresenceToggle - Toggle presence on/off
  --     :PresenceUpdate - Force update

}

