vim.opt.nu = true
vim.opt.relativenumber = true
vim.cmd.colorscheme("monokai-pro")
vim.opt.tabstop = 2        -- Number of spaces that a <Tab> in the file counts for
vim.opt.shiftwidth = 2     -- Number of spaces to use for each step of (auto)indent
vim.opt.expandtab = true   -- Convert tabs to spaces
vim.opt.wrap = false
vim.opt.swapfile = false
vim.opt.backup = false
vim.undodir = os.getenv("HOME") .. "/.vim/undodir"
vim.undofile = true
vim.opt.hlsearch = false
vim.opt.incsearch = true
vim.opt.termguicolors = true
vim.opt.scrolloff = 4
vim.opt.signcolumn = "yes"
vim.opt.isfname:append("@-@")
vim.opt.updatetime = 50
-- vim.opt.colorcolumn = "120"
vim.g.mapleader = " "
vim.o.foldcolumn = '0' -- '0' is not bad
vim.o.foldlevel = 99 -- Using ufo provider need a large value, feel free to decrease the value
vim.o.foldlevelstart = 99
vim.o.foldenable = true
-- Using ufo provider need remap `zR` and `zM`. If Neovim is 0.6.1, remap yourself
vim.keymap.set('n', 'zR', require('ufo').openAllFolds)
vim.keymap.set('n', 'zM', require('ufo').closeAllFolds)

vim.keymap.set('v', '>', '>gv')
vim.keymap.set('v', '<', '<gv')

-- local function navigate_or_tmux(direction)
--     local current_win = vim.fn.win_getid()
--     vim.cmd("wincmd " .. direction)
--     if current_win == vim.fn.win_getid() then
--         -- If the window doesn't change, switch to tmux
--         local tmux_command = {
--             h = "tmux select-pane -L",
--             l = "tmux select-pane -R",
--             j = "tmux select-pane -D",
--             k = "tmux select-pane -U",
--         }
--         vim.fn.system(tmux_command[direction])
--     end
-- end
--
-- vim.keymap.set("n", "<C-h>", function() navigate_or_tmux("h") end, { silent = true })
-- vim.keymap.set("n", "<C-l>", function() navigate_or_tmux("l") end, { silent = true })
-- vim.keymap.set("n", "<C-j>", function() navigate_or_tmux("j") end, { silent = true })
-- vim.keymap.set("n", "<C-k>", function() navigate_or_tmux("k") end, { silent = true })


-- -- Remap to navigate between Neo-tree and main buffer with Ctrl key only
-- vim.keymap.set("n", "<C-h>", "<C-w>h", { noremap = true, silent = true, desc = "Move to left window" })
-- vim.keymap.set("n", "<C-l>", "<C-w>l", { noremap = true, silent = true, desc = "Move to right window" })
--
-- vim.g.tmux_navigator_no_mappings = 1 -- Disable default mappings if you customize them
vim.keymap.set("n", "<C-h>", ":TmuxNavigateLeft<CR>")
vim.keymap.set("n", "<C-l>", ":TmuxNavigateRight<CR>")
vim.keymap.set("n", "<C-j>", ":TmuxNavigateDown<CR>")
vim.keymap.set("n", "<C-k>", ":TmuxNavigateUp<CR>")

vim.keymap.set('n', '<C-A-Left>', '<C-o>', { desc = 'Navigate Back' })
vim.keymap.set('n', '<C-A-Right>', '<C-i>', { desc = 'Navigate Forward' })

