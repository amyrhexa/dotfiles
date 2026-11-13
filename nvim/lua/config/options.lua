local opt = vim.opt

-- UI
opt.number = true
opt.relativenumber = true
opt.mouse = "a"
opt.termguicolors = true
opt.title = true
opt.cursorline = true
opt.signcolumn = "yes"
opt.scrolloff = 8
opt.sidescrolloff = 8
opt.wrap = false
opt.splitright = true
opt.splitbelow = true
opt.showmode = false
opt.pumheight = 12
opt.winborder = "rounded"

-- Clipboard: requires wl-clipboard on Wayland.
opt.clipboard = "unnamedplus"

-- Editing
opt.expandtab = true
opt.shiftwidth = 4
opt.tabstop = 4
opt.softtabstop = 4
opt.autoindent = true
opt.smartindent = false
opt.breakindent = true
opt.virtualedit = "block"

-- Search
opt.ignorecase = true
opt.smartcase = true
opt.hlsearch = true
opt.incsearch = true
opt.inccommand = "split"

-- Files and undo
opt.backup = false
opt.writebackup = false
opt.swapfile = false
opt.undofile = true
opt.undolevels = 10000
opt.updatetime = 250

-- Input
opt.timeout = true
opt.timeoutlen = 400
opt.ttimeoutlen = 10
opt.backspace = { "indent", "eol", "start" }

-- Whitespace
opt.list = true
opt.listchars = {
  tab = "» ",
  trail = "·",
  nbsp = "␣",
  extends = "›",
  precedes = "‹",
}

-- Diff
opt.diffopt:append("linematch:60")

-- Reduce startup noise without hiding useful errors.
opt.shortmess:append({ I = true })

require("theme.nord").setup()
