return {
    "saghen/blink.cmp",
    version = "1.*",
    ---@module "blink.cmp"
    ---@type blink.cmp.Config
    opts = {
        appearance = {
            nerd_font_variant = "normal",
        },
        completion = {
            documentation = {
                auto_show = true,
                auto_show_delay_ms = 200,
            },
            list = {
                selection = {
                    preselect = false,
                    auto_insert = true,
                },
            },
            menu = {
                scrollbar = false,
                auto_show = function()
                    return not vim.tbl_contains({
                        "gitcommit",
                        "hgcommit",
                        "markdown",
                        "text",
                        "jjdescription",
                    }, vim.bo.filetype)
                end,
            },
        },
        cmdline = {
            enabled = true,
            completion = {
                list = {
                    selection = {
                        preselect = false,
                        auto_insert = true,
                    },
                },
                menu = {
                    auto_show = function() return vim.fn.getcmdtype() == ":" end,
                },
            },
        },
        fuzzy = {
            implementation = "prefer_rust_with_warning",
        },
        keymap = {
            preset = "none",
            ["<CR>"] = { "accept", "fallback" },
            ["<C-f>"] = { "select_and_accept", "fallback" },
            ["<Esc>"] = {
                function(cmp)
                    if cmp.get_selected_item() then return cmp.hide() end
                end,
                "fallback",
            },
            ["<C-c>"] = { "cancel", "fallback" },
            ["<Tab>"] = { "select_next", "snippet_forward", "fallback" },
            ["<S-Tab>"] = { "select_prev", "snippet_backward", "fallback" },
            ["<C-n>"] = { "show_and_insert", "select_next", "fallback" },
            ["<C-p>"] = { "select_prev", "fallback" },
        },
        signature = {
            enabled = true,
        },
        sources = {
            default = { "lsp", "path", "buffer" },
        },
    },
}
