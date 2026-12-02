-- Guard markdown linting until markdownlint is installed (kickstart.plugins.lint).
local lint = require 'lint'

local function markdownlint_ready() return vim.fn.executable 'markdownlint' == 1 end

local function update_markdown_linter()
  if markdownlint_ready() then
    lint.linters_by_ft.markdown = { 'markdownlint' }
  else
    lint.linters_by_ft.markdown = nil
  end
end

update_markdown_linter()

if not markdownlint_ready() then vim.schedule(function()
  pcall(function() require('mason-registry').get_package('markdownlint'):install() end)
end) end

vim.api.nvim_create_autocmd('User', {
  pattern = 'MasonInstallCompleted',
  callback = function(ev)
    if ev.data and ev.data.package_name == 'markdownlint' then update_markdown_linter() end
  end,
})
