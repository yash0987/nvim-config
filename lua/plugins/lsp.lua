return {
	{
		"neovim/nvim-lspconfig",
		dependencies = {
			{
				"folke/lazydev.nvim",
				ft = "lua", -- only load on lua files
				opts = {
					library = {
						-- See the configuration section for more details
						-- Load luvit types when the `vim.uv` word is found
						{ path = "${3rd}/luv/library", words = { "vim%.uv" } },
					},
				},
			},
			"mason-org/mason.nvim",
			"mason-org/mason-lspconfig.nvim",
			"WhoIsSethDaniel/mason-tool-installer.nvim"
		},
		config = function()
			require("mason").setup()

			local capabilities = require "blink.cmp".get_lsp_capabilities()
			local servers = {
				lua_ls = true,
				gopls = {},
			}

			local ensure_installed = vim.tbl_filter(function(key)
				local t = servers[key]
				if type(t) == "table" then
					return not t.manual_install
				else
					return t
				end
			end, vim.tbl_keys(servers))

			require("mason-tool-installer").setup({ ensure_installed = ensure_installed })

			for name, config in pairs(servers) do
				if type(config) ~= "table" then
					config = {}
				end

				if next(config) ~= nil then
					local lspconfig = vim.deepcopy(config)
					lspconfig.manual_install = nil
					vim.lsp.config(name, lspconfig)
				end

				vim.lsp.enable(name)
			end

			vim.lsp.config("*", {
				capabilities = capabilities,
			})

			-- you can disable virtual text to reduce clutter, showing only virtual lines
			vim.diagnostic.config({
				virtual_lines = false,
				virtual_text = true
			})

			vim.keymap.set("n", "<leader>l", function()
				local diagnostic_conf = vim.diagnostic.config() or {}
				if diagnostic_conf.virtual_text ~= true then
					vim.diagnostic.config({ virtual_lines = false, virtual_text = true })
				else
					vim.diagnostic.config({ virtual_lines = false, virtual_text = false })
				end
			end, { desc = "Toggle lsp virtual text" })
		end
	}
}
