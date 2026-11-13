local nord = require("theme.nord")

return {
  { "nvim-tree/nvim-web-devicons", lazy = true },
  {
    "nvim-lualine/lualine.nvim",
    event = "VeryLazy",
    dependencies = { "nvim-tree/nvim-web-devicons" },
    opts = {
      options = {
        theme = nord.lualine_theme,
        component_separators = "",
        section_separators = "",
        globalstatus = true,
      },
      sections = {
        lualine_a = { "mode" },
        lualine_b = { "branch", "diff", "diagnostics" },
        lualine_c = { { "filename", path = 1 } },
        lualine_x = { "encoding", "fileformat", "filetype" },
        lualine_y = { "progress" },
        lualine_z = { "location" },
      },
    },
  },
  {
    "nvim-tree/nvim-tree.lua",
    cmd = { "NvimTreeToggle", "NvimTreeFocus", "NvimTreeFindFile" },
    dependencies = { "nvim-tree/nvim-web-devicons" },
    opts = {
      sync_root_with_cwd = true,
      respect_buf_cwd = true,
      view = { width = 32 },
      renderer = { highlight_git = true },
      filters = {
        dotfiles = false,
        custom = {
          "^\\.git$", "^__pycache__$", "^\\.pytest_cache$",
          "^\\.mypy_cache$", "^\\.ruff_cache$", "^\\.venv$",
          "^node_modules$",
        },
      },
    },
  },
  {
    "akinsho/toggleterm.nvim",
    version = "*",
    cmd = { "ToggleTerm", "TermExec" },
    opts = {
      size = 15,
      hide_numbers = true,
      shade_terminals = false,
      start_in_insert = true,
      persist_size = true,
      direction = "float",
      float_opts = { border = "rounded" },
    },
  },
  {
    "folke/which-key.nvim",
    event = "VeryLazy",
    opts = {
      preset = "modern",
      spec = {
        { "<leader>b", group = "Buffer" },
        { "<leader>d", group = "Diagnostics" },
        { "<leader>f", group = "Find" },
        { "<leader>g", group = "Git" },
        { "<leader>h", group = "Git hunk" },
        { "<leader>m", group = "Format" },
        { "<leader>p", group = "Python" },
        { "<leader>t", group = "Test / terminal" },
      },
    },
  },
}
