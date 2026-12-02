return {
  {
    "yetone/avante.nvim",
    event = "VeryLazy",
    version = false,
    build = "make BUILD_FROM_SOURCE=true",

    opts = {
      provider = "openrouter",
  providers = {
    openrouter = {
      __inherited_from = "openai",
      endpoint = "https://openrouter.ai/api/v1",
      api_key_name = "OPENROUTER_API_KEY",
      model = "openrouter/free",
      timeout = 60000,
      extra_request_headers = {
        ["HTTP-Referer"] = "https://github.com/yetone/avante.nvim",
        ["X-Title"] = "avante.nvim",
      },
    },
    openrouter_llama = {       -- segunda entrada, mismo backend
      __inherited_from = "openai",
      endpoint = "https://openrouter.ai/api/v1",
      api_key_name = "OPENROUTER_API_KEY",
      -- model = "recursive/flint-v1.0:free",
      model = "meta-llama/llama-3.1-8b-instruct:free",
      timeout = 60000,
    },
    openrouter_glm = {            -- tercera entrada
      __inherited_from = "openai",
      endpoint = "https://openrouter.ai/api/v1",
      api_key_name = "OPENROUTER_API_KEY",
      model = "z-ai/glm-4.5-air:free",
      timeout = 60000,
    },
    gemini = {
      model = "gemini-2.5-flash",
      api_key_name = "GEMINI_API_KEY",
      timeout = 30000,
    },
  },
      behaviour = {
        auto_suggestions = false,
        auto_set_highlight_group = true,
        auto_set_keymaps = true,
        auto_apply_diff_after_generation = true,
        support_paste_from_clipboard = true,
      },

      mappings = {
        diff = {
          ours = "co",
          theirs = "ct",
          all_theirs = "ca",
          both = "cb",
          cursor = "cc",
          next = "]x",
          prev = "[x",
        },
        suggestion = {
          accept = "<M-l>",
          next = "<M-]>",
          prev = "<M-[>",
          dismiss = "<C-]>",
        },
        jump = {
          next = "]]",
          prev = "[[",
        },
        submit = {
          normal = "<CR>",
          insert = "<C-s>",
        },
      },

      hints = { enabled = true },

      windows = {
        position = "right",
        wrap = true,
        width = 30,
        sidebar_header = {
          align = "center",
          rounded = true,
        },
      },

      highlights = {
        diff = {
          current = "DiffText",
          incoming = "DiffAdd",
        },
      },

      diff = {
        autojump = true,
        list_opener = "copen",
      },
    },

    dependencies = {
      "nvim-lua/plenary.nvim",
      "MunifTanjim/nui.nvim",
      "stevearc/dressing.nvim",
      "nvim-telescope/telescope.nvim",
      "hrsh7th/nvim-cmp",
      "ibhagwan/fzf-lua",
      "nvim-tree/nvim-web-devicons",
      {
            "ColinKennedy/mega.cmdparse",
            dependencies = {
                "ColinKennedy/mega.logging",
            },
      },
      {
        "HakonHarnes/img-clip.nvim",
        event = "VeryLazy",
      },
      {
        "MeanderingProgrammer/render-markdown.nvim",
        ft = { "markdown", "Avante" },
      },
    },
  },
}
