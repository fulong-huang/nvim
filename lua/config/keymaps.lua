-- Keymaps are automatically loaded on the VeryLazy event
-- Default keymaps that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/keymaps.lua
-- Add any additional keymaps here
--
--
vim.keymap.set("n", "<leader>c", require("osc52").copy_operator, { expr = true })
vim.keymap.set("n", "<leader>cc", "<leader>c_", { remap = true })
vim.keymap.set("v", "<leader>c", require("osc52").copy_visual)

local opts = { noremap = true, silent = true }

-- Shorten function name
local keymap = vim.api.nvim_set_keymap

vim.keymap.set("n", "<leader>pv", vim.cmd.Ex)
-- Modes
--   normal_mode = "n",
--   insert_mode = "i",
--   visual_mode = "v",
--   visual_block_mode = "x",
--   term_mode = "t",
--   command_mode = "c",

-- Normal --
-- Better window navigation
-- keymap("n", "<C-h>", "<C-w>h", opts)
-- keymap("n", "<C-j>", "<C-w>j", opts)
-- keymap("n", "<C-k>", "<C-w>k", opts)
-- keymap("n", "<C-l>", "<C-w>l", opts)

keymap("n", "<leader>b", ":b#<CR>", opts)
-- keymap("n", "<leader>b", ":Lex 15<cr>", opts)

-- Resize with arrows
-- keymap("n", "<C-Up>", ":resize +2<CR>", opts)
-- keymap("n", "<C-Down>", ":resize -2<CR>", opts)
-- keymap("n", "<C-Left>", ":vertical resize -2<CR>", opts)
-- keymap("n", "<C-Right>", ":vertical resize +2<CR>", opts)

-- Navigate buffers
keymap("n", "<S-l>", ":bnext<CR>", opts)
keymap("n", "<S-h>", ":bprevious<CR>", opts)

-- Insert --
-- Press jk fast to enter
-- what is this cursed shortcut
-- keymap("i", "jk", "<ESC>", opts)

-- Visual --
-- Stay in indent mode
keymap("v", "<", "<gv", opts)
keymap("v", ">", ">gv", opts)

-- Move text up and down
-- keymap("v", "<A-j>", ":m .+1<CR>==", opts)
-- keymap("v", "<A-k>", ":m .-2<CR>==", opts)

-- Visual Block --
-- Move text up and down
-- keymap("x", "J", ":move '>+1<CR>gv-gv", opts)
-- keymap("x", "K", ":move '<-2<CR>gv-gv", opts)
-- keymap("x", "<A-j>", ":move '>+1<CR>gv-gv", opts)
-- keymap("x", "<A-k>", ":move '<-2<CR>gv-gv", opts)

-- Terminal --
-- Better terminal navigation
-- keymap("t", "<C-h>", "<C-\\><C-N><C-w>h", term_opts)
-- keymap("t", "<C-j>", "<C-\\><C-N><C-w>j", term_opts)
-- keymap("t", "<C-k>", "<C-\\><C-N><C-w>k", term_opts)
-- keymap("t", "<C-l>", "<C-\\><C-N><C-w>l", term_opts)

-------------------------------------------------------
---------------------   OTHER  ------------------------
-------------------------------------------------------

vim.keymap.set("n", "<leader><leader>", ":noh<CR>")

-- Copy Paste NO BUFFER --
vim.keymap.set("x", "<leader>p", [["_dP]])
vim.keymap.set("n", "<leader>p", [["_dP]])

-- Paste from clipboard
vim.keymap.set("x", "<leader>P", '"+P')
vim.keymap.set("n", "<leader>P", '"+P')

-- vim.keymap.set("n", "<leader>Y", "\"+y")
vim.keymap.set({ "n", "v" }, "<leader>y", '"+y')

-- Navigate Through Current File -
vim.keymap.set("n", "<C-d>", "<C-d>zz")
vim.keymap.set("n", "<C-u>", "<C-u>zz")

vim.keymap.set("n", "n", "nzzzv")
vim.keymap.set("n", "N", "Nzzzv")

vim.keymap.set("n", "Q", "<nop>")

vim.keymap.set("n", "<leader>ms", ":mksession!<CR>")
vim.keymap.set("n", "<leader>ls", ":source Session.vim<CR>")

vim.keymap.set("n", "<MiddleMouse>", "<LeftMouse>")
vim.keymap.set("n", "<2-MiddleMouse>", "<LeftMouse>")
vim.keymap.set("n", "<3-MiddleMouse>", "<LeftMouse>")
vim.keymap.set("n", "<4-MiddleMouse>", "<LeftMouse>")

vim.keymap.set("i", "(<CR>", "(<CR>)<Esc>O")
vim.keymap.set("i", "{<CR>", "{<CR>}<Esc>O")
vim.keymap.set("i", "[<CR>", "[<CR>]<Esc>O")
vim.keymap.set("i", "<><CR>", "<><CR></><Esc>O")

vim.keymap.set("i", "<C-o>", "<Esc>o")

vim.keymap.set("i", "<C-e>", "<Esc>A")
vim.keymap.set("i", "<C-a>", "<Esc>I")

vim.keymap.set("n", "<leader>gd", vim.lsp.buf.definition)

-- Harpoon --
vim.keymap.set("n", "<leader>a", ':lua require("harpoon.mark").add_file()<CR>')
vim.keymap.set("n", "<C-e>", ':lua require("harpoon.ui").toggle_quick_menu()<CR>')
vim.keymap.set("n", "<C-f>", ':lua require("harpoon.ui").nav_file(1)<CR>')
vim.keymap.set("n", "<C-g>", ':lua require("harpoon.ui").nav_file(2)<CR>')
vim.keymap.set("n", "<C-h>", ':lua require("harpoon.ui").nav_file(3)<CR>')
vim.keymap.set("n", "<C-j>", ':lua require("harpoon.ui").nav_file(4)<CR>')
vim.keymap.set("n", "<C-k>", ':lua require("harpoon.ui").nav_file(5)<CR>')
vim.keymap.set("n", "<C-l>", ':lua require("harpoon.ui").nav_file(6)<CR>')

-- keymap("n", "<leader>f", "<cmd>Telescope find_files<cr>", opts)
keymap(
	"n",
	"<leader>fs",
	"<cmd>lua require'telescope.builtin'.find_files(require('telescope.themes').get_dropdown({ previewer = true }))<cr>",
	opts
)
keymap("n", "<leader>pf", "<cmd>Telescope live_grep<cr>", opts)

vim.keymap.set("n", "<leader>uu", vim.cmd.UndotreeToggle)

-- ERROR --
vim.keymap.set("n", "<leader>fe", ":lua vim.lsp.buf.code_action()<CR>")
vim.keymap.set("n", "<leader>e", ":lua vim.diagnostic.open_float()<CR>")

keymap("n", "<leader>ww", ":w<CR>", opts)
keymap("n", "<leader>wv", "<C-w>v", opts)
keymap("n", "<leader>ws", "<C-w>s", opts)
keymap("n", "<leader>wx", "<C-w>x", opts)
keymap("n", "<leader>w=", "<C-w>=", opts)

keymap("n", "<leader>wh", "<C-w>h", opts)
keymap("n", "<leader>wj", "<C-w>j", opts)
keymap("n", "<leader>wk", "<C-w>k", opts)
keymap("n", "<leader>wl", "<C-w>l", opts)

keymap("n", "<leader>q", ":q<CR>", opts)

keymap("n", "<leader>cc", ":cc<CR>", opts)
keymap("n", "<leader>cn", ":cn<CR>", opts)
keymap("n", "<leader>cp", ":cp<CR>", opts)

keymap("n", "<leader>ff", ":lua vim.lsp.buf.format()<CR>", { noremap = true, silent = true })

vim.keymap.set("n", "<leader>d", ":bd<CR>")
vim.opt.clipboard = ""
