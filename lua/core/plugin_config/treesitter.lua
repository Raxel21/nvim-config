require'nvim-treesitter.config'.setup {
  ensure_installed = { "c", "lua", "rust", "ruby", "vim", "html" },

  sync_install = false,
  auto_install = true,
  highlight = {
    enable = true,
  },
  indent = {
    enable = true,
  },
}
