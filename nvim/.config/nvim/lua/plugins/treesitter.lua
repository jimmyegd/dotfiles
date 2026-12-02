return {
  {
    "nvim-treesitter/nvim-treesitter-textobjects",
    dependencies = { "nvim-treesitter/nvim-treesitter" },
    -- Se cargará justo después de abrir cualquier archivo
    event = "BufReadPost", 
    config = function()
      -- Ejecutamos un pcall seguro. Si el módulo físico no se encuentra,
      -- Neovim NO se romperá y nos dejará usar la consola para instalarlo.
      local ok, ts_repeat_move = pcall(require, "nvim-treesitter.textobjects.repeatable_move")
      if not ok then return end

      -- Mapeos oficiales para repetir los movimientos
      vim.keymap.set({ "n", "x", "o" }, ";", ts_repeat_move.repeat_last_move_next, { desc = "Repetir sig. movimiento" })
      vim.keymap.set({ "n", "x", "o" }, ",", ts_repeat_move.repeat_last_move_previous, { desc = "Repetir ant. movimiento" })

      -- Opcional: Hacer que f, F, t, T nativos también se repitan con ; y ,
      vim.keymap.set({ "n", "x", "o" }, "f", ts_repeat_move.builtin_f_expr, { expr = true })
      vim.keymap.set({ "n", "x", "o" }, "F", ts_repeat_move.builtin_F_expr, { expr = true })
      vim.keymap.set({ "n", "x", "o" }, "t", ts_repeat_move.builtin_t_expr, { expr = true })
      vim.keymap.set({ "n", "x", "o" }, "T", ts_repeat_move.builtin_T_expr, { expr = true })
    end,
  },
}

