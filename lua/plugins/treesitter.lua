local M = {}
function M.setup()
	require("nvim-treesitter.configs").setup({
		ensure_installed = {
			"lua",
			"vim",
			"vimdoc",
			"python",
			"javascript",
			"typescript",
			"html",
			"css",
			"json"
		},
		highlight = {
			enable = true
		},
		autotag = {
			enable = true
		},
	})
end
return M
