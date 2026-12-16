return {
    "neovim/nvim-lspconfig",
    config = function()
        -- Configure diagnostics
        vim.diagnostic.config({
            signs = {
                text = {
                    [vim.diagnostic.severity.ERROR] = "",
                    [vim.diagnostic.severity.WARN] = "",
                    [vim.diagnostic.severity.INFO] = "",
                    [vim.diagnostic.severity.HINT] = "",
                },
            },
            virtual_text = false,
        })

        -- Configure keybinds
        vim.api.nvim_create_autocmd("LspAttach", {
            desc = "LSP actions",
            callback = function(event)
                local bind = function(keys, f, desc)
                    vim.keymap.set(
                        "n",
                        keys,
                        f,
                        { buffer = event.buf, desc = desc }
                    )
                end

                -- Goto mappings
                bind("gd", vim.lsp.buf.definition, "Move to definition")
                bind("gD", vim.lsp.buf.declaration, "Move to declaration")
                bind("gI", vim.lsp.buf.implementation, "Move to implementation")
                bind("gR", vim.lsp.buf.references, "Move to references")

                -- Hover info
                bind("<leader>lh", vim.lsp.buf.hover, "Show hover information")
                bind(
                    "<leader>ls",
                    vim.lsp.buf.signature_help,
                    "Show signature help"
                )
                bind(
                    "<leader>ld",
                    vim.diagnostic.open_float,
                    "Show diagnostics"
                )
                bind(
                    "<leader>lD",
                    vim.diagnostic.setqflist,
                    "Open diagnostics quickfix"
                )

                -- LSP commands
                bind("<leader>la", vim.lsp.buf.code_action, "Code actions")

                -- Configure which-key
                require("which-key").add({
                    { "<leader>l", group = "LSP", buffer = event.buf },
                })
            end,
        })

        -- Configure shared LSP defaults
        local ok, cmp_lsp = pcall(require, "cmp_nvim_lsp")
        if ok then
            vim.lsp.config("*", {
                capabilities = cmp_lsp.default_capabilities(),
            })
        end

        -- Enable language servers (definitions provided by nvim-lspconfig)
        vim.lsp.enable({
            "ocamllsp",
            "pyright",
            "rust_analyzer",
        })
    end,
}
