local M = {}

local function is_executable(path)
  return path and vim.fn.executable(path) == 1
end

local function executable_in(prefix)
  if not prefix or prefix == "" then
    return nil
  end
  local candidate = prefix .. "/bin/python"
  if is_executable(candidate) then
    return candidate
  end
  candidate = prefix .. "/bin/python3"
  if is_executable(candidate) then
    return candidate
  end
  return nil
end

function M.interpreter(target)
  local start
  if type(target) == "string" and target ~= "" then
    start = vim.fn.isdirectory(target) == 1 and target or vim.fs.dirname(target)
  else
    local bufnr = target or 0
    local file = vim.api.nvim_buf_get_name(bufnr)
    start = file ~= "" and vim.fs.dirname(file) or vim.fn.getcwd()
  end

  -- Respect an explicitly activated environment first.
  local active = executable_in(vim.env.VIRTUAL_ENV) or executable_in(vim.env.CONDA_PREFIX)
  if active then
    return active
  end

  -- Then look for a project-local environment (including common uv layout).
  local venv = vim.fs.find({ ".venv", "venv", "env" }, {
    path = start,
    upward = true,
    type = "directory",
    limit = 1,
  })[1]

  if venv then
    local candidate = executable_in(venv)
    if candidate then
      return candidate
    end
  end

  if is_executable("python3") then
    return vim.fn.exepath("python3")
  end
  if is_executable("python") then
    return vim.fn.exepath("python")
  end
  return nil
end

function M.run()
  local bufnr = vim.api.nvim_get_current_buf()
  local file = vim.api.nvim_buf_get_name(bufnr)

  if file == "" or vim.bo[bufnr].buftype ~= "" then
    vim.notify("Save a Python file before running it.", vim.log.levels.WARN)
    return
  end
  if vim.bo[bufnr].filetype ~= "python" then
    vim.notify("Current buffer is not a Python file.", vim.log.levels.WARN)
    return
  end

  vim.cmd("write")
  local python = M.interpreter(bufnr)
  if not python then
    vim.notify(
      "No Python interpreter found on PATH or in the project environment.",
      vim.log.levels.ERROR
    )
    return
  end

  local root = vim.fs.root(bufnr, {
    "pyproject.toml",
    "uv.lock",
    "pytest.ini",
    "setup.cfg",
    "setup.py",
    "tox.ini",
    ".git",
  }) or vim.fs.dirname(file)

  -- Use a fresh, ephemeral buffer so it doesn't inherit Python filetype or clutter the buffer list.
  vim.cmd("botright 12new")
  local term_buf = vim.api.nvim_get_current_buf()
  vim.bo[term_buf].filetype = ""
  vim.bo[term_buf].swapfile = false
  vim.bo[term_buf].buflisted = false
  vim.bo[term_buf].bufhidden = "wipe"
  vim.keymap.set("n", "q", "<cmd>close<CR>", {
    buffer = term_buf,
    silent = true,
    desc = "Close Python runner",
  })

  local job = vim.fn.jobstart({ python, file }, {
    term = true,
    cwd = root,
    on_exit = function(_, code)
      vim.schedule(function()
        if vim.api.nvim_buf_is_valid(term_buf) then
          vim.notify(("Python process exited with code %d"):format(code))
        end
      end)
    end,
  })

  if job <= 0 then
    vim.notify("Could not start the Python process.", vim.log.levels.ERROR)
    return
  end

  vim.bo[term_buf].filetype = ""
  vim.cmd("startinsert")
end

function M.select_interpreter_info()
  local interpreter = M.interpreter(0)
  vim.notify(interpreter or "No Python interpreter found.", vim.log.levels.INFO)
end

return M
