local M = {}

local state = {
  buf = nil,
  win = nil,
  job = nil,
}

local function notify(message, level)
  vim.notify(message, level or vim.log.levels.INFO, { title = "Flutter terminal" })
end

local function is_open()
  return state.win and vim.api.nvim_win_is_valid(state.win)
end

function M.close(force)
  if state.job and state.job > 0 and force then
    pcall(vim.fn.jobstop, state.job)
  end
  if is_open() then
    pcall(vim.api.nvim_win_close, state.win, true)
  end
  state.win = nil
  state.buf = nil
  state.job = nil
end

local function dimensions()
  return {
    width = math.max(1, math.floor(vim.o.columns * 0.84)),
    height = math.max(1, math.floor(vim.o.lines * 0.72)),
  }
end

function M.open(command, opts)
  opts = opts or {}
  if is_open() then
    vim.api.nvim_set_current_win(state.win)
    return state.buf
  end

  local size = dimensions()
  local buf = vim.api.nvim_create_buf(false, true)
  state.buf = buf

  vim.bo[buf].bufhidden = "wipe"
  vim.bo[buf].swapfile = false
  vim.bo[buf].filetype = "flutter-terminal"
  pcall(vim.api.nvim_buf_set_name, buf, opts.title or "Flutter terminal")

  state.win = vim.api.nvim_open_win(buf, true, {
    relative = "editor",
    width = size.width,
    height = size.height,
    row = math.floor((vim.o.lines - size.height) / 2) - 1,
    col = math.floor((vim.o.columns - size.width) / 2),
    style = "minimal",
    border = "rounded",
    title = opts.title or " Flutter ",
    title_pos = "center",
  })

  local function close_terminal()
    M.close(true)
  end

  vim.keymap.set("n", "q", close_terminal, { buffer = buf, silent = true, desc = "Close floating terminal" })
  vim.keymap.set("n", "<Esc>", close_terminal, { buffer = buf, silent = true, desc = "Close floating terminal" })
  vim.keymap.set("t", "<C-q>", [[<C-\><C-n>]], {
    buffer = buf,
    silent = true,
    desc = "Leave floating terminal input",
  })

  local job = vim.fn.termopen(command, {
    cwd = opts.cwd or vim.fn.getcwd(),
    on_exit = function(_, code)
      vim.schedule(function()
        state.job = nil
        if opts.on_exit then
          opts.on_exit(code)
        elseif code == 0 then
          notify((opts.title or "Command") .. " finished")
        else
          notify((opts.title or "Command") .. " exited with code " .. code, vim.log.levels.WARN)
        end
      end)
    end,
  })

  if job <= 0 then
    notify("Could not start the command", vim.log.levels.ERROR)
    M.close()
    return nil
  end

  state.job = job
  vim.cmd("startinsert")
  return buf
end

function M.open_shell(opts)
  opts = vim.tbl_extend("keep", opts or {}, { title = "Project shell" })
  return M.open(vim.o.shell, opts)
end

return M
