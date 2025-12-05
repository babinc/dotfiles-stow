-- Render Markdown Configuration
-- Plugin: MeanderingProgrammer/render-markdown.nvim

-- Check if render-markdown is installed before loading
local status_ok, render_markdown = pcall(require, 'render-markdown')
if not status_ok then
  return
end

render_markdown.setup({
  -- Whether Markdown should be rendered by default or not
  enabled = true,
  -- Maximum file size (in MB) that this plugin will attempt to render
  max_file_size = 1.5,
  -- Capture groups that get pulled from markdown
  markdown_query = [[
    (atx_heading [
        (atx_h1_marker)
        (atx_h2_marker)
        (atx_h3_marker)
        (atx_h4_marker)
        (atx_h5_marker)
        (atx_h6_marker)
    ] @heading)

    (thematic_break) @dash

    (fenced_code_block) @code

    [
        (list_marker_plus)
        (list_marker_minus)
        (list_marker_star)
    ] @list_marker

    (task_list_marker_unchecked) @checkbox_unchecked
    (task_list_marker_checked) @checkbox_checked

    (block_quote) @quote

    (pipe_table) @table
  ]],
  -- Capture groups that get pulled from inline markdown
  inline_query = [[
    (code_span) @code

    (shortcut_link) @callout
  ]],
  -- The level of logs to write to file: vim.fn.stdpath('state') .. '/render-markdown.log'
  -- Only intended to be used for plugin development / debugging
  log_level = 'error',
  -- Filetypes this plugin will run on
  file_types = { 'markdown' },
  -- Vim modes that will show a rendered view of the markdown file
  -- All other modes will be uneffected by this plugin
  render_modes = { 'n', 'c' },
  -- Heading signs
  heading_signs = {
    enable = true,
    icons = { '󰲡 ', '󰲣 ', '󰲥 ', '󰲧 ', '󰲩 ', '󰲫 ' },
  },
  -- Code block highlights
  code_style = 'full',
  highlights = {
    heading = {
      -- Background of heading line
      backgrounds = { 'DiffAdd', 'DiffChange', 'DiffDelete' },
      -- Foreground of heading character only
      foregrounds = {
        'markdownH1',
        'markdownH2',
        'markdownH3',
        'markdownH4',
        'markdownH5',
        'markdownH6',
      },
    },
    -- Horizontal break
    dash = 'LineNr',
    -- Code blocks
    code = 'ColorColumn',
    -- Bullet points in list
    bullet = 'Normal',
    table = {
      -- Header of a markdown table
      head = '@markup.heading',
      -- Non header rows in a markdown table
      row = 'Normal',
    },
    -- LaTeX blocks
    latex = '@markup.math',
    -- Quote
    quote = '@markup.quote',
  },
  -- Checkboxes
  checkbox = {
    enabled = true,
    unchecked = '󰄱 ',
    checked = '󰱒 ',
  },
  -- Bullet points
  bullet = {
    enabled = true,
    -- Replaces '-'|'+'|'*' of 'list_item'
    -- How deeply nested the list is determines the 'level'
    -- The last one is used for lists that exceed the level specified
    icons = { '●', '○', '◆', '◇' },
    -- Padding to add to the left of bullet point
    left_pad = 0,
    -- Padding to add to the right of bullet point
    right_pad = 1,
    -- Highlight for the bullet icon
    highlight = 'RenderMarkdownBullet',
  },
})

-- Note: Keymaps are in after/ftplugin/markdown.lua (loaded when opening .md files)
