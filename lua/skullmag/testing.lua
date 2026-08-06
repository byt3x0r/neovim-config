local M = {}

local configured = false

local function root_dir()
  return vim.fs.root(0, { "pubspec.yaml", ".git" }) or vim.fn.getcwd()
end

local function test_command()
  local root = vim.fs.root(0, { "pubspec.yaml" })
  if root and vim.fn.executable("fvm") == 1 and vim.uv.fs_stat(vim.fs.joinpath(root, ".fvm", "flutter_sdk")) then
    return "fvm flutter"
  end
  if vim.fn.executable("flutter") == 1 then
    return "flutter"
  end
  return "dart"
end

local function create_command(name, callback, opts)
  if vim.fn.exists(":" .. name) == 2 then
    return
  end
  vim.api.nvim_create_user_command(name, callback, opts or {})
end

function M.setup()
  if configured then
    return
  end
  configured = true

  local neotest = require("neotest")
  neotest.setup({
    adapters = {
      require("neotest-dart")({
        command = test_command(),
        use_lsp = true,
      }),
    },
    floating = {
      border = "rounded",
    },
    output = {
      open_on_run = "short",
    },
    output_panel = {
      enabled = true,
      open = "botright split | resize 15",
    },
    quickfix = {
      enabled = true,
      open = false,
    },
    status = {
      enabled = true,
      virtual_text = true,
      signs = true,
    },
  })

  create_command("FlutterTestNearest", function()
    neotest.run.run()
  end, { desc = "Run the nearest Dart or Flutter test" })
  create_command("FlutterTestFile", function()
    neotest.run.run(vim.fn.expand("%:p"))
  end, { desc = "Run the current Dart or Flutter test file" })
  create_command("FlutterTestAll", function()
    neotest.run.run({ root_dir(), suite = true })
  end, { desc = "Run all Dart or Flutter tests in the project" })
  create_command("FlutterTestLast", function()
    neotest.run.run_last()
  end, { desc = "Run the last Dart or Flutter test again" })
  create_command("FlutterTestDebugNearest", function()
    neotest.run.run({ strategy = "dap" })
  end, { desc = "Debug the nearest Dart or Flutter test" })
  create_command("FlutterTestDebugFile", function()
    neotest.run.run({ vim.fn.expand("%:p"), strategy = "dap" })
  end, { desc = "Debug the current Dart or Flutter test file" })
  create_command("FlutterTestStop", function()
    neotest.run.stop()
  end, { desc = "Stop the running Dart or Flutter test" })
  create_command("FlutterTestOutput", function()
    neotest.output.open({ enter = true })
  end, { desc = "Open Dart or Flutter test output" })
  create_command("FlutterTestSummary", function()
    neotest.summary.toggle()
  end, { desc = "Toggle the Dart or Flutter test summary" })
  create_command("FlutterTestOutputPanel", function()
    neotest.output_panel.toggle()
  end, { desc = "Toggle the Dart or Flutter test output panel" })
  create_command("FlutterTestNextFailed", function()
    neotest.jump.next({ status = "failed" })
  end, { desc = "Jump to the next failed Dart or Flutter test" })
  create_command("FlutterTestPrevFailed", function()
    neotest.jump.prev({ status = "failed" })
  end, { desc = "Jump to the previous failed Dart or Flutter test" })
end

return M
