-- OCaml style is 2 spaces per indent.
vim.bo.shiftwidth = 2
vim.bo.tabstop = 2

-- Prevent autopairs from handling single quotes (e.g. for type variables).
vim.keymap.set("i", "'", "'", { buffer = true, remap = false })
