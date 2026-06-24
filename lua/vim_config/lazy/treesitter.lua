return {
	{
		"nvim-treesitter/nvim-treesitter",
		branch = "main",
		build = ":TSUpdate",
		lazy = false,
		priority = 1000,
		config = function()
			local ts = require("nvim-treesitter")
			local ensure = {
				"lua", "vim", "vimdoc", "query",
				"javascript", "typescript", "tsx",
				"html", "css", "json", "gitignore",
				"rust", "c_sharp", "sql",
			}

			-- Install missing parsers ONLY where the tree-sitter CLI exists
			-- (dev machines + CI). Airgapped/portable targets have no CLI and rely
			-- on parsers pre-compiled into the portable tarball — no network needed.
			if vim.fn.executable("tree-sitter") == 1 then
				local installed = require("nvim-treesitter.config").get_installed("parsers")
				local missing = vim.tbl_filter(function(lang)
					return not vim.tbl_contains(installed, lang)
				end, ensure)
				if #missing > 0 then
					ts.install(missing) -- async; non-blocking at startup
				end
			end

			-- Highlighting is provided by Neovim core (not this plugin) on `main`.
			-- Enable per-buffer via FileType autocmd; pcall is a no-op for buffers
			-- whose parser isn't installed yet.
			local group = vim.api.nvim_create_augroup("ThePrimeagenTreesitter", { clear = true })
			vim.api.nvim_create_autocmd("FileType", {
				group = group,
				callback = function(args)
					if vim.bo[args.buf].buftype ~= "" then
						return
					end
					pcall(vim.treesitter.start, args.buf)
				end,
			})
		end,
	},
	{
		"nvim-treesitter/nvim-treesitter-textobjects",
		branch = "main",
		lazy = false,
		config = function()
			require("nvim-treesitter-textobjects").setup({
				select = { lookahead = true },
			})
			local sel = require("nvim-treesitter-textobjects.select")
			vim.keymap.set({ "x", "o" }, "af", function()
				sel.select_textobject("@function.outer", "textobjects")
			end, { desc = "Select outer function" })
			vim.keymap.set({ "x", "o" }, "if", function()
				sel.select_textobject("@function.inner", "textobjects")
			end, { desc = "Select inner function" })
		end,
	},
}
