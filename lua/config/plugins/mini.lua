return {
    {
        'echasnovski/mini.nvim',
	-- below line for enable or disable plugin
	-- enabled = false,
        config = function()
            local statusline = require 'mini.statusline'
            statusline.setup { use_icons = true }
        end
    }
}
