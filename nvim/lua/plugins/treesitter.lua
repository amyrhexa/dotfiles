return {
  {
    "nvim-treesitter/nvim-treesitter",
    branch = "main",
    lazy = false,
    build = ":TSUpdate",
    config = function()
      require("nvim-treesitter").install({
        "python", "lua", "vim", "vimdoc", "query",
        "markdown", "markdown_inline", "json", "yaml",
        "toml", "bash", "diff",
      })

      vim.treesitter.language.register("json", "jsonc")

      vim.api.nvim_create_autocmd("FileType", {
        group = vim.api.nvim_create_augroup("TreesitterStart", { clear = true }),
        callback = function(ev)
          if not vim.b[ev.buf].large_file then
            pcall(vim.treesitter.start, ev.buf)
          end
        end,
      })
    end,
  },
}
