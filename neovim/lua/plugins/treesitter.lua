local function enable_treesitter(buf, lang)
    if not vim.api.nvim_buf_is_valid(buf) then return end
    if not pcall(vim.treesitter.start, buf, lang) then return end
    if vim.treesitter.query.get(lang, "indents") then
        vim.bo[buf].indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"
    end
end

local function attach_buffers(lang)
    for _, buf in ipairs(vim.api.nvim_list_bufs()) do
        if
            vim.api.nvim_buf_is_loaded(buf)
            and vim.treesitter.language.get_lang(vim.bo[buf].filetype)
                == lang
        then
            enable_treesitter(buf, lang)
        end
    end
end

return {
    {
        "nvim-treesitter/nvim-treesitter",
        branch = "main",
        lazy = false,
        build = ":TSUpdate",
        config = function()
            local ts = require("nvim-treesitter")
            local attempted = {}
            local available

            vim.api.nvim_create_autocmd("FileType", {
                group = vim.api.nvim_create_augroup(
                    "TreesitterSetup",
                    { clear = true }
                ),
                callback = function(ev)
                    local lang = vim.treesitter.language.get_lang(ev.match)
                    if not lang then return end

                    if pcall(vim.treesitter.start, ev.buf, lang) then
                        if vim.treesitter.query.get(lang, "indents") then
                            vim.bo[ev.buf].indentexpr =
                                "v:lua.require'nvim-treesitter'.indentexpr()"
                        end
                        return
                    end

                    -- On-demand install for any other supported language.
                    if not available then
                        available = {}
                        for _, name in ipairs(ts.get_available()) do
                            available[name] = true
                        end
                    end
                    if not available[lang] or attempted[lang] then return end

                    attempted[lang] = true
                    ts.install({ lang }):await(function(err)
                        if err then return end
                        vim.schedule(function() attach_buffers(lang) end)
                    end)
                end,
            })

            -- Incremental AST selection (Neovim 0.12 native + LSP fallback)
            vim.keymap.set({ "n", "x" }, "<C-n>", function()
                if vim.treesitter.get_parser(nil, nil, { error = false }) then
                    vim.treesitter.select("parent", vim.v.count1)
                else
                    vim.lsp.buf.selection_range(vim.v.count1)
                end
            end, { desc = "Expand treesitter selection" })

            vim.keymap.set("x", "<C-S-n>", function()
                if vim.treesitter.get_parser(nil, nil, { error = false }) then
                    vim.treesitter.select("child", vim.v.count1)
                else
                    vim.lsp.buf.selection_range(-vim.v.count1)
                end
            end, { desc = "Shrink treesitter selection" })
        end,
    },
    { "RRethy/nvim-treesitter-endwise" },
}
