return {
  "nvim-treesitter/nvim-treesitter",
  branch = "master",
  build = ":TSUpdate",
  config = function()
    require("nvim-treesitter.configs").setup({
      ensure_installed = { "python", "lua", "bash", "json", "yaml", "markdown", "markdown_inline" },
      highlight = { enable = true },
      indent = { enable = true },
    })
    require("core.treesitter_compat").register_nvim_011_directives()
  end,
}
