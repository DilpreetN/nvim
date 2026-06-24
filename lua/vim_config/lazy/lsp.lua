return {
	"neovim/nvim-lspconfig",
	dependencies = {
		"stevearc/conform.nvim",
		"williamboman/mason.nvim",
		"williamboman/mason-lspconfig.nvim",
		"hrsh7th/cmp-nvim-lsp",
		"hrsh7th/cmp-buffer",
		"hrsh7th/cmp-path",
		"hrsh7th/cmp-cmdline",
		"hrsh7th/nvim-cmp",
		"L3MON4D3/LuaSnip",
		"saadparwaiz1/cmp_luasnip",
		"j-hui/fidget.nvim",
		"b0o/SchemaStore.nvim",
		"SmiteshP/nvim-navic",
	},

	config = function()
		require("conform").setup({
			formatters_by_ft = {},
		})
		local cmp = require("cmp")
		local cmp_lsp = require("cmp_nvim_lsp")
		local capabilities = vim.tbl_deep_extend(
			"force",
			{},
			vim.lsp.protocol.make_client_capabilities(),
			cmp_lsp.default_capabilities()
		)

		local navic = require("nvim-navic")
		require("fidget").setup({})
		require("mason").setup()

		local mason_lspconfig = require("mason-lspconfig")
		mason_lspconfig.setup({
			ensure_installed = {
				"lua_ls",
				"rust_analyzer",
				"vtsls",
				"tailwindcss",
				"angularls",
				"jsonls",
				"sqls",
				"emmet_ls",
			},
			handlers = {
				function(server_name) -- default handler (optional)
					local status_ok, lspconfig = pcall(require, "lspconfig")
					if not status_ok then
						return
					end
					lspconfig[server_name].setup({
						capabilities = capabilities,
						on_attach = function(client, bufnr)
							if client.server_capabilities.documentSymbolProvider then
								navic.attach(client, bufnr)
							end
						end,
					})
				end,

				["lua_ls"] = function()
					local status_ok, lspconfig = pcall(require, "lspconfig")
					if not status_ok then
						return
					end

					lspconfig.lua_ls.setup({
						capabilities = capabilities,
						on_attach = function(client, bufnr)
							if client.server_capabilities.documentSymbolProvider then
								navic.attach(client, bufnr)
							end
						end,
						settings = {
							Lua = {
								runtime = {
									version = "LuaJIT",
								},
								diagnostics = {
									globals = { "vim" },
								},
								workspace = {
									library = vim.api.nvim_get_runtime_file("", true),
									checkThirdParty = false,
								},
								format = {
									enable = true,
									-- Put format options here
									-- NOTE: the value should be STRING!!
									defaultConfig = {
										indent_style = "space",
										indent_size = "2",
									},
								},
							},
						},
					})
				end,
				["tailwindcss"] = function()
					local status_ok, lspconfig = pcall(require, "lspconfig")
					if not status_ok then
						return
					end
					lspconfig.tailwindcss.setup({
						capabilities = capabilities,
						on_attach = function(client, bufnr)
							if client.server_capabilities.documentSymbolProvider then
								navic.attach(client, bufnr)
							end
						end,
						filetypes = {
							"html",
							"css",
							"scss",
							"javascript",
							"javascriptreact",
							"typescript",
							"typescriptreact",
							"vue",
							"svelte",
							"heex",
						},
					})
				end,
				["jsonls"] = function()
					local status_ok, lspconfig = pcall(require, "lspconfig")
					if not status_ok then
						return
					end
					lspconfig.jsonls.setup({
						capabilities = capabilities,
						on_attach = function(client, bufnr)
							if client.server_capabilities.documentSymbolProvider then
								navic.attach(client, bufnr)
							end
						end,
						settings = {
							json = {
								schemas = require("schemastore").json.schemas(),
								validate = { enable = true },
							},
						},
					})
				end,
			},
		})

		local cmp_select = { behavior = cmp.SelectBehavior.Select }

		cmp.setup({
			snippet = {
				expand = function(args)
					require("luasnip").lsp_expand(args.body) -- For `luasnip` users.
				end,
			},
			mapping = cmp.mapping.preset.insert({
				["<C-p>"] = cmp.mapping.select_prev_item(cmp_select),
				["<C-n>"] = cmp.mapping.select_next_item(cmp_select),
				["<C-y>"] = cmp.mapping.confirm({ select = true }),
				["<C-Space>"] = cmp.mapping.complete(),
			}),
			formatting = {
				format = require("tailwindcss-colorizer-cmp").formatter,
			},
			sources = cmp.config.sources({
				{ name = "nvim_lsp" },
				{ name = "luasnip" }, -- For luasnip users.
			}, {
				{ name = "buffer" },
			}),
		})

		vim.diagnostic.config({
			-- update_in_insert = true,
			virtual_lines = { current_line = true },
			severity_sort = true,
			float = {
				focusable = false,
				style = "minimal",
				border = "rounded",
				source = "always",
				header = "",
				prefix = "",
			},
		})
	end,
}
