return {
  {
    "mbbill/undotree",
    cmd = "UndotreeToggle",
    keys = {
      { "<leader>ut", "<cmd>UndotreeToggle<cr>", desc = "Toggle Undo Tree" },
    },
    config = function()
      -- Opcional: Hacer que el historial de cambios sea persistente
      -- Esto guarda el historial incluso si cierras y vuelves a abrir Neovim
      vim.opt.undofile = true
    end,
  },
}

