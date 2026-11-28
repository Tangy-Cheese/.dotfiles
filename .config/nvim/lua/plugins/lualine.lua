return {
  {
    "nvim-lualine/lualine.nvim",
    event = "VeryLazy",
    opts = {
      options = {
        theme = (function()
          local a = { fg = "#000000", bg = "#ffffff", gui = "bold" }
          local b = { fg = "#ffffff", bg = "#2a2a2a" }
          local c = { fg = "#d0d0d0", bg = "#111111" }
          local mode = { a = a, b = b, c = c }
          return {
            normal = mode,
            insert = { a = { fg = "#000000", bg = "#aaaaaa", gui = "bold" }, b = b, c = c },
            visual = { a = { fg = "#000000", bg = "#888888", gui = "bold" }, b = b, c = c },
            replace = { a = { fg = "#ffffff", bg = "#444444", gui = "bold" }, b = b, c = c },
            command = mode,
            inactive = { a = c, b = c, c = { fg = "#666666", bg = "#111111" } },
          }
        end)(),
        globalstatus = false,

        section_separators = { left = "", right = "" },
        component_separators = { left = "", right = "" },
      },

      sections = {
        lualine_a = {
          {
            "mode"
          },
        },

        lualine_b = { "branch", "diff" },

        lualine_c = {
          {
            "filename",
            path = 1,
          },
        },

        lualine_x = { "diagnostics", "filetype" },

        lualine_y = { "progress" },

        lualine_z = {
          {
            "location"
          },
        },
      },

      inactive_sections = {
        lualine_a = {},
        lualine_b = {},
        lualine_c = { { "filename", path = 1 } },
        lualine_x = { "location" },
        lualine_y = {},
        lualine_z = {},
      },
    },
  },
}
