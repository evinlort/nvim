return {
  {
    "rmagatti/auto-session",
    lazy = false,

    keys = {
      {
        "<leader>wr",
        "<cmd>AutoSession restore<CR>",
        desc = "Restore current project session",
      },
      {
        "<leader>ws",
        "<cmd>AutoSession save<CR>",
        desc = "Save current project session",
      },
      {
        "<leader>wS",
        "<cmd>AutoSession search<CR>",
        desc = "Search sessions",
      },
      {
        "<leader>wd",
        "<cmd>AutoSession delete<CR>",
        desc = "Delete current project session",
      },
    },

    opts = {
      auto_save = true,
      auto_restore = true,
      auto_create = true,

      lazy_support = true,
      resolve_symlinks = true,

      args_allow_single_directory = true,
      args_allow_files_auto_save = false,

      close_unsupported_windows = true,
      continue_restore_on_error = true,

      suppressed_dirs = {
        "~/",
        "~/Downloads",
        "/",
      },

      bypass_save_filetypes = {
        "NvimTree",
        "TelescopePrompt",
        "lazy",
        "mason",
        "checkhealth",
      },

      close_filetypes_on_save = {
        "NvimTree",
        "TelescopePrompt",
        "lazy",
        "mason",
        "checkhealth",
      },
    },
  },
}
