local M = {}

local configured = false
local saved_breakpoints

local function notify(message, level)
  vim.notify(message, level or vim.log.levels.INFO, { title = "Dart/Flutter DAP" })
end

function M.setup()
  if configured then
    return
  end

  local ok, dap = pcall(require, "dap")
  if not ok then
    notify("nvim-dap is unavailable; debugging commands will stay disabled", vim.log.levels.WARN)
    return
  end
  configured = true

  local dapui_ok, dapui = pcall(require, "dapui")
  if dapui_ok then
    dapui.setup({
      layouts = {
        {
          elements = { "scopes", "stacks", "breakpoints", "watches" },
          size = 0.25,
          position = "left",
        },
        {
          elements = { "repl", "console" },
          size = 0.25,
          position = "bottom",
        },
      },
      floating = {
        border = "rounded",
        mappings = {
          close = { "q", "<Esc>" },
        },
      },
      controls = {
        enabled = false,
      },
    })

    dap.listeners.before.attach.skullmag_dapui = function()
      dapui.open()
    end
    dap.listeners.before.launch.skullmag_dapui = function()
      dapui.open()
    end
    dap.listeners.before.event_terminated.skullmag_dapui = function()
      dapui.close()
    end
    dap.listeners.before.event_exited.skullmag_dapui = function()
      dapui.close()
    end
  end

  local virtual_text_ok, virtual_text = pcall(require, "nvim-dap-virtual-text")
  if virtual_text_ok then
    virtual_text.setup({
      enabled = true,
      enabled_commands = true,
      highlight_changed_variables = true,
      show_stop_reason = true,
      commented = false,
      virt_text_pos = "eol",
      all_frames = false,
    })
  end

  vim.fn.sign_define("DapBreakpoint", {
    text = "●",
    texthl = "DiagnosticSignError",
    linehl = "",
    numhl = "",
  })
  vim.fn.sign_define("DapBreakpointCondition", {
    text = "◆",
    texthl = "DiagnosticSignWarn",
    linehl = "",
    numhl = "",
  })
  vim.fn.sign_define("DapLogPoint", {
    text = "◆",
    texthl = "DiagnosticSignInfo",
    linehl = "",
    numhl = "",
  })
  vim.fn.sign_define("DapStopped", {
    text = "▶",
    texthl = "DiagnosticSignWarn",
    linehl = "Visual",
    numhl = "",
  })
end

function M.toggle_breakpoints()
  local ok, dap = pcall(require, "dap")
  local bp_ok, breakpoints = pcall(require, "dap.breakpoints")
  if not ok or not bp_ok then
    notify("nvim-dap is unavailable", vim.log.levels.WARN)
    return
  end

  if saved_breakpoints then
    for bufnr, entries in pairs(saved_breakpoints) do
      for _, breakpoint in ipairs(entries) do
        breakpoints.set({
          condition = breakpoint.condition,
          hit_condition = breakpoint.hitCondition,
          log_message = breakpoint.logMessage,
        }, bufnr, breakpoint.line)
      end
    end
    saved_breakpoints = nil
    notify("DAP breakpoints enabled")
    return
  end

  local current = breakpoints.get()
  if vim.tbl_isempty(current) then
    notify("No DAP breakpoints to disable", vim.log.levels.INFO)
    return
  end

  saved_breakpoints = vim.deepcopy(current)
  dap.clear_breakpoints()
  notify("DAP breakpoints disabled")
end

function M.set_conditional_breakpoint()
  local dap = require("dap")
  vim.ui.input({ prompt = "Breakpoint condition: " }, function(condition)
    if condition and condition ~= "" then
      dap.set_breakpoint(condition)
    end
  end)
end

function M.set_log_point()
  local dap = require("dap")
  vim.ui.input({ prompt = "Log message: " }, function(message)
    if message and message ~= "" then
      dap.set_breakpoint(nil, nil, message)
    end
  end)
end

function M.set_exception_breakpoints()
  local dap = require("dap")
  vim.ui.input({ prompt = "Exception filters (comma separated, empty for none): " }, function(value)
    local filters = {}
    if value and value ~= "" then
      filters = vim.tbl_filter(function(item)
        return item ~= ""
      end, vim.split(value, ",", { trimempty = true }))
    end
    dap.set_exception_breakpoints(filters)
  end)
end

function M.toggle_ui()
  local ok, dapui = pcall(require, "dapui")
  if ok then
    dapui.toggle()
  else
    notify("nvim-dap-ui is unavailable", vim.log.levels.WARN)
  end
end

function M.float_element(name)
  local ok, dapui = pcall(require, "dapui")
  if ok then
    dapui.float_element(name, { border = "rounded" })
  else
    notify("nvim-dap-ui is unavailable", vim.log.levels.WARN)
  end
end

function M.eval()
  local ok, dapui = pcall(require, "dapui")
  if ok then
    dapui.eval()
  else
    notify("nvim-dap-ui is unavailable", vim.log.levels.WARN)
  end
end

function M.open_repl()
  local ok, dap = pcall(require, "dap")
  if ok then
    dap.repl.open()
  else
    notify("nvim-dap is unavailable", vim.log.levels.WARN)
  end
end

return M
