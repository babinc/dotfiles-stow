local hooks = require "ibl.hooks"

hooks.register(hooks.type.HIGHLIGHT_SETUP, function()
    vim.api.nvim_set_hl(0, "RainbowRed", { fg = "#6B4E4E" })
    vim.api.nvim_set_hl(0, "RainbowYellow", { fg = "#6B6B4E" })
    vim.api.nvim_set_hl(0, "RainbowBlue", { fg = "#4E5A6B" })
    vim.api.nvim_set_hl(0, "RainbowOrange", { fg = "#6B5A4E" })
    vim.api.nvim_set_hl(0, "RainbowGreen", { fg = "#4E6B5A" })
    vim.api.nvim_set_hl(0, "RainbowViolet", { fg = "#5A4E6B" })
    vim.api.nvim_set_hl(0, "RainbowCyan", { fg = "#4E6B6B" })
end)

require("ibl").setup {
    indent = {
        highlight = {
            "RainbowRed",
            "RainbowYellow",
            "RainbowBlue",
            "RainbowOrange",
            "RainbowGreen",
            "RainbowViolet",
            "RainbowCyan",
        },
        char = "│",
    },
    whitespace = {
        highlight = {
            "RainbowRed",
            "RainbowYellow",
            "RainbowBlue",
            "RainbowOrange",
            "RainbowGreen",
            "RainbowViolet",
            "RainbowCyan",
        },
        remove_blankline_trail = false,
    },
    scope = { enabled = false },
}