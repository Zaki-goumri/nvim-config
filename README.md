# 🚀 Zaki's Neovim Configuration

A powerful, feature-rich Neovim configuration built for **full-stack development** with focus on TypeScript, JavaScript, NestJS, React, and Backend technologies.

Built on top of **NvChad v2.5** with extensive customizations and productivity plugins.

---

## ✨ Features

### 🎯 Core Functionality
- **Format on Save** - Automatic code formatting with Prettier, Black, Stylua
- **LSP Support** - TypeScript, JavaScript, Python, Go, Java, PHP, HTML, CSS, and more
- **Git Integration** - Gitsigns, Fugitive, DiffView for complete Git workflow
- **Smart Code Navigation** - Harpoon for quick file switching, Leap for jumping anywhere
- **Advanced Search** - Spectre for project-wide find & replace

### 🛠️ Development Tools
- **TypeScript Tools** - Enhanced TS/JS support with auto-imports, organize imports, type hints
- **Auto Pairs & Tags** - Smart bracket/quote pairing and HTML tag auto-closing
- **Smart Comments** - Context-aware commenting with Comment.nvim
- **Todo Highlights** - Highlight TODO, FIXME, HACK, etc. in your code
- **Trouble** - Beautiful diagnostics and error list

### 🎨 UI & Productivity
- **Which-Key** - Interactive keybinding hints
- **Zen Mode** - Distraction-free coding
- **Indent Guides** - Visual indentation lines
- **Gitsigns** - Inline Git blame and hunk preview
- **Discord Presence** - Show what you're coding on Discord
- **Wakatime** - Track your coding time and stats

### 🔧 Language Support
- TypeScript/JavaScript (ts_ls, typescript-tools)
- Python (pyright)
- Go (gopls)
- HTML/CSS (html-lsp, cssls)
- Tailwind CSS
- NestJS (with TypeScript support)
- Docker
- Markdown
- And many more via Mason

---

## 📦 Installation

### Requirements
- **Neovim** >= 0.11.0
- **Git**
- **Node.js** (for TypeScript LSP)
- **Python** (for Python LSP)
- **ripgrep** (for Telescope fuzzy finding)
- **fd** (optional, for faster file finding)

### Quick Install

```bash
# Backup your existing config (if any)
mv ~/.config/nvim ~/.config/nvim.backup

# Clone this repository
git clone https://github.com/Zaki-goumri/nvim-config.git ~/.config/nvim

# Start Neovim
nvim
```

On first launch, Lazy.nvim will automatically install all plugins. Wait for it to complete.

### Install Language Servers

```bash
# Open Neovim
nvim

# Run Mason installer
:MasonInstall typescript-language-server eslint-lsp prettier pyright gopls html-lsp css-lsp tailwindcss-language-server emmet-ls stylua black isort
```

Or install them individually as needed via `:Mason`

---

## ⌨️ Key Mappings

### General
- `<Space>` - Leader key
- `jk` - Exit insert mode
- `<C-s>` - Save file
- `<C-d>` / `<C-u>` - Scroll down/up (centered)

### Window Management
- `<leader>|` - Vertical split
- `<leader>-` - Horizontal split
- `<C-w>` - Close window/buffer
- `<C-h/j/k/l>` - Navigate between windows (Tmux compatible)

### LSP
- `K` - Hover documentation
- `gd` - Go to definition
- `<leader>ca` - Code actions
- `<leader>l` - Format file
- `<space>r` - Show diagnostics

### File Navigation
- `<leader><leader>` - Find files (Telescope)
- `<leader><leader>g` - Live grep
- `<leader>a` - Add file to Harpoon
- `<C-e>` - Toggle Harpoon menu
- `<leader>1-4` - Jump to Harpoon file 1-4
- `-` - Open Oil (file explorer as buffer)

### Git
- `<leader>gs` - Git status (Fugitive)
- `<leader>gd` - Git diff
- `<leader>dv` - DiffView (all changes)
- `<leader>dh` - File history
- `<leader>hs` - Stage hunk
- `<leader>hp` - Preview hunk
- `]c` / `[c]` - Next/previous hunk

### Search & Replace
- `<leader>S` - Open Spectre (find & replace)
- `<leader>sw` - Search current word
- `s{char}{char}` - Leap forward
- `S{char}{char}` - Leap backward

### Comments
- `gcc` - Toggle line comment
- `gbc` - Toggle block comment
- `gc` - Comment selection (visual mode)

### Diagnostics
- `<leader>xx` - Toggle Trouble (all diagnostics)
- `<leader>xw` - Workspace diagnostics
- `<leader>xd` - Document diagnostics

### Other
- `<leader>z` - Toggle Zen mode
- `<leader>gg` - Open LazyGit (if installed)
- `:TSToolsOrganizeImports` - Organize TS imports
- `:TSToolsFixAll` - Fix all TS issues

---

## 📁 Structure

```
~/.config/nvim/
├── init.lua                    # Main entry point
├── lazy-lock.json             # Plugin version lock file
├── lua/
│   ├── chadrc.lua            # NvChad configuration
│   ├── options.lua           # Neovim options
│   ├── mappings.lua          # Custom keybindings
│   ├── configs/
│   │   ├── conform.lua       # Formatter configuration
│   │   ├── lspconfig.lua     # LSP server setup
│   │   └── lazy.lua          # Lazy.nvim config
│   └── plugins/
│       └── init.lua          # Plugin specifications
└── README.md
```

---

## 🔌 Plugins

### Core Plugins
- **NvChad** - Base configuration framework
- **Lazy.nvim** - Plugin manager
- **nvim-lspconfig** - LSP configuration
- **mason.nvim** - LSP/DAP/Linter installer
- **conform.nvim** - Formatter

### Productivity
- **which-key.nvim** - Keybinding hints
- **harpoon** - Quick file navigation
- **leap.nvim** - Jump to any location
- **nvim-spectre** - Find and replace
- **zen-mode.nvim** - Distraction-free writing

### Git
- **gitsigns.nvim** - Git decorations and blame
- **vim-fugitive** - Full Git integration
- **diffview.nvim** - Advanced diff viewer

### Code Quality
- **Comment.nvim** - Smart commenting
- **nvim-autopairs** - Auto close pairs
- **nvim-ts-autotag** - Auto close HTML tags
- **todo-comments.nvim** - Highlight TODOs
- **trouble.nvim** - Pretty diagnostics
- **indent-blankline.nvim** - Indent guides

### Language Support
- **typescript-tools.nvim** - Enhanced TypeScript/JavaScript
- **nvim-ts-context-commentstring** - Context-aware comments

### UI
- **better-comments.nvim** - Enhanced comment highlighting

### Tracking & Integration
- **vim-wakatime** - Time tracking
- **presence.nvim** - Discord Rich Presence

---

## 🎨 Customization

### Change Theme
Edit `lua/chadrc.lua`:
```lua
M.base46 = {
  theme = "onedark", -- Change to your preferred theme
  transparency = true,
}
```

### Add More LSP Servers
Edit `lua/configs/lspconfig.lua` and add to the servers list:
```lua
local servers = { 
  "html", "cssls", "ts_ls", "pyright", "gopls",
  "your_new_server_here" -- Add here
}
```

Then install via Mason: `:MasonInstall your_new_server_here`

### Disable Plugins
Comment out plugins in `lua/plugins/init.lua`

---

## 🆘 Troubleshooting

### LSP not working
1. Check if LSP server is installed: `:Mason`
2. Check LSP status: `:LspInfo`
3. Restart LSP: `:LspRestart`

### Format on save not working
1. Check if formatter is installed: `:Mason`
2. Check conform setup: `:checkhealth conform`
3. Manually format: `<leader>l`

### Plugins not loading
1. Sync plugins: `:Lazy sync`
2. Check for errors: `:Lazy check`
3. Clean and reinstall: `:Lazy clean` then `:Lazy sync`

---

## 📝 Credits

- Built on top of [NvChad](https://nvchad.com)
- Inspired by the Neovim community
- Configuration by [Zaki Goumri](https://github.com/Zaki-goumri)

---

## 📄 License

MIT License - Feel free to use and modify!

---

## 🤝 Contributing

Feel free to open issues or submit pull requests if you have suggestions or improvements!

---

**Happy Coding! 🚀**

