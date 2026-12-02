return {
  -- Configuración DAP para PHP con Xdebug
  {
    "mfussenegger/nvim-dap",
    dependencies = {
      "rcarriga/nvim-dap-ui",
      "theHamsta/nvim-dap-virtual-text",
      "jay-babu/mason-nvim-dap.nvim",
    },
    config = function()
      local dap = require("dap")
      local dapui = require("dapui")

      -- Configurar el adapter PHP
      -- En Termux, Mason instala el php-debug-adapter aquí:
      local mason_path = vim.fn.stdpath("data") .. "/mason/packages/php-debug-adapter"
      local adapter_path = mason_path .. "/extension/out/phpDebug.js"

      -- Si no existe vía Mason, usa una ruta alternativa
      if vim.fn.filereadable(adapter_path) == 0 then
        -- Intenta con la ruta de npm global o manual
        adapter_path = vim.fn.expand("~/.local/share/nvim/mason/packages/php-debug-adapter/extension/out/phpDebug.js")
      end

      dap.adapters.php = {
        type = "executable",
        command = "node",
        args = { adapter_path },
      }

      -- Configuraciones de debug para PHP
      dap.configurations.php = {
        {
          type = "php",
          request = "launch",
          name = "Listen for Xdebug",
          port = 9003,
          -- Para desarrollo local en Termux, no necesitas pathMappings
          -- Si usas contenedores o paths remotos, descomenta y ajusta:
          -- pathMappings = {
          --   ["/var/www/html"] = "${workspaceFolder}",
          -- },
        },
        {
          type = "php",
          request = "launch",
          name = "Launch current script",
          program = "${file}",
          cwd = "${fileDirname}",
          port = 9003,
        },
      }

      -- Configurar UI de DAP
      dapui.setup()

      -- Auto-abrir/cerrar UI
      dap.listeners.after.event_initialized["dapui_config"] = function()
        dapui.open({})
      end
      dap.listeners.before.event_terminated["dapui_config"] = function()
        dapui.close({})
      end
      dap.listeners.before.event_exited["dapui_config"] = function()
        dapui.close({})
      end

      -- Keymaps personalizadas (LazyVim ya trae algunas, pero estas son útiles)
      vim.keymap.set("n", "<F5>", dap.continue, { desc = "Debug: Continue" })
      vim.keymap.set("n", "<F10>", dap.step_over, { desc = "Debug: Step Over" })
      vim.keymap.set("n", "<F11>", dap.step_into, { desc = "Debug: Step Into" })
      vim.keymap.set("n", "<F12>", dap.step_out, { desc = "Debug: Step Out" })
      vim.keymap.set("n", "<Leader>db", dap.toggle_breakpoint, { desc = "Debug: Toggle Breakpoint" })
      vim.keymap.set("n", "<Leader>dB", function()
        dap.set_breakpoint(vim.fn.input("Condition: "))
      end, { desc = "Debug: Conditional Breakpoint" })
      vim.keymap.set("n", "<Leader>du", dapui.toggle, { desc = "Debug: Toggle UI" })
      vim.keymap.set("n", "<Leader>dr", dap.repl.toggle, { desc = "Debug: Toggle REPL" })
      vim.keymap.set("n", "<Leader>dl", dap.run_last, { desc = "Debug: Run Last" })
      vim.keymap.set("n", "<Leader>dS", dap.terminate, { desc = "Debug: Stop" })
      vim.keymap.set("n", "<Leader>de", dapui.eval, { desc = "Debug: Eval" })

      -- Excepciones por defecto
      dap.defaults.php.exception_breakpoints = { "Warning", "Error", "Exception" }
    end,
  },

  -- Configurar Mason para instalar el php-debug-adapter automáticamente
  {
    "jay-babu/mason-nvim-dap.nvim",
    dependencies = {
      "mason-org/mason.nvim",
      "mfussenegger/nvim-dap",
    },
    opts = {
      handlers = {},
      ensure_installed = {
        "php-debug-adapter",
      },
      automatic_installation = true,
    },
  },

  -- Texto virtual inline (opcional pero útil)
  {
    "theHamsta/nvim-dap-virtual-text",
    opts = {
      enabled = true,
      enabled_commands = true,
      highlight_changed_variables = true,
      highlight_new_as_changed = false,
      show_stop_reason = true,
      commented = false,
      virt_text_pos = "eol",
    },
  },
}

