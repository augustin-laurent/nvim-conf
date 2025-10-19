local M = {}

local function start_server(opts)
	-- Only start one client per root/name
	local clients = vim.lsp.get_clients({ name = opts.name, bufnr = 0 })
	if #clients > 0 then
		return
	end
	vim.lsp.start(vim.lsp.config(opts))
end

function M.setup()
	require("mason").setup()

	local ensure = {
		"lua-language-server",
		"pyright",
		"typescript-language-server",
		"html-lsp",
		"css-lsp",
	}

	require("mason-lspconfig").setup({
		ensure_installed = {
			"lua_ls",
			"pyright",
			"ts_ls",
			"html",
			"cssls",
		},
		automatic_installation = true,
	})

	local capabilities = require("cmp_nvim_lsp").default_capabilities()

	local function root(patterns)
		return vim.fs.root(0, patterns)
	end

	vim.api.nvim_create_autocmd("FileType", {
		pattern = { "lua" },
		callback = function()
			start_server({
				name = "lua_ls",
				cmd = { "lua-language-server" },
				root_dir = root({ ".git", "stylua.toml", "lua" }) or vim.fn.getcwd(),
				capabilities = caps,
				settings = {
					Lua = {
						diagnostics = { globals = { "vim" } },
						workspace = { checkThirdParty = false },
					},
				},
			})
		end,
	})

	vim.api.nvim_create_autocmd("FileType", {
		pattern = { "python" },
		callback = function()
			start_server({
				name = "pyright",
				cmd = { "pyright-langserver", "--stdio" },
				root_dir = root({ ".git", "pyproject.toml", "setup.cfg", "setup.py" }) or vim.fn.getcwd(),
				capabilities = caps,
			})
		end,
	})

	vim.api.nvim_create_autocmd("FileType", {
		pattern = { "typescript", "javascript", "typescriptreact", "javascriptreact" },
		callback = function()
			start_server({
				name = "ts_ls",
				cmd = { "typescript-language-server", "--stdio" },
				root_dir = root({ ".git", "package.json", "tsconfig.json", "jsconfig.json" }) or vim.fn.getcwd(),
				capabilities = caps,
			})
		end,
	})

	vim.api.nvim_create_autocmd("FileType", {
		pattern = { "html" },
		callback = function()
			start_server({
				name = "html",
				cmd = { "vscode-html-language-server", "--stdio" },
				root_dir = root({ ".git", "package.json" }) or vim.fn.getcwd(),
				capabilities = caps,
			})
		end,
	})

	vim.api.nvim_create_autocmd("FileType", {
		pattern = { "css", "scss", "less" },
		callback = function()
			start_server({
				name = "cssls",
				cmd = { "vscode-css-language-server", "--stdio" },
				root_dir = root({ ".git", "package.json" }) or vim.fn.getcwd(),
				capabilities = caps,
			})
		end,
	})
end
return M
