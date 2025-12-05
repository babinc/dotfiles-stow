-- Markdown Preview Configuration
-- Plugin: iamcco/markdown-preview.nvim

-- Custom function to open chromium with --new-window flag
vim.g.mkdp_browserfunc = 'g:OpenBrowser'

-- Define the browser opening function
vim.cmd([[
function! g:OpenBrowser(url)
    execute 'silent !chromium --new-window ' . shellescape(a:url) . ' &'
endfunction
]])

-- Don't auto-start
vim.g.mkdp_auto_start = 0

-- Don't auto-close
vim.g.mkdp_auto_close = 0

-- Refresh on save or when leaving insert mode
vim.g.mkdp_refresh_slow = 0

-- Port for the server
vim.g.mkdp_port = '8888'

-- Preview options
vim.g.mkdp_preview_options = {
  mkit = {},
  katex = {},
  uml = {},
  maid = {},
  disable_sync_scroll = 0,
  sync_scroll_type = 'middle',
  hide_yaml_meta = 1,
  sequence_diagrams = {},
  flowchart_diagrams = {},
  content_editable = false,
  disable_filename = 0,
  toc = {}
}
