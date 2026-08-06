vim.keymap.set("n", "<leader>e", vim.cmd.Ex)

vim.keymap.set("v", "J", ":m '>+1<CR>gv=gv")
vim.keymap.set("v", "K", ":m '<-2<CR>gv=gv")

-- While lines are selected, use J/K repeatedly to move them down/up.
vim.keymap.set("v", "J", ":m '>+1<CR>gv=gv", { desc = "Move selection down" })
vim.keymap.set("v", "K", ":m '<-2<CR>gv=gv", { desc = "Move selection up" })

vim.keymap.set("n", "J", "mzJ`z")
vim.keymap.set("n", "<C-d>", "<C-d>zz")
vim.keymap.set("n", "<C-u>", "<C-u>zz")
vim.keymap.set("n", "n", "nzzzv")
vim.keymap.set("n", "N", "Nzzzv")

-- Previous copy/paste mappings (kept for reference).
-- vim.keymap.set("x", "<leader>p", [["_dP]])
-- vim.keymap.set({ "n", "v" }, "<leader>y", [["+y]])
-- vim.keymap.set("n", "<leader>Y", [["+Y]])

-- Copy to the system clipboard with y (including yy and y{motion}).
vim.keymap.set({ "n", "v" }, "y", [["+y]], { desc = "Copy to clipboard" })

-- Paste from the system clipboard. Visual paste discards the replaced text so
-- it cannot overwrite the clipboard, allowing the same text to be pasted again.
vim.keymap.set("n", "p", [["+p]], { desc = "Paste from clipboard" })
vim.keymap.set("v", "p", [["_d"+P]], { desc = "Replace selection from clipboard" })

-- Treat standard deletes as cuts: x, d{motion}, dd, and Visual deletes all
-- replace the system clipboard with the deleted text.
vim.keymap.set({ "n", "v" }, "d", [["+d]], { desc = "Cut to clipboard" })
vim.keymap.set({ "n", "v" }, "x", [["+x]], { desc = "Cut to clipboard" })

vim.keymap.set({ "n", "v" }, "<leader>d", [["_d]])

vim.keymap.set("i", "<C-c>", "<Esc>")

vim.keymap.set("n", "Q", "<nop>")
vim.keymap.set("n", "<C-f>", "<cmd>silent !tmux neww tmux-sessionizer<CR>")
vim.keymap.set("n", "<leader>f", vim.lsp.buf.format)

vim.keymap.set("n", "<C-k>", "<cmd>cnext<CR>zz")
vim.keymap.set("n", "<C-j>", "<cmd>cprev<CR>zz")
vim.keymap.set("n", "<leader>k", "<cmd>lnext<CR>zz")
vim.keymap.set("n", "<leader>j", "<cmd>lprev<CR>zz")

vim.keymap.set("n", "<leader>s", [[:%s/\<<C-r><C-w>\>/<C-r><C-w>/gI<Left><Left><Left>]])
vim.keymap.set("n", "<leader>x", "<cmd>!chmod +x %<CR>", { silent = true })

vim.keymap.set("n", "<leader>mr", "<cmd>CellularAutomaton make_it_rain<CR>")

vim.keymap.set("n", "<leader><leader>", function()
  vim.cmd("so")
end)

-- split vertically
vim.keymap.set("n", "<leader>vs", "<cmd>vsplit<CR>")

-- split horizontally
vim.keymap.set("n", "<leader>vh", "<cmd>split<CR>")

-- open terminal in a bottom horizontal split
vim.keymap.set("n", "<leader>tv", "<cmd>botright split | terminal<CR>")

-- open terminal in a bottom vertical split
-- vim.keymap.set("n", "<leader>th", "<cmd>vsplit | terminal<CR>")
vim.keymap.set("n", "<leader>th", "<cmd>rightbelow vsplit | terminal<CR>")

-- Terminal-mode navigation: leave terminal input with Esc, or return to the
-- editor above directly with <leader>k.
vim.keymap.set("t", "<Esc>", [[<C-\><C-n>]], { desc = "Leave terminal input mode" })
vim.keymap.set("t", "<leader>k", [[<C-\><C-n><C-w>k]], { desc = "Focus split above terminal" })

vim.keymap.set("n", "<leader>h", "<C-w>h") -- Move to left split
vim.keymap.set("n", "<leader>j", "<C-w>j") -- Move to below split
vim.keymap.set("n", "<leader>k", "<C-w>k") -- Move to above split
vim.keymap.set("n", "<leader>l", "<C-w>l") -- Move to right split
