require('ufo').setup({
    provider_selector = function(bufnr, filetype, buftype)
        -- Use indent provider for markdown to avoid trim! directive error
        if filetype == 'markdown' then
            return {'indent'}
        end
        -- Use indent provider for Vue files for better folding
        if filetype == 'vue' then
            return {'indent'}
        end
        return {'treesitter', 'indent'}
    end
})
