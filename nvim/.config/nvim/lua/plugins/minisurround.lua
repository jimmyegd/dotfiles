return
  {
    {
    "nvim-mini/mini.surround",
    recommended = true,
    keys = function(_, keys)
      -- Populate the keys based on the user's options
      local opts = LazyVim.opts("mini.surround")
      local mappings = {
        { opts.mappings.add, desc = "Add Surrounding", mode = { "n", "v" } },
        { opts.mappings.delete, desc = "Delete Surrounding" },
        { opts.mappings.find, desc = "Find Right Surrounding" },
        { opts.mappings.find_left, desc = "Find Left Surrounding" },
        { opts.mappings.highlight, desc = "Highlight Surrounding" },
        { opts.mappings.replace, desc = "Replace Surrounding" },
        { opts.mappings.update_n_lines, desc = "Update `MiniSurround.config.n_lines`" },
      }
      mappings = vim.tbl_filter(function(m)
        return m[1] and #m[1] > 0
      end, mappings)
      return vim.list_extend(mappings, keys)
    end,
    opts = {
      mappings = {
        add = "gSa", -- Add surrounding in Normal and Visual modes
        delete = "gSd", -- Delete surrounding
        find = "gSf", -- Find surrounding (to the right)
        find_left = "gSF", -- Find surrounding (to the left)
        highlight = "gSh", -- Highlight surrounding
        replace = "gSr", -- Replace surrounding
        update_n_lines = "gSn", -- Update `n_lines`
        },
      },
    },
  }
