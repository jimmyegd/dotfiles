return {
  {
    "mattn/emmet-vim",
    lazy = false,
  },
  {
    "neovim/nvim-lspconfig",
    opts = {
      servers = {
        emmet_ls = {
          filetypes = { "html", "css", "javascript", "php" },
        },
      },
    },
  },
  -- ... other plugins ...
}
