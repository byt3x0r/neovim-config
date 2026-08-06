local M = {}

local configured = false

local function notify(message, level)
  vim.notify(message, level or vim.log.levels.INFO, { title = "Flutter" })
end

local function project_root()
  local ok, lsp = pcall(require, "flutter-tools.lsp")
  if ok and lsp.get_project_root_dir then
    local root = lsp.get_project_root_dir()
    if root and root ~= "" then
      return root
    end
  end
  return vim.fs.root(0, { "pubspec.yaml", ".git" }) or vim.fn.getcwd()
end

local function create_command(name, callback, opts)
  if vim.fn.exists(":" .. name) == 2 then
    return
  end
  vim.api.nvim_create_user_command(name, callback, opts or {})
end

local function with_sdk(callback)
  local ok, executable = pcall(require, "flutter-tools.executable")
  if not ok then
    notify("flutter-tools could not load its SDK resolver", vim.log.levels.ERROR)
    return
  end

  executable.get(function(paths)
    if not paths then
      notify("Flutter/Dart SDK not found in PATH, FVM, or flutter-tools lookup", vim.log.levels.WARN)
      return
    end
    callback(paths)
  end)
end

local function open_sdk_task(label, binary, args)
  with_sdk(function(paths)
    local command = paths[binary]
    if not command or command == "" then
      notify("No " .. binary:gsub("_bin$", "") .. " executable was found", vim.log.levels.WARN)
      return
    end
    local argv = { command }
    vim.list_extend(argv, args or {})
    require("skullmag.terminal").open(argv, {
      cwd = project_root(),
      title = label,
    })
  end)
end

local function call_command(name, args)
  if vim.fn.exists(":" .. name) ~= 2 then
    notify(name .. " is not available yet; enter a Dart buffer once to initialize flutter-tools", vim.log.levels.WARN)
    return
  end
  local command = ":" .. name
  if args and #args > 0 then
    command = command .. " " .. table.concat(vim.tbl_map(vim.fn.shellescape, args), " ")
  end
  vim.cmd(command)
end

local function build_runner_args(args)
  if not args or #args == 0 then
    return { "run", "build_runner", "build", "--delete-conflicting-outputs" }
  end

  local runner_args = { "run", "build_runner" }
  vim.list_extend(runner_args, args)
  if args[1] == "build" and not vim.tbl_contains(args, "--delete-conflicting-outputs") then
    table.insert(runner_args, "--delete-conflicting-outputs")
  end
  return runner_args
end

function M.open_command_menu()
  local actions = {
    { "Run application", function() call_command("FlutterRun") end },
    { "Debug application", function() call_command("FlutterDebug") end },
    { "Attach to application", function() call_command("FlutterAttach") end },
    { "Select device", function() call_command("FlutterDevices") end },
    { "Launch emulator", function() call_command("FlutterEmulators") end },
    { "Hot reload", function() call_command("FlutterReload") end },
    { "Hot restart", function() call_command("FlutterRestart") end },
    { "Stop application", function() call_command("FlutterQuit") end },
    { "Flutter logs", function() call_command("FlutterLogToggle") end },
    { "Flutter outline", function() call_command("FlutterOutlineToggle") end },
    { "Flutter DevTools", function() call_command("FlutterDevTools") end },
    { "Open DevTools", function() call_command("FlutterOpenDevTools") end },
    { "Inspect widget", function() call_command("FlutterInspectWidget") end },
    { "Pub get", function() call_command("FlutterPubGet") end },
    { "Pub upgrade", function() call_command("FlutterPubUpgrade") end },
    { "Flutter clean", function() call_command("FlutterClean") end },
    { "Flutter analyze", function() call_command("FlutterAnalyze") end },
    { "Build runner", function() call_command("FlutterBuildRunner") end },
    { "Test nearest", function() call_command("FlutterTestNearest") end },
    { "Test current file", function() call_command("FlutterTestFile") end },
    { "Test all", function() call_command("FlutterTestAll") end },
  }

  vim.ui.select(actions, {
    prompt = "Flutter/Dart command",
    format_item = function(item)
      return item[1]
    end,
  }, function(item)
    if item then
      item[2]()
    end
  end)
end

function M.open_telescope_commands()
  local ok, telescope = pcall(require, "telescope")
  if ok then
    pcall(telescope.load_extension, "flutter")
    local extension = telescope.extensions and telescope.extensions.flutter
    if extension and extension.commands then
      extension.commands()
      return
    end
  end
  M.open_command_menu()
end

function M.select_fvm_sdk()
  if vim.fn.executable("fvm") ~= 1 then
    notify("FVM is not installed or not in PATH", vim.log.levels.WARN)
    return
  end
  local ok, telescope = pcall(require, "telescope")
  if ok then
    pcall(telescope.load_extension, "flutter")
    local extension = telescope.extensions and telescope.extensions.flutter
    if extension and extension.fvm then
      extension.fvm()
      return
    end
  end
  notify("The flutter-tools FVM picker is unavailable", vim.log.levels.WARN)
end

function M.setup()
  if configured then
    return
  end
  configured = true

  local lsp = require("skullmag.lsp")
  lsp.setup()
  require("skullmag.dart").setup()
  require("skullmag.snippets").setup()

  require("flutter-tools").setup({
    fvm = true,
    ui = {
      border = "rounded",
      notification_style = "native",
    },
    widget_guides = {
      enabled = true,
      debug = false,
    },
    closing_tags = {
      enabled = true,
      highlight = "Comment",
      prefix = "// ",
      priority = 10,
    },
    debugger = {
      enabled = true,
      exception_breakpoints = {},
      evaluate_to_string_in_debug_views = true,
    },
    outline = {
      auto_open = false,
      open_cmd = "botright 30vnew",
    },
    dev_log = {
      enabled = true,
      notify_errors = true,
      open_cmd = "botright 15split",
      focus_on_open = true,
    },
    dev_tools = {
      autostart = false,
      auto_open_browser = false,
    },
    lsp = {
      capabilities = lsp.capabilities,
      on_attach = lsp.on_attach,
      settings = {
        showTodos = true,
        completeFunctionCalls = true,
        enableSnippets = true,
        updateImportsOnRename = true,
        renameFilesWithClasses = "prompt",
        lineLength = 120,
      },
    },
  })

  -- flutter-tools normally starts on BufEnter. When lazy-loading from the
  -- current buffer's FileType event, that BufEnter may already have happened.
  -- Replay it once so commands, DAP setup, and widget guides are ready now.
  if vim.bo.filetype == "dart" or vim.fn.expand("%:t") == "pubspec.yaml" then
    vim.schedule(function()
      if vim.api.nvim_buf_is_valid(0) then
        vim.api.nvim_exec_autocmds("BufEnter", { buffer = 0, modeline = false })
      end
    end)
  end

  create_command("FlutterClean", function()
    open_sdk_task("Flutter clean", "flutter_bin", { "clean" })
  end, { desc = "Run flutter clean in the project root" })

  create_command("FlutterAnalyze", function(data)
    local args = { "analyze" }
    vim.list_extend(args, data.fargs)
    open_sdk_task("Flutter analyze", "flutter_bin", args)
  end, { nargs = "*", desc = "Run flutter analyze in the project root" })

  create_command("FlutterBuildRunner", function(data)
    open_sdk_task("Dart build runner", "dart_bin", build_runner_args(data.fargs))
  end, { nargs = "*", desc = "Run Dart build_runner code generation" })

  create_command("FlutterCodegen", function(data)
    open_sdk_task("Dart code generation", "dart_bin", build_runner_args(data.fargs))
  end, { nargs = "*", desc = "Run Dart code generation" })

  create_command("FlutterTerminal", function()
    require("skullmag.terminal").open_shell({ cwd = project_root(), title = "Flutter project shell" })
  end, { desc = "Open a floating project terminal" })

  create_command("FlutterCommandMenu", function()
    M.open_command_menu()
  end, { desc = "Open the Flutter/Dart command menu" })

  vim.schedule(function()
    local ok, telescope = pcall(require, "telescope")
    if ok then
      pcall(telescope.load_extension, "flutter")
    end
  end)
end

return M
