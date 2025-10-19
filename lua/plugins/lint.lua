local M = {}
function M.setup()
  local lint = require("lint")

  lint.linters_by_ft = {
    javascript = { "eslint_d" },
    typescript = { "eslint_d" },
    javascriptreact = { "eslint_d" },
    typescriptreact = { "eslint_d" },
    python = { "ruff" },
    sh = { "shellcheck" },
    bash = { "shellcheck" },
    markdown = { "markdownlint" },
  }

  local grp = vim.api.nvim_create_augroup("nvim-lint",  { clear = true })
  vim.api.nvim_create_autocmd({ "BufWritePost", "BufEnter", "InsertLeave" }, {
    group = grp,
    callback = function()
        lint.try_lint()
    end,
  })

  vim.api.nvim_create_user_command("Lint", function()
    lint.try_lint()
  end, {})
end
return M
