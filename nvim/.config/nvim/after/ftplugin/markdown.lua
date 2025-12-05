-- Markdown-specific settings and keybindings
-- This file is loaded only for markdown files

-- Enable spell checking for markdown files
vim.opt_local.spell = true
vim.opt_local.spelllang = "en_us"

-- Better wrapping for markdown
vim.opt_local.wrap = true
vim.opt_local.linebreak = true
vim.opt_local.breakindent = true

-- Tab settings for markdown
vim.opt_local.tabstop = 2
vim.opt_local.shiftwidth = 2
vim.opt_local.expandtab = true

-- Concealing for better reading (hides markdown syntax when not on that line)
vim.opt_local.conceallevel = 2

-- Markdown-specific keybindings
local opts = { buffer = true, silent = true }

-- Render toggle
vim.keymap.set('n', '<leader>mr', '<cmd>RenderMarkdown toggle<cr>', vim.tbl_extend('force', opts, { desc = 'Toggle Markdown Rendering' }))

-- Markdown preview (browser - i3 will auto-tile)
vim.keymap.set('n', '<leader>mp', function()
  vim.notify('Attempting to start MarkdownPreview...', vim.log.levels.INFO)

  -- Check if command exists
  if vim.fn.exists(':MarkdownPreview') == 0 then
    vim.notify('ERROR: MarkdownPreview command not found! Plugin may not be loaded.', vim.log.levels.ERROR)
    return
  end

  vim.cmd('MarkdownPreview')
  vim.notify('MarkdownPreview command executed', vim.log.levels.INFO)
end, vim.tbl_extend('force', opts, { desc = 'Open Markdown Preview' }))

vim.keymap.set('n', '<leader>mP', '<cmd>MarkdownPreviewStop<cr>', vim.tbl_extend('force', opts, { desc = 'Stop Markdown Preview' }))

-- Text formatting
vim.keymap.set('n', '<leader>mb', 'ciw**<C-r>"**<Esc>', vim.tbl_extend('force', opts, { desc = 'Bold word' }))
vim.keymap.set('v', '<leader>mb', 'c**<C-r>"**<Esc>', vim.tbl_extend('force', opts, { desc = 'Bold selection' }))
vim.keymap.set('n', '<leader>mi', 'ciw*<C-r>"*<Esc>', vim.tbl_extend('force', opts, { desc = 'Italic word' }))
vim.keymap.set('v', '<leader>mi', 'c*<C-r>"*<Esc>', vim.tbl_extend('force', opts, { desc = 'Italic selection' }))
vim.keymap.set('n', '<leader>mc', 'ciw`<C-r>"`<Esc>', vim.tbl_extend('force', opts, { desc = 'Code word' }))
vim.keymap.set('v', '<leader>mc', 'c`<C-r>"`<Esc>', vim.tbl_extend('force', opts, { desc = 'Code selection' }))

-- Links
vim.keymap.set('n', '<leader>ml', 'ciw[<C-r>"]()<Esc>i', vim.tbl_extend('force', opts, { desc = 'Create link' }))
vim.keymap.set('v', '<leader>ml', 'c[<C-r>"]()<Esc>i', vim.tbl_extend('force', opts, { desc = 'Create link from selection' }))

-- Lists
vim.keymap.set('n', '<leader>mu', 'I- <Esc>', vim.tbl_extend('force', opts, { desc = 'Create unordered list item' }))
vim.keymap.set('n', '<leader>mo', 'I1. <Esc>', vim.tbl_extend('force', opts, { desc = 'Create ordered list item' }))
vim.keymap.set('n', '<leader>mx', 'I- [ ] <Esc>', vim.tbl_extend('force', opts, { desc = 'Create checkbox' }))

-- Toggle checkbox
vim.keymap.set('n', '<leader>mX', function()
  local line = vim.api.nvim_get_current_line()
  if line:match('%- %[ %]') then
    vim.api.nvim_set_current_line(line:gsub('%- %[ %]', '- [x]'))
  elseif line:match('%- %[x%]') then
    vim.api.nvim_set_current_line(line:gsub('%- %[x%]', '- [ ]'))
  end
end, vim.tbl_extend('force', opts, { desc = 'Toggle checkbox' }))

-- Headings
vim.keymap.set('n', '<leader>m1', 'I# <Esc>', vim.tbl_extend('force', opts, { desc = 'Heading 1' }))
vim.keymap.set('n', '<leader>m2', 'I## <Esc>', vim.tbl_extend('force', opts, { desc = 'Heading 2' }))
vim.keymap.set('n', '<leader>m3', 'I### <Esc>', vim.tbl_extend('force', opts, { desc = 'Heading 3' }))
vim.keymap.set('n', '<leader>m4', 'I#### <Esc>', vim.tbl_extend('force', opts, { desc = 'Heading 4' }))

-- Code blocks
vim.keymap.set('n', '<leader>mC', 'o```<CR>```<Esc>O', vim.tbl_extend('force', opts, { desc = 'Create code block' }))
