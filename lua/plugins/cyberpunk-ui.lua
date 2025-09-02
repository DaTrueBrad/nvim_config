return {
  -- Enhanced Lualine with TokyoNight cyberpunk theme
  {
    "nvim-lualine/lualine.nvim",
    opts = {
      options = {
        theme = "tokyonight", -- Back to TokyoNight theme
        component_separators = { left = "▎", right = "▎" },
        section_separators = { left = "", right = "" },
        globalstatus = true,
        disabled_filetypes = { statusline = { "dashboard", "alpha" } },
      },
      sections = {
        lualine_a = {
          {
            "mode",
            fmt = function(str)
              return "⚡ " .. str
            end,
          },
        },
        lualine_b = {
          { "branch", icon = "🔥" },
          {
            "diff",
            symbols = { added = "💚 ", modified = "💙 ", removed = "💔 " },
          },
        },
        lualine_c = {
          {
            "filename",
            path = 1,
            symbols = { modified = "🔴", readonly = "🔒", unnamed = "👻" },
          },
        },
        lualine_x = {
          {
            "diagnostics",
            symbols = { error = "💀 ", warn = "⚠️ ", info = "ℹ️ ", hint = "💡 " },
          },
          "encoding",
          "fileformat",
          "filetype",
        },
        lualine_y = { "progress" },
        lualine_z = {
          {
            "location",
            fmt = function(str)
              return "🎯 " .. str
            end,
          },
        },
      },
    },
  },

  -- Cyberpunk dashboard
  {
    "nvimdev/dashboard-nvim",
    opts = {
      theme = "doom",
      config = {
        header = {
          "                                                     ",
          "  ███╗   ██╗███████╗ ██████╗ ██╗   ██╗██╗███╗   ███╗ ",
          "  ████╗  ██║██╔════╝██╔═══██╗██║   ██║██║████╗ ████║ ",
          "  ██╔██╗ ██║█████╗  ██║   ██║██║   ██║██║██╔████╔██║ ",
          "  ██║╚██╗██║██╔══╝  ██║   ██║╚██╗ ██╔╝██║██║╚██╔╝██║ ",
          "  ██║ ╚████║███████╗╚██████╔╝ ╚████╔╝ ██║██║ ╚═╝ ██║ ",
          "  ╚═╝  ╚═══╝╚══════╝ ╚═════╝   ╚═══╝  ╚═╝╚═╝     ╚═╝ ",
          "                                                     ",
          "              🚀 CYBER TERMINAL ACTIVATED 🚀          ",
          "                                                     ",
        },
        center = {
          {
            icon = "🔥 ",
            desc = "Recently opened files                   ",
            key = "r",
            keymap = "SPC f r",
            action = "lua require('telescope.builtin').oldfiles()",
          },
          {
            icon = "🎯 ",
            desc = "Find File                               ",
            key = "f",
            keymap = "SPC f f",
            action = "lua require('telescope.builtin').find_files()",
          },
          {
            icon = "💚 ",
            desc = "New File                                ",
            key = "n",
            keymap = "SPC f n",
            action = "enew",
          },
          {
            icon = "🔍 ",
            desc = "Live Grep                               ",
            key = "g",
            keymap = "SPC f g",
            action = "lua require('telescope.builtin').live_grep()",
          },
          {
            icon = "⚙️ ",
            desc = "Config                                  ",
            key = "c",
            keymap = "SPC f c",
            action = "edit ~/.config/nvim/init.lua",
          },
          {
            icon = "💀 ",
            desc = "Quit                                    ",
            key = "q",
            keymap = "SPC q q",
            action = "qa",
          },
        },
        footer = {
          "",
          "⚡ Hack the Planet ⚡",
        },
      },
    },
  },

  -- Enhanced indent guides with cyberpunk colors (temporarily disabled)
  {
    "lukas-reineke/indent-blankline.nvim",
    enabled = false, -- Disabled until version compatibility is resolved
  },

  -- Cyberpunk notifications
  {
    "rcarriga/nvim-notify",
    opts = {
      background_colour = "#000000",
      fps = 60,
      icons = {
        DEBUG = "🐛",
        ERROR = "💀",
        INFO = "🤖",
        TRACE = "✨",
        WARN = "⚠️",
      },
      level = 2,
      minimum_width = 50,
      render = "wrapped-compact",
      stages = "slide",
      timeout = 3000,
      top_down = true,
    },
    config = function(_, opts)
      require("notify").setup(opts)
      -- Override vim.notify to use nvim-notify
      vim.notify = require("notify")
    end,
  },

  -- Cyberpunk scrollbar
  {
    "petertriho/nvim-scrollbar",
    opts = {
      show = true,
      show_in_active_only = false,
      set_highlights = true,
      folds = 1000,
      max_lines = false,
      hide_if_all_visible = false,
      throttle_ms = 100,
      handle = {
        text = " ",
        color = "#39ff14", -- Neon green (cyberpunk)
        cterm = nil,
        highlight = "CursorColumn",
        hide = false,
      },
      marks = {
        Search = {
          text = { "-", "=" },
          priority = 0,
          color = "#ff0080",
          cterm = nil,
          highlight = "Search",
        },
        Error = {
          text = { "-", "=" },
          priority = 1,
          color = "#ff0040",
          cterm = nil,
          highlight = "DiagnosticVirtualTextError",
        },
        Warn = {
          text = { "-", "=" },
          priority = 2,
          color = "#ffaa00",
          cterm = nil,
          highlight = "DiagnosticVirtualTextWarn",
        },
        Info = {
          text = { "-", "=" },
          priority = 3,
          color = "#00d4ff",
          cterm = nil,
          highlight = "DiagnosticVirtualTextInfo",
        },
        Hint = {
          text = { "-", "=" },
          priority = 4,
          color = "#00ff80",
          cterm = nil,
          highlight = "DiagnosticVirtualTextHint",
        },
        Misc = {
          text = { "-", "=" },
          priority = 5,
          color = "#ff00ff",
          cterm = nil,
          highlight = "Normal",
        },
      },
      excluded_buftypes = {
        "terminal",
      },
      excluded_filetypes = {
        "prompt",
        "TelescopePrompt",
      },
      autocmd = {
        render = {
          "BufWinEnter",
          "TabEnter",
          "TermEnter",
          "WinEnter",
          "CmdwinLeave",
          "TextChanged",
          "VimResized",
          "WinScrolled",
        },
        clear = {
          "BufWinLeave",
          "TabLeave",
          "TermLeave",
          "WinLeave",
        },
      },
      handlers = {
        diagnostic = true,
        search = false,
        cursor = true,
        gitsigns = true,
      },
    },
  },

  -- Cyberpunk window borders (temporarily disabled)
  {
    "nvim-zh/colorful-winsep.nvim",
    enabled = false, -- Disabled until configuration is resolved
  },
}
