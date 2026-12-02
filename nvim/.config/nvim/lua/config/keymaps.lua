-- Keymaps are automatically loaded on the VeryLazy event
-- Default keymaps that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/keymaps.lua
-- Add any additional keymaps here
-- vim.keymap.set("i","jmain","public static void",{desc="Main java"})
-- vim.cmd('abb jmain public static void')
-- vim.cmd('map ;; gSa}{gSr{"')
-- Wipeout buffer: lo borra y no queda en recientes
vim.keymap.set("n", "<leader>bw", "<cmd>bwipeout<CR>", { desc = "Wipeout buffer" })
vim.keymap.set("n", "<leader>aP", "<cmd>AvanteSwitchProvider<CR>", { desc = "Avante: Cambiar Proveedor" })


-- -- Bonus: Guardar + Wipeout + Siguiente de quickfix
-- vim.keymap.set("n", "]q", function()
--   vim.cmd("w")         -- guarda
--   vim.cmd("bwipeout")  -- mata buffer
--   vim.cmd("cnext")     -- siguiente de la quickfix
-- end, { desc = "Guardar, cerrar y siguiente qf" })
-- Refrescar quickfix con la última búsqueda
vim.keymap.set("n", "<leader>qr", function()
  vim.cmd("w") -- guarda el archivo actual
  vim.cmd("silent grep! " .. vim.fn.getreg("/")) -- re-ejecuta última búsqueda
  vim.cmd("copen")
end, { desc = "Refresh Quickfix" })

-- Atajo para copiar una línea al portapapeles de Windows (Netcat)
-- Presiona <leader>y (Espacio + y) en modo normal
vim.keymap.set('n', '<leader>y', '"+yy', { desc = 'Copiar al portapapeles de PC' })

-- Si quieres copiar una selección visual al portapapeles de Windows
vim.keymap.set('v', '<leader>y', '"+y', { desc = 'Copiar selección a PC' })


local function copy_to_tmux()
  vim.cmd("'<,'>w !tmux load-buffer -")
  vim.notify("Copiado a buffer de tmux", vim.log.levels.INFO)
end

vim.keymap.set('v', '<leader>Y', copy_to_tmux, { desc = "Copiar a buffer tmux" })


-- Borrar sin tocar registros con <leader>d
vim.keymap.set({"n", "v"}, "<leader>d", '"_d', { desc = "Borrar sin guardar" })

-- La x normal que no guarde nada
vim.keymap.set("n", "x", '"_x', { desc = "Borrar caracter sin guardar" })
vim.keymap.set("n", "X", '"_X', { desc = "Borrar caracter anterior sin guardar" })

-- Cambiar sin guardar
vim.keymap.set({"n", "v"}, "<leader>c", '"_c', { desc = "Cambiar sin guardar" })


