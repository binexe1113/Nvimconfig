local config = function()
  -- 1. Protected Call: Safely check if the plugin is available
  local status_ok, configs = pcall(require, "nvim-treesitter.configs")
  if not status_ok then
    return -- If not found, stop here so Neovim can open and install it
  end

  configs.setup({
    indent = {
      enable = true,
    },
    -- Note: This usually requires the 'windwp/nvim-ts-autotag' plugin to work
    autotag = {
      enable = true,
    },
    ensure_installed = {
      "c",
      "cpp",
      "latex",
      "bibtex",
      "rust",
      "html",
      "css",
      "javascript",
      "python",
      "yaml",
      "bash",
      "markdown",
      "lua",
      "markdown_inline",
      "regex",
      "vim",
    },
    auto_install = true,
    highlight = {
      enable = true,
      additional_vim_regex_highlighting = true,
    },
  })
end

return {
  'nvim-treesitter/nvim-treesitter',
  lazy = false,
  build = ":TSUpdate", -- 2. Added build step (Crucial for Treesitter)
  config = config,
}
