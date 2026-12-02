
-- Ensure this block is within your plugin definition for "neovim/nvim-lspconfig"
-- If you are creating a new file, wrap this in a return {} block:
return {
  "neovim/nvim-lspconfig",
  config = function()
    -- Get the lspconfig library
    local lspconfig = require("lspconfig")

    -- Get the list of default configurations
    local configs = require("lspconfig.configs")

    -- Define our custom server if it's not already defined
    if not configs.neocmakelsp then
      configs.neocmakelsp = {
        default_config = {
          -- The command to run your compiled executable
          cmd = {
            "/data/data/com.termux/files/home/neocmakelsp/target/release/neocmakelsp"
          },
          -- The filetypes this LSP should activate for
          filetypes = { "cmake" },
          -- The root directory identifier for a CMake project
          root_dir = lspconfig.util.root_pattern("CMakeLists.txt", ".git"),
          settings = {},
        },
      }
    end

    -- Now, set up the server like any other LSP
    lspconfig.neocmakelsp.setup({})
  end,
}
--
-- return {
--   {
--     "neovim/nvim-lspconfig",
--     opts = {
--       servers = {
--         -- ... other server configs
--         neocmakelsp = {
--           cmd = {  "/data/data/com.termux/files/home/neocmakelsp/target/release/neocmakelsp"  },
--         },
--         lua_ls = {
--           -- Disable Mason for lua_ls
--           mason = false,
--
--           -- You might explicitly set the command, though often not necessary if
--           -- 'lua-language-server' is in your PATH after pkg install
--           cmd = { "lua-language-server" },
--
--           settings = {
--             Lua = {
--               workspace = {
--                 checkThirdParty = false,
--               },
--               telemetry = {
--                 enable = false,
--               },
--               -- Add any other specific lua_ls settings you need
--             },
--           },
--         },
--       },
--     },
--   },
--
-- }
--
-- -- If you are modifying an existing lspconfig definition:
-- -- return 
-- -- {
-- --   "neovim/nvim-lspconfig",
-- --   opts = {
-- --     servers = {
-- --       -- ... other server configs
-- --       lua_ls = {
-- --         -- Disable Mason for lua_ls
-- --         mason = false,
-- --
-- --         -- Explicitly set the command to the one installed by pkg
-- --         cmd = { "lua-language-server" },
-- --
-- --         settings = {
-- --           Lua = {
-- --             workspace = {
-- --               checkThirdParty = false,
-- --             },
-- --             telemetry = {
-- --               enable = false,
-- --             },
-- --             -- Add any other specific lua_ls settings you need
-- --           },
-- --         },
-- --       },
-- --     },
-- --   },
-- -- }
