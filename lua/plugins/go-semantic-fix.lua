-- Override LazyVim's gopls semantic-tokens workaround.
-- The upstream extra (lazyvim/plugins/extras/lang/go.lua) indexes
-- client.config.capabilities.textDocument.semanticTokens unconditionally,
-- which is nil on Neovim 0.12 and throws on opening Go files.
-- This replaces that setup function with a nil-guarded version.
return {
  {
    "neovim/nvim-lspconfig",
    opts = {
      setup = {
        gopls = function(_, _)
          Snacks.util.lsp.on({ name = "gopls" }, function(_, client)
            if client.server_capabilities.semanticTokensProvider then
              return
            end
            local caps = client.config.capabilities
            local semantic = caps and caps.textDocument and caps.textDocument.semanticTokens
            if not semantic then
              return -- the guard missing upstream
            end
            client.server_capabilities.semanticTokensProvider = {
              full = true,
              range = true,
              legend = {
                tokenTypes = semantic.tokenTypes,
                tokenModifiers = semantic.tokenModifiers,
              },
            }
          end)
        end,
      },
    },
  },
}
