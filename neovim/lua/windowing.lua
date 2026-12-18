-- Automatically resize splits
vim.api.nvim_create_autocmd("VimResized", { command = "wincmd =" })

-- Hide cursorline when windows lose focus
vim.api.nvim_create_autocmd("FocusLost", { command = "setlocal nocursorline" })
vim.api.nvim_create_autocmd("FocusGained", { command = "setlocal cursorline" })
vim.api.nvim_create_autocmd("WinLeave", { command = "setlocal nocursorline" })
vim.api.nvim_create_autocmd("WinEnter", { command = "setlocal cursorline" })

-- Intelligently calculate split direction
local function split_window(opposite)
    local is_wide = vim.api.nvim_win_get_width(0) > 150
    local split_cmd = (is_wide ~= opposite) and "vsplit" or "split"
    vim.cmd(split_cmd)
end

vim.keymap.set(
    "n",
    "<leader>s",
    function() split_window(false) end,
    { desc = "Smart split window" }
)
vim.keymap.set(
    "n",
    "<leader>S",
    function() split_window(true) end,
    { desc = "Smart split window (opposite)" }
)
