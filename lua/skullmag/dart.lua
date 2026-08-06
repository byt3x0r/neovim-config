local M = {}

local configured = false
local format_group

local function notify(message, level)
  vim.notify(message, level or vim.log.levels.INFO, { title = "Dart" })
end

local function has_client(method)
  return #vim.lsp.get_clients({ bufnr = 0, method = method }) > 0
end

function M.format(opts)
  opts = opts or {}
  if not has_client("textDocument/formatting") then
    if not opts.quiet then
      notify("No Dart formatter is attached to this buffer", vim.log.levels.WARN)
    end
    return
  end

  vim.lsp.buf.format({
    async = opts.async == true,
    timeout_ms = opts.timeout_ms or 3000,
    filter = function(client)
      return client.name == "dartls" or client:supports_method("textDocument/formatting")
    end,
  })
end

local function action_title_matches(action, patterns)
  local title = type(action) == "table" and action.title or nil
  if type(title) ~= "string" then
    return false
  end

  title = title:lower()
  for _, pattern in ipairs(patterns or {}) do
    if title:find(pattern, 1, true) then
      return true
    end
  end
  return false
end

function M.code_action(opts)
  if not has_client("textDocument/codeAction") then
    notify("No Dart code-action client is attached to this buffer", vim.log.levels.WARN)
    return
  end
  vim.lsp.buf.code_action(opts)
end

function M.named_action(patterns, kind)
  local opts = {
    apply = true,
    filter = function(action)
      return action_title_matches(action, patterns)
    end,
  }
  if kind then
    opts.context = { only = { kind } }
  end
  M.code_action(opts)
end

function M.organize_imports()
  M.code_action({
    apply = true,
    context = { only = { "source.organizeImports" } },
  })
end

function M.fix_all()
  M.code_action({
    apply = true,
    context = { only = { "source.fixAll" } },
  })
end

function M.toggle_format_on_save()
  vim.g.flutter_format_on_save = vim.g.flutter_format_on_save == false
  local state = vim.g.flutter_format_on_save and "enabled" or "disabled"
  notify("Format on save " .. state)
end

local function setup_buffer_options(bufnr)
  vim.bo[bufnr].expandtab = true
  vim.bo[bufnr].shiftwidth = 2
  vim.bo[bufnr].tabstop = 2
  vim.bo[bufnr].softtabstop = 2
  vim.bo[bufnr].textwidth = 120
  vim.bo[bufnr].commentstring = "//%s"

  vim.wo[0].foldlevel = 99
  vim.wo[0].foldenable = false
  if vim.treesitter and vim.treesitter.foldexpr then
    vim.wo[0].foldmethod = "expr"
    vim.wo[0].foldexpr = "v:lua.vim.treesitter.foldexpr()"
  end
  if vim.fn.exists("*nvim_treesitter#indent") == 1 then
    vim.bo[bufnr].indentexpr = "nvim_treesitter#indent()"
  end
end

function M.setup()
  if configured then
    return
  end
  configured = true

  if vim.g.flutter_format_on_save == nil then
    vim.g.flutter_format_on_save = true
  end

  format_group = vim.api.nvim_create_augroup("SkullmagDartFormatting", { clear = true })

  vim.api.nvim_create_autocmd("FileType", {
    group = format_group,
    pattern = "dart",
    callback = function(args)
      setup_buffer_options(args.buf)
    end,
  })

  vim.api.nvim_create_autocmd("BufWritePre", {
    group = format_group,
    pattern = "*.dart",
    callback = function()
      if vim.g.flutter_format_on_save ~= false then
        M.format({ quiet = true })
      end
    end,
  })

  vim.api.nvim_create_user_command("DartFormat", function()
    M.format()
  end, { desc = "Format the current Dart buffer with dartls" })

  vim.api.nvim_create_user_command("DartFormatToggle", function()
    M.toggle_format_on_save()
  end, { desc = "Toggle Dart format on save" })
end

return M
