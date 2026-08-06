local M = {}

local configured = false
local prefix = "<leader>q"

local function notify(message, level)
  vim.notify(message, level or vim.log.levels.INFO, { title = "Flutter/Dart" })
end

local function command(name)
  return function()
    if vim.fn.exists(":" .. name) ~= 2 then
      notify(name .. " is not available; initialize flutter-tools from a Dart buffer first", vim.log.levels.WARN)
      return
    end
    vim.cmd(name)
  end
end

local function method(name)
  return function()
    local fn = vim.lsp.buf[name]
    if fn then
      fn()
    else
      notify("This LSP method is not available", vim.log.levels.WARN)
    end
  end
end

local function is_mapped(mode, lhs, bufnr)
  local ok, mappings = pcall(vim.keymap.get, mode, lhs, { buffer = bufnr })
  if ok and #mappings > 0 then
    return true
  end
  ok, mappings = pcall(vim.keymap.get, mode, lhs)
  return ok and #mappings > 0
end

local function set_keymap(mode, lhs, rhs, desc, bufnr)
  local modes = type(mode) == "table" and mode or { mode }
  for _, current_mode in ipairs(modes) do
    if is_mapped(current_mode, lhs, bufnr) then
      notify("Skipping conflicting mapping " .. lhs .. " (" .. current_mode .. ")", vim.log.levels.WARN)
    else
      vim.keymap.set(current_mode, lhs, rhs, {
        buffer = bufnr,
        desc = desc,
        remap = false,
        silent = true,
      })
    end
  end
end

local function register_which_key()
  local ok, which_key = pcall(require, "which-key")
  if not ok then
    return
  end

  which_key.add({
    { prefix, group = "Flutter/Dart IDE" },
    { prefix .. "f", group = "Flutter" },
    { prefix .. "d", group = "Debug" },
    { prefix .. "t", group = "Testing" },
    { prefix .. "l", group = "LSP/refactors" },
    { prefix .. "lw", group = "Wrap widget" },
    { prefix .. "le", group = "Extract" },
    { prefix .. "e", group = "Diagnostics" },
    { prefix .. "s", group = "Search/navigation" },
    { prefix .. "r", group = "Run/build/tasks" },
  })
end

local function register_buffer(bufnr)
  if vim.b[bufnr].skullmag_flutter_keys then
    return
  end
  vim.b[bufnr].skullmag_flutter_keys = true

  local flutter = require("skullmag.flutter")
  local dart = require("skullmag.dart")
  local dap = require("skullmag.dap")
  local telescope = require("telescope.builtin")

  -- Flutter lifecycle, devices, SDKs, logs and project tools.
  set_keymap("n", prefix .. "fr", command("FlutterRun"), "Run Flutter application", bufnr)
  set_keymap("n", prefix .. "fd", command("FlutterDebug"), "Debug Flutter application", bufnr)
  set_keymap("n", prefix .. "fa", command("FlutterAttach"), "Attach to a Flutter application", bufnr)
  set_keymap("n", prefix .. "fq", command("FlutterQuit"), "Stop Flutter application", bufnr)
  set_keymap("n", prefix .. "fh", command("FlutterReload"), "Hot reload Flutter application", bufnr)
  set_keymap("n", prefix .. "fH", command("FlutterRestart"), "Hot restart Flutter application", bufnr)
  set_keymap("n", prefix .. "fR", command("FlutterRestart"), "Restart Flutter application", bufnr)
  set_keymap("n", prefix .. "fD", command("FlutterDevices"), "Select Flutter device", bufnr)
  set_keymap("n", prefix .. "fE", command("FlutterEmulators"), "Launch Flutter emulator", bufnr)
  set_keymap("n", prefix .. "fS", flutter.select_fvm_sdk, "Select Flutter SDK with FVM", bufnr)
  set_keymap("n", prefix .. "fc", flutter.open_telescope_commands, "Open Flutter command menu", bufnr)
  set_keymap("n", prefix .. "fl", command("FlutterLogToggle"), "Open Flutter logs", bufnr)
  set_keymap("n", prefix .. "fo", command("FlutterOutlineToggle"), "Toggle Flutter outline", bufnr)
  set_keymap("n", prefix .. "fV", command("FlutterDevTools"), "Start Flutter DevTools", bufnr)
  set_keymap("n", prefix .. "fv", command("FlutterOpenDevTools"), "Open Flutter DevTools", bufnr)
  set_keymap("n", prefix .. "fi", command("FlutterInspectWidget"), "Toggle Flutter widget inspector", bufnr)
  set_keymap("n", prefix .. "fP", command("FlutterPubGet"), "Run flutter pub get", bufnr)
  set_keymap("n", prefix .. "fU", command("FlutterPubUpgrade"), "Run flutter pub upgrade", bufnr)

  -- DAP controls. flutter-tools registers the Dart/Flutter adapter and launch
  -- configurations when it resolves the SDK for this project.
  set_keymap("n", prefix .. "dc", function() require("dap").continue() end, "Start or continue debugging", bufnr)
  set_keymap("n", prefix .. "dP", function() require("dap").pause() end, "Pause debugging", bufnr)
  set_keymap("n", prefix .. "dB", function() require("dap").toggle_breakpoint() end, "Toggle breakpoint", bufnr)
  set_keymap("n", prefix .. "dC", dap.set_conditional_breakpoint, "Set conditional breakpoint", bufnr)
  set_keymap("n", prefix .. "dL", dap.set_log_point, "Set log point", bufnr)
  set_keymap("n", prefix .. "dE", dap.toggle_breakpoints, "Enable or disable all breakpoints", bufnr)
  set_keymap("n", prefix .. "dS", dap.set_exception_breakpoints, "Configure exception breakpoints", bufnr)
  set_keymap("n", prefix .. "do", function() require("dap").step_over() end, "Step over", bufnr)
  set_keymap("n", prefix .. "di", function() require("dap").step_into() end, "Step into", bufnr)
  set_keymap("n", prefix .. "dO", function() require("dap").step_out() end, "Step out", bufnr)
  set_keymap("n", prefix .. "dG", function() require("dap").run_to_cursor() end, "Run to cursor", bufnr)
  set_keymap("n", prefix .. "dR", function() require("dap").restart() end, "Restart debug session", bufnr)
  set_keymap("n", prefix .. "dT", function() require("dap").terminate() end, "Terminate debug session", bufnr)
  set_keymap("n", prefix .. "dA", function() require("dap").run_last() end, "Run last debug configuration", bufnr)
  set_keymap("n", prefix .. "du", dap.toggle_ui, "Toggle DAP UI", bufnr)
  set_keymap("n", prefix .. "dw", function() dap.float_element("watches") end, "Open DAP watches", bufnr)
  set_keymap("n", prefix .. "dv", function() dap.float_element("scopes") end, "Open DAP variables and scopes", bufnr)
  set_keymap("n", prefix .. "ds", function() dap.float_element("stacks") end, "Open DAP stack frames", bufnr)
  set_keymap("n", prefix .. "db", function() dap.float_element("breakpoints") end, "Open DAP breakpoints", bufnr)
  set_keymap("n", prefix .. "dx", dap.open_repl, "Open DAP REPL", bufnr)
  set_keymap({ "n", "x" }, prefix .. "de", dap.eval, "Evaluate expression in DAP", bufnr)

  -- Neotest controls and result consumers.
  set_keymap("n", prefix .. "tn", command("FlutterTestNearest"), "Run nearest test", bufnr)
  set_keymap("n", prefix .. "tf", command("FlutterTestFile"), "Run current test file", bufnr)
  set_keymap("n", prefix .. "ta", command("FlutterTestAll"), "Run all project tests", bufnr)
  set_keymap("n", prefix .. "tl", command("FlutterTestLast"), "Run last test again", bufnr)
  set_keymap("n", prefix .. "td", command("FlutterTestDebugNearest"), "Debug nearest test", bufnr)
  set_keymap("n", prefix .. "tD", command("FlutterTestDebugFile"), "Debug current test file", bufnr)
  set_keymap("n", prefix .. "tx", command("FlutterTestStop"), "Stop running test", bufnr)
  set_keymap("n", prefix .. "to", command("FlutterTestOutput"), "Open test output", bufnr)
  set_keymap("n", prefix .. "ts", command("FlutterTestSummary"), "Toggle test summary", bufnr)
  set_keymap("n", prefix .. "tp", command("FlutterTestOutputPanel"), "Toggle test output panel", bufnr)
  set_keymap("n", prefix .. "tj", command("FlutterTestNextFailed"), "Jump to next failed test", bufnr)
  set_keymap("n", prefix .. "tk", command("FlutterTestPrevFailed"), "Jump to previous failed test", bufnr)

  -- Dart LSP navigation, actions, formatting and Flutter refactors.
  set_keymap("n", prefix .. "lh", method("hover"), "Show Dart hover documentation", bufnr)
  set_keymap("n", prefix .. "ls", method("signature_help"), "Show Dart signature help", bufnr)
  set_keymap("n", prefix .. "ld", method("definition"), "Go to Dart definition", bufnr)
  set_keymap("n", prefix .. "lD", method("declaration"), "Go to Dart declaration", bufnr)
  set_keymap("n", prefix .. "lt", method("type_definition"), "Go to Dart type definition", bufnr)
  set_keymap("n", prefix .. "li", method("implementation"), "Go to Dart implementation", bufnr)
  set_keymap("n", prefix .. "lr", method("references"), "Find Dart references", bufnr)
  set_keymap("n", prefix .. "ln", method("rename"), "Rename Dart symbol", bufnr)
  set_keymap("n", prefix .. "lf", dart.format, "Format Dart buffer", bufnr)
  set_keymap("n", prefix .. "la", dart.code_action, "Open Dart code actions and assists", bufnr)
  set_keymap({ "n", "x" }, prefix .. "lo", dart.organize_imports, "Organize Dart imports", bufnr)
  set_keymap({ "n", "x" }, prefix .. "lx", dart.fix_all, "Fix all supported Dart issues", bufnr)
  set_keymap("n", prefix .. "lA", function()
    dart.code_action({ context = { only = { "refactor", "quickfix", "source" } } })
  end, "Open Dart refactors and assists", bufnr)
  set_keymap("n", prefix .. "lF", function() vim.cmd("DartFormatToggle") end, "Toggle Dart format on save", bufnr)

  set_keymap("n", prefix .. "lww", function() dart.named_action({ "wrap with widget" }, "refactor") end, "Wrap with widget", bufnr)
  set_keymap("n", prefix .. "lwc", function() dart.named_action({ "wrap with center" }) end, "Wrap with Center", bufnr)
  set_keymap("n", prefix .. "lwp", function() dart.named_action({ "wrap with padding" }) end, "Wrap with Padding", bufnr)
  set_keymap("n", prefix .. "lwC", function() dart.named_action({ "wrap with container" }) end, "Wrap with Container", bufnr)
  set_keymap("n", prefix .. "lwr", function() dart.named_action({ "wrap with row" }) end, "Wrap with Row", bufnr)
  set_keymap("n", prefix .. "lwl", function() dart.named_action({ "wrap with column" }) end, "Wrap with Column", bufnr)
  set_keymap("n", prefix .. "lws", function() dart.named_action({ "wrap with" }) end, "Wrap with selected widget", bufnr)
  set_keymap("n", prefix .. "lex", function() dart.named_action({ "extract widget" }) end, "Extract widget", bufnr)
  set_keymap("n", prefix .. "lem", function() dart.named_action({ "extract method" }) end, "Extract method", bufnr)
  set_keymap("n", prefix .. "lel", function() dart.named_action({ "extract local variable", "extract variable" }) end, "Extract local variable", bufnr)
  set_keymap("n", prefix .. "lxw", function() dart.named_action({ "remove widget" }) end, "Remove widget", bufnr)
  set_keymap("n", prefix .. "lxc", function() dart.named_action({ "convert to stateful", "convert to stateless" }) end, "Convert Stateless/StatefulWidget", bufnr)
  set_keymap("n", prefix .. "lmu", function() dart.named_action({ "move widget up", "move up" }) end, "Move widget up", bufnr)
  set_keymap("n", prefix .. "lmd", function() dart.named_action({ "move widget down", "move down" }) end, "Move widget down", bufnr)

  -- Diagnostics, fuzzy navigation and native project access.
  set_keymap("n", prefix .. "el", function() vim.diagnostic.open_float(nil, { focus = true }) end, "Show line diagnostics", bufnr)
  set_keymap("n", prefix .. "en", vim.diagnostic.goto_next, "Go to next diagnostic", bufnr)
  set_keymap("n", prefix .. "ep", vim.diagnostic.goto_prev, "Go to previous diagnostic", bufnr)
  set_keymap("n", prefix .. "eb", function() telescope.diagnostics({ bufnr = 0 }) end, "Browse buffer diagnostics", bufnr)
  set_keymap("n", prefix .. "ew", function() telescope.diagnostics() end, "Browse workspace diagnostics", bufnr)
  set_keymap("n", prefix .. "et", function() vim.cmd("TroubleToggle") end, "Toggle diagnostics list", bufnr)

  set_keymap("n", prefix .. "sf", telescope.find_files, "Find project files", bufnr)
  set_keymap("n", prefix .. "sg", telescope.live_grep, "Search project text", bufnr)
  set_keymap("n", prefix .. "sw", telescope.grep_string, "Search word under cursor", bufnr)
  set_keymap("n", prefix .. "sd", telescope.lsp_document_symbols, "Search document symbols", bufnr)
  set_keymap("n", prefix .. "ss", telescope.lsp_workspace_symbols, "Search workspace symbols", bufnr)
  set_keymap("n", prefix .. "sr", telescope.lsp_references, "Search LSP references", bufnr)
  set_keymap("n", prefix .. "si", telescope.lsp_implementations, "Search LSP implementations", bufnr)
  set_keymap("n", prefix .. "se", vim.cmd.Ex, "Open project file explorer", bufnr)
  set_keymap("n", prefix .. "sb", telescope.buffers, "Browse open buffers", bufnr)

  set_keymap("n", prefix .. "rc", command("FlutterClean"), "Run flutter clean", bufnr)
  set_keymap("n", prefix .. "rg", command("FlutterBuildRunner"), "Run build_runner code generation", bufnr)
  set_keymap("n", prefix .. "ra", command("FlutterAnalyze"), "Run flutter analyze", bufnr)
  set_keymap("n", prefix .. "rt", function()
    require("skullmag.terminal").open_shell({ title = "Flutter project shell" })
  end, "Open floating project terminal", bufnr)
end

function M.setup()
  if configured then
    return
  end
  configured = true

  register_which_key()

  local group = vim.api.nvim_create_augroup("SkullmagFlutterDartMappings", { clear = true })
  vim.api.nvim_create_autocmd("FileType", {
    group = group,
    pattern = "dart",
    callback = function(args)
      register_buffer(args.buf)
    end,
  })

  if vim.bo.filetype == "dart" then
    register_buffer(0)
  end
end

return M
