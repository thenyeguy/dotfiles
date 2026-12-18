-- Configure leader
vim.g.mapleader = " "

-- Configure command mode
vim.keymap.set({ "n", "x" }, ";", ":")
vim.keymap.set({ "n", "x" }, "<return>", ":")
vim.keymap.set({ "n", "x" }, "<a-return>", "<return>")

-- Configure split movement
vim.keymap.set({ "n", "x" }, "<C-h>", "<C-w><C-h>")
vim.keymap.set({ "n", "x" }, "<C-j>", "<C-w><C-j>")
vim.keymap.set({ "n", "x" }, "<C-k>", "<C-w><C-k>")
vim.keymap.set({ "n", "x" }, "<C-l>", "<C-w><C-l>")

-- Move to start of line on big jumps.
vim.keymap.set({ "n", "x", "o" }, "gg", "gg^")
vim.keymap.set({ "n", "x", "o" }, "G", "G^")

-- Kakoune-style navigation
vim.keymap.set({ "n", "x", "o" }, "gh", "0", { desc = "Start of line" })
vim.keymap.set({ "n", "x", "o" }, "gJ", "G^", { desc = "Last line" })
vim.keymap.set({ "n", "x", "o" }, "gK", "gg^", { desc = "First line" })
vim.keymap.set({ "n", "x", "o" }, "gl", "$", { desc = "End of line" })
vim.keymap.set(
    { "n", "x", "o" },
    "gi",
    "^",
    { desc = "First non-blank character" }
)
vim.keymap.set({ "n", "x", "o" }, "m", "%")

-- Remap move by display line, since they're overwritten above.
vim.keymap.set({ "n", "x", "o" }, "<a-j>", "gj")
vim.keymap.set({ "n", "x", "o" }, "<a-k>", "gk")

-- Don't deselect after indent
vim.keymap.set("x", "<", "<gv")
vim.keymap.set("x", ">", ">gv")

-- Clipboard copy/paste
vim.keymap.set(
    { "n", "x" },
    "gy",
    '"+y',
    { desc = "Copy to clipboard", remap = true }
)
vim.keymap.set(
    { "n", "x" },
    "gY",
    '"+Y',
    { desc = "Copy to clipboard (to EOL)", remap = true }
)
vim.keymap.set(
    "n",
    "gp",
    '"+p',
    { desc = "Paste from clipboard", silent = true }
)
vim.keymap.set(
    "n",
    "gP",
    "<cmd>put! +<cr>",
    { desc = "Paste from clipboard (above)", silent = true }
)
vim.keymap.set("x", "gp", '"+P', { desc = "Paste from clipboard" })

-- Undo/redo
vim.keymap.set("n", "U", "<C-r>")

-- Spell-check
vim.keymap.set("n", "zs", "z=", { desc = "Spellcheck" })

-- Toggle search highlight
vim.keymap.set(
    "n",
    "<leader>n",
    "<Cmd>let v:hlsearch = ! v:hlsearch<CR>",
    { desc = "Toggle search highlight" }
)

-- Save/quit
vim.keymap.set("n", "<leader>w", "<Cmd>w<CR>", { desc = "Write" })
vim.keymap.set("n", "<leader>q", "<Cmd>q<CR>", { desc = "Close window" })
vim.keymap.set("n", "<leader>Q", "<Cmd>qall<CR>", { desc = "Quit neovim" })

vim.keymap.set("n", "<leader>i", "<Cmd>Inspect<CR>")
