return {
    {
        'neovim/nvim-lspconfig',
        dependencies = {},

        config = function()
            vim.api.nvim_create_autocmd("LspAttach", {
                group = vim.api.nvim_create_augroup("user_lsp_keymaps", { clear = true }),
                callback = function(ev)
                    local function map(mode, lhs, rhs, desc)
                        vim.keymap.set(mode, lhs, rhs, { buffer = ev.buf, desc = "LSP: " .. desc })
                    end

                    -- Navigation
                    map("n", "gd",  vim.lsp.buf.definition,      "Go to definition")
                    map("n", "gD",  vim.lsp.buf.declaration,     "Go to declaration")
                    map("n", "gri", vim.lsp.buf.implementation,  "Go to implementation")
                    map("n", "grt", vim.lsp.buf.type_definition, "Go to type definition")
                    map("n", "grr", vim.lsp.buf.references,      "References")
                    map("n", "gO",  vim.lsp.buf.document_symbol, "Document symbols")

                    -- Info
                    map("n", "K",     vim.lsp.buf.hover,          "Hover docs")
                    map("i", "<C-s>", vim.lsp.buf.signature_help, "Signature help")

                    -- Editieren
                    map("n",          "grn",        vim.lsp.buf.rename,      "Rename symbol")
                    map({ "n", "x" }, "gra",        vim.lsp.buf.code_action, "Code action")
                    map({ "n", "x" }, "<leader>f",  function() vim.lsp.buf.format({ async = true }) end, "Format")

                    -- Diagnostics
                    map("n", "]d",         function() vim.diagnostic.jump({ count = 1,  float = true }) end, "Next diagnostic")
                    map("n", "[d",         function() vim.diagnostic.jump({ count = -1, float = true }) end, "Previous diagnostic")
                    map("n", "<leader>e",  vim.diagnostic.open_float, "Show diagnostic")
                    map("n", "<leader>q",  vim.diagnostic.setloclist, "Diagnostics to location list")

                    -- Inlay Hints umschalten (falls der Server sie unterstützt)
                    map("n", "<leader>th", function()
                        local enabled = vim.lsp.inlay_hint.is_enabled({ bufnr = ev.buf })
                        vim.lsp.inlay_hint.enable(not enabled, { bufnr = ev.buf })
                    end, "Toggle inlay hints")
                end,
            })

            vim.lsp.enable({ "clangd", "lua_ls", "nil_ls" })
        end
    }
}
