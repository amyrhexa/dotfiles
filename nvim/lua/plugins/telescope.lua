return {
  "nvim-telescope/telescope.nvim",
  cmd = "Telescope",
  dependencies = {
    "nvim-lua/plenary.nvim",
    { "nvim-telescope/telescope-fzf-native.nvim", build = "make" },
  },
  config = function()
    require("telescope").setup({
      defaults = {
        prompt_prefix = " ",
        selection_caret = " ",
        path_display = { "smart" },
        file_ignore_patterns = {
          "%.git/", "node_modules/", "%.venv/", "venv/",
          "__pycache__/", "%.pytest_cache/", "%.mypy_cache/",
          "%.ruff_cache/", "%.ipynb_checkpoints/", "dist/", "build/",
        },
        sorting_strategy = "ascending",
        layout_config = { prompt_position = "top" },
      },
    })
    pcall(require("telescope").load_extension, "fzf")
  end,
}
