require("nvchad.configs.lspconfig").defaults()
local schemastore = require("schemastore")

local servers = {
  "html",
  "cssls",
  "ts_ls",
  "svelte",
  "tailwindcss",
  "rust_analyzer",
  "dockerls",
  "pyright",
  "json-lsp"
}

vim.lsp.config("json-lsp", {
  cmd = { "vscode-json-language-server", "--stdio" },
  filetypes = { "json", "jsonc" },
  root_markers = { ".git" },

  settings = {
    json = {
      validate = { enable = true },
      schemas = schemastore.json.schemas(),
    },
  },
})

vim.lsp.enable(servers)

-- read :h vim.lsp.config for changing options of lsp servers 
