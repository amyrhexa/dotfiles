local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"

if not vim.uv.fs_stat(lazypath) then
  local result = vim.system({
    "git", "clone", "--filter=blob:none", "--branch=stable",
    "https://github.com/folke/lazy.nvim.git", lazypath,
  }, { text = true }):wait()

  if result.code ~= 0 then
    error("Could not install lazy.nvim:\n" .. (result.stderr or result.stdout or "unknown error"))
  end
end

vim.opt.rtp:prepend(lazypath)

require("lazy").setup("plugins", {
  defaults = { lazy = true },
  rocks = { enabled = false },
  install = { colorscheme = { "nord-dark" } },
  ui = { border = "rounded" },
  checker = { enabled = false, notify = false },
  change_detection = { enabled = true, notify = false },
  performance = {
    rtp = {
      disabled_plugins = {
        "gzip", "tarPlugin", "tohtml", "tutor", "zipPlugin",
      },
    },
  },
})
