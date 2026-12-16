return {
    "nvim-lualine/lualine.nvim",
    dependencies = {
        "nvim-mini/mini.nvim",
    },
    opts = {
        options = { globalstatus = true },
        sections = {
            lualine_a = { "mode" },
            lualine_b = { { "filename", path = 1 } },
            lualine_c = {},
            lualine_x = {
                {
                    "lsp_status",
                    icon = "",
                    symbols = {
                        -- stylua: ignore
                        spinner = { "⠂", "⠒", "⠐", "⠰", "⠠", "⠤", "⠄", "⠆" },
                        done = "",
                        separator = " ",
                    },
                },
                {
                    "diagnostics",
                    sections = { "error", "warn", "info" },
                },
            },
            lualine_y = { "location" },
            lualine_z = {},
        },
    },
}
