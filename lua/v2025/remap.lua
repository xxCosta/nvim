vim.g.mapleader = " "

-- vim.keymap.set("n", "<leader>rw",vim.cmd.Ex)

--move blocks at a time
vim.keymap.set("v", "J", ":m '>+1<CR>gv=gv")
vim.keymap.set("v", "K", ":m '<-2<CR>gv=gv")

--keeps cursor in the middle when half page jumping and searching
vim.keymap.set("n", "<C-d>", "<C-d>zz")
vim.keymap.set("n", "<C-u>", "<C-u>zz")
vim.keymap.set("n", "n", "nzzzv")
vim.keymap.set("n", "N", "Nzzzv")

-- next greatest remap ever : asbjornHaland
vim.keymap.set({ "n", "v" }, "<leader>y", [["+y]])
vim.keymap.set("n", "<leader>Y", [["+Y]])


--replace word ur on
vim.keymap.set("n", "<leader>s", [[:%s/\<<C-r><C-w>\>/<C-r><C-w>/gI<Left><Left><Left>]])

--tab space in visual mode
vim.keymap.set("v", "<Tab>", ">gv")
vim.keymap.set("v", "<S-Tab>", "<gv")

-- big move horizontally
vim.keymap.set("n", "zl", "10zl", { noremap = true, silent = true })
vim.keymap.set("n", "zh", "10zh", { noremap = true, silent = true })

-- tabs
-- vim.keymap.set("n", "<Tab>", "gt")   -- cycletabs
-- vim.keymap.set("n", "<S-Tab>", "gT") -- ""
-- vim.keymap.set("n", "tn", ":tabnew<CR>")
-- vim.keymap.set("n", "tc", ":tabclose<CR>")

-- windows
vim.opt.equalalways = false

vim.keymap.set("n", "sv", ":vs splitright=true <CR>")
vim.keymap.set("n", "sh", ":split splitbelow=true <CR>")
vim.keymap.set("n", "tv", ":vs | te <CR>")
vim.keymap.set("n", "th", ":split|:resize -8| te <CR>")

vim.keymap.set("n", "<A-h>", ":vert res +5 <CR>", { desc = "+5 vert resize" })
vim.keymap.set("n", "<A-l>", ":vert res -5 <CR>", { desc = "-5 vertresize" })
vim.keymap.set("n", "<A-j>", ":res +5 <CR>", { desc = "+5 resize" })
vim.keymap.set("n", "<A-k>", ":res -5 <CR>", { desc = "-5 resize" })


vim.keymap.set('t', 'jk', [[<C-\><C-n>]], { desc = 'Exit terminal mode' })

--buffer stuff
vim.keymap.set("n", "[b", ":bprev <CR>")
vim.keymap.set("n", "]b", ":bnext <CR>")
