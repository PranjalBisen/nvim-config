local keymap=vim.keymap

vim.g.mapleader=" "

-- File explorer
keymap.set("n","<leader>e","<cmd>Neotree toggle<CR>")

-- Terminal
keymap.set("n","<leader>tt","<cmd>ToggleTerm<CR>")

-- Telescope
keymap.set("n","<leader>ff","<cmd>Telescope find_files<CR>")
keymap.set("n","<leader>fg","<cmd>Telescope live_grep<CR>")
keymap.set("n","<leader>fb","<cmd>Telescope buffers<CR>")
keymap.set("n","<leader>fh","<cmd>Telescope oldfiles<CR>")

-- Buffer navigation
keymap.set("n","<S-l>",":bnext<CR>")
keymap.set("n","<S-h>",":bprevious<CR>")
keymap.set("n","<leader>x","<cmd>bdelete<CR>")
keymap.set("n","<leader>bd","<cmd>bdelete<CR>")

-- Window navigation
keymap.set("n","<C-h>","<C-w>h")
keymap.set("n","<C-l>","<C-w>l")
keymap.set("n","<C-j>","<C-w>j")
keymap.set("n","<C-k>","<C-w>k")

-- Save / Quit
keymap.set("n","<leader>w","<cmd>w<CR>")
keymap.set("n","<leader>q","<cmd>q<CR>")

-- Search
keymap.set("n","<leader>nh","<cmd>nohlsearch<CR>")

-- LSP
keymap.set("n","gd",vim.lsp.buf.definition)
keymap.set("n","gr",vim.lsp.buf.references)
keymap.set("n","K",vim.lsp.buf.hover)
keymap.set("n","<leader>rn",vim.lsp.buf.rename)
keymap.set("n","<leader>ca",vim.lsp.buf.code_action)
