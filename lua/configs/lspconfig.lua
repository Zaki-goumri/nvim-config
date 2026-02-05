-- Load default configurations
local nvlsp = require("nvchad.configs.lspconfig")
local lspconfig = require("lspconfig")

local on_attach = function(client, bufnr)
  -- Call NvChad's default on_attach
  nvlsp.on_attach(client, bufnr)
  
  -- Add hover mapping
  vim.keymap.set('n', 'K', vim.lsp.buf.hover, { buffer = bufnr, desc = "LSP Hover" })
end

local capabilities = nvlsp.capabilities
local on_init = nvlsp.on_init

-- List of servers with default config
local servers = { 
  "html", "cssls", "ts_ls", "tailwindcss", "eslint", "pyright", "marksman"
}

-- Setup each server using lspconfig
for _, server in ipairs(servers) do
  lspconfig[server].setup({
    on_attach = on_attach,
    on_init = on_init,
    capabilities = capabilities,
  })
end
