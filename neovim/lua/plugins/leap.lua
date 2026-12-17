local function leap_linewise(dir)
    local winid = vim.api.nvim_get_current_win()
    local wininfo = vim.fn.getwininfo(winid)[1]

    local step = 1
    if dir == "up" then step = -1 end

    -- Start far away from the cursor
    local lnum = vim.fn.line(".") + 3 * step
    local targets = {}
    while wininfo.topline <= lnum and lnum <= wininfo.botline do
        -- Always jump to the first non-empty character.
        -- Empty lines will be skipped
        local col = vim.fn.getline(lnum):find("%S")
        if col then table.insert(targets, { pos = { lnum, col } }) end
        lnum = lnum + step
    end

    require("leap").leap({
        windows = { winid },
        targets = targets,
        opts = { safe_labels = "" }, -- prevent autojump
    })
end

local function ft(kwargs)
    require("leap").leap(vim.tbl_deep_extend("keep", kwargs, {
        inputlen = 1,
        inclusive = true,
        opts = {
            labels = "",
            safe_labels = vim.fn.mode(1):match("no?") and "" or nil,
        },
    }))
end

return {
    {
        "tpope/vim-repeat",
        config = function()
            -- Prevent this plugin from overwriting <C-R>
            vim.keymap.set("n", "<nop>", "<Plug>(RepeatRedo)")
        end,
    },
    {
        url = "https://codeberg.org/andyg/leap.nvim",
        dependencies = { "tpope/vim-repeat" },
        config = function()
            local leap = require("leap")
            local modes = { "n", "x", "o" }

            -- Default leap movements
            vim.keymap.set(
                modes,
                "s",
                "<Plug>(leap)",
                { desc = "Leap" }
            )
            vim.keymap.set(
                modes,
                "S",
                "<Plug>(leap-from-window)",
                { desc = "Leap (other window)" }
            )

            -- Linewise movement
            vim.keymap.set(
                modes,
                "gj",
                function() leap_linewise("down") end,
                { desc = "Leap down to line" }
            )
            vim.keymap.set(
                modes,
                "gk",
                function() leap_linewise("up") end,
                { desc = "Leap up to line" }
            )

            -- Enhanced f/t motions (see :help leap-ft)
            local clever = require("leap.user").with_traversal_keys
            local clever_f, clever_t = clever("f", "F"), clever("t", "T")
            vim.keymap.set(
                modes,
                "f",
                function() ft({ opts = clever_f }) end,
                { desc = "Leap f" }
            )
            vim.keymap.set(
                modes,
                "F",
                function() ft({ backward = true, opts = clever_f }) end,
                { desc = "Leap F" }
            )
            vim.keymap.set(
                modes,
                "t",
                function() ft({ offset = -1, opts = clever_t }) end,
                { desc = "Leap t" }
            )
            vim.keymap.set(
                modes,
                "T",
                function() ft({ backward = true, offset = 1, opts = clever_t }) end,
                { desc = "Leap T" }
            )
        end,
    },
}
