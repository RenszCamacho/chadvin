-- Cargar defaults de NvChad: vim.lsp.config global, lua_ls, diagnostic_config
require("nvchad.configs.lspconfig").defaults()

local nvlsp = require("nvchad.configs.lspconfig")

-- Servidores extra usando la API nueva (vim.lsp.config + vim.lsp.enable)
-- No usar require('lspconfig')[server].setup — está deprecated en nvim 0.11+
local servers = {
  "html",
  "cssls",
  "ts_ls",
  "emmet_ls",
  "eslint",
  "tailwindcss",
}

for _, name in ipairs(servers) do
  vim.lsp.config(name, {
    on_attach = nvlsp.on_attach,
    capabilities = nvlsp.capabilities,
    on_init = nvlsp.on_init,
  })
  vim.lsp.enable(name, true)
end