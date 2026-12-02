return {
  -- 1. Tu configuración actual de CodeCompanion
  {
    "olimorris/codecompanion.nvim",
    dependencies = {
      "nvim-lua/plenary.nvim",
      "nvim-treesitter/nvim-treesitter",
    },
    opts = {
      adapters = {
        llama_local = function()
          return require("codecompanion.adapters").extend("openai_compatible", {
            env = {
              url = "http://127.0.0.1:8080",
              api_key = "Termux",
              chat_url = "/v1/chat/completions",
            },
            schema = {
              model = {
                default = "qwen-coder", 
              },
            },
          })
        end,
      },
      strategies = {
        chat = { adapter = "llama_local" },
        inline = { adapter = "llama_local" },
        agent = { adapter = "llama_local" },
      },
      display = {
        chat = {
          window = {
            layout = "float",
          },
        },
      },
    }
  },
  
  -- 2. El parche para que Blink.cmp no lance errores
  {
    "saghen/blink.cmp",
    opts = function(_, opts)
      -- Aseguramos que las tablas existan
      opts.sources = opts.sources or {}
      opts.sources.default = opts.sources.default or {}
      opts.sources.providers = opts.sources.providers or {}
      
      -- Agregamos codecompanion a la lista de autocompletado
      table.insert(opts.sources.default, "codecompanion")
      
      -- Registramos el proveedor
      opts.sources.providers.codecompanion = {
        name = "CodeCompanion",
        module = "codecompanion.providers.completion.blink",
      }
    end,
  }
}

