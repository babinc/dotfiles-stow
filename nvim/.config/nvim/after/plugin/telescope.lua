-- Configure Telescope
require('telescope').setup({
  defaults = {
    -- Performance optimizations
    vimgrep_arguments = {
      '/usr/bin/rg',
      '--color=never',
      '--no-heading',
      '--with-filename',
      '--line-number',
      '--column',
      '--smart-case',
      '--hidden',
      '--glob=!.git/',       -- Exclude .git directory
      '--glob=!node_modules/', -- Exclude node_modules
      '--glob=!target/',     -- Exclude target
      '--max-columns=150',   -- Skip files with very long lines (improves performance)
      '--max-filesize=1M',   -- Skip files larger than 1MB
    },
    -- Ignore patterns (additional layer)
    file_ignore_patterns = {
      "node_modules/",
      "target/",
      "dist/",
      "build/",
      ".git/",
      "%.lock",
      "package%-lock%.json",
      "yarn%.lock",
      "Cargo%.lock",
      "__pycache__/",
      "%.pyc",
      ".venv/",
      "venv/",
      ".next/",
      ".nuxt/",
      "coverage/",
      ".cache/",
      "%.min%.js",
      "%.min%.css",
      "%.svg",
      "%.png",
      "%.jpg",
      "%.jpeg",
      "%.gif",
      "%.ico",
      "%.pdf",
      "%.zip",
      "%.tar",
      "%.gz",
    },
    -- Performance settings
    layout_strategy = "vertical",
    layout_config = {
      vertical = {
        width = 0.9,
        height = 0.95,
        preview_height = 0.5,
        preview_cutoff = 20,
        mirror = false,  -- Prompt top, results middle, preview bottom
      },
    },
    prompt_position = "top",  -- Ensure prompt is at the very top
    -- Faster sorting algorithm
    sorting_strategy = "ascending",
    -- Limit initial results
    file_sorter = require('telescope.sorters').get_fuzzy_file,
    generic_sorter = require('telescope.sorters').get_generic_fuzzy_sorter,
  },
  pickers = {
    live_grep = {
      -- Only show top 1000 results initially (faster)
      max_results = 1000,
      -- Debounce typing to reduce searches
      debounce = 100,
    },
    find_files = {
      hidden = false,  -- Don't search hidden files by default for speed
    },
  },
})

local builtin = require('telescope.builtin')

-- File pickers
vim.keymap.set('n', '<leader>ff', builtin.find_files, { desc = 'Find files' })
vim.keymap.set('n', '<leader>fb', builtin.buffers, { desc = 'Find buffers' })
vim.keymap.set('n', '<leader>fo', builtin.oldfiles, { desc = 'Find history' })
vim.keymap.set('n', '<C-p>', builtin.git_files, { desc = 'Find git files' })

-- Search pickers (case-insensitive)
vim.keymap.set('n', '<leader>fw', builtin.live_grep, { desc = 'Live grep (case-insensitive)' })
vim.keymap.set('n', '<leader>fs', function()
  builtin.grep_string({
    search = vim.fn.input("Grep > "),
  })
end, { desc = "Search string" })

-- Find files in neovim config
vim.keymap.set('n', '<leader>fa', function()
  builtin.find_files({ cwd = "~/.config/nvim" })
end, { desc = "Find files in ~/.config/nvim" })
