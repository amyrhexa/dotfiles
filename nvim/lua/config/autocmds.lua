local api = vim.api

-- Highlight yanked text.
api.nvim_create_autocmd("TextYankPost", {
  group = api.nvim_create_augroup("YankHighlight", { clear = true }),
  callback = function()
    vim.hl.hl_op({ higroup = "IncSearch", timeout = 150 })
  end,
})

-- Large files: avoid expensive syntax trees, undo files, and swap files.
local max_file_size = 1.5 * 1024 * 1024

api.nvim_create_autocmd("BufReadPre", {
  group = api.nvim_create_augroup("LargeFileGuard", { clear = true }),
  callback = function(ev)
    local name = api.nvim_buf_get_name(ev.buf)
    local stat = name ~= "" and vim.uv.fs_stat(name) or nil

    if stat and stat.size > max_file_size then
      vim.b[ev.buf].large_file = true
      vim.bo[ev.buf].undofile = false
      vim.bo[ev.buf].swapfile = false
      vim.bo[ev.buf].syntax = ""
      vim.wo.foldmethod = "manual"
      vim.wo.spell = false
      vim.wo.wrap = false
    end
  end,
})

-- Filetype buffer options (runs after built-in ftplugins so settings stick).
api.nvim_create_autocmd("FileType", {
  group = api.nvim_create_augroup("FiletypeOptions", { clear = true }),
  callback = function(ev)
    vim.opt_local.formatoptions:remove({ "o", "r" })

    local ft = vim.bo[ev.buf].filetype
    if ft == "python" then
      vim.bo[ev.buf].expandtab = true
      vim.bo[ev.buf].shiftwidth = 4
      vim.bo[ev.buf].tabstop = 4
      vim.bo[ev.buf].softtabstop = 4
    elseif ft == "markdown" then
      vim.bo[ev.buf].expandtab = true
      vim.bo[ev.buf].shiftwidth = 2
      vim.bo[ev.buf].tabstop = 2
      vim.bo[ev.buf].softtabstop = 2
    end
  end,
})

-- Keep prose window options scoped to non-large Markdown buffers so they don't leak.
api.nvim_create_autocmd({ "BufWinEnter", "FileType" }, {
  group = api.nvim_create_augroup("MarkdownWindowOptions", { clear = true }),
  callback = function(ev)
    if api.nvim_get_current_buf() ~= ev.buf or vim.bo[ev.buf].buftype ~= "" then
      return
    end
    local is_prose = vim.bo[ev.buf].filetype == "markdown" and not vim.b[ev.buf].large_file
    vim.wo.wrap = is_prose
    vim.wo.linebreak = is_prose
    vim.wo.spell = is_prose
  end,
})

api.nvim_create_autocmd("VimResized", {
  group = api.nvim_create_augroup("ResizeSplits", { clear = true }),
  callback = function()
    vim.cmd("tabdo wincmd =")
  end,
})

local restore_cursor_exclude = { gitcommit = true, gitrebase = true }

api.nvim_create_autocmd("BufReadPost", {
  group = api.nvim_create_augroup("RestoreCursor", { clear = true }),
  callback = function(ev)
    if vim.bo[ev.buf].buftype ~= "" or restore_cursor_exclude[vim.bo[ev.buf].filetype] then
      return
    end
    local mark = api.nvim_buf_get_mark(ev.buf, '"')
    if mark[1] > 0 and mark[1] <= api.nvim_buf_line_count(ev.buf) then
      pcall(api.nvim_win_set_cursor, 0, mark)
    end
  end,
})

api.nvim_create_autocmd("FileType", {
  group = api.nvim_create_augroup("QuickClose", { clear = true }),
  pattern = { "help", "qf", "lspinfo", "checkhealth", "man", "notify" },
  callback = function(ev)
    vim.bo[ev.buf].buflisted = false
    vim.keymap.set("n", "q", "<cmd>close<CR>", {
      buffer = ev.buf,
      silent = true,
    })
  end,
})
