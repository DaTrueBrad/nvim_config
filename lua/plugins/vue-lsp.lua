return {
  -- Vue Language Server and Treesitter Support
  {
    "nvim-treesitter/nvim-treesitter",
    opts = function(_, opts)
      -- Ensure Vue parsers are installed
      vim.list_extend(opts.ensure_installed, {
        "vue",
        "html",
        "css",
        "scss",
        "javascript",
        "typescript",
        "tsx",
        "json",
      })
      
      -- Enable additional Vue features
      opts.highlight = opts.highlight or {}
      opts.highlight.additional_vim_regex_highlighting = { "vue" }
      
      return opts
    end,
  },

  -- Vue Language Server Configuration (Following Reddit post breakthrough)
  {
    "neovim/nvim-lspconfig",
    dependencies = {
      "mason.nvim",
      "mason-lspconfig.nvim",
    },
    opts = {
      servers = {
        -- TypeScript Server with Vue Plugin (THE BREAKTHROUGH FROM REDDIT POST)
        tsserver = {
          init_options = {
            plugins = {
              {
                name = "@vue/typescript-plugin",
                location = "/usr/local/lib/node_modules/@vue/language-server",
                languages = { "vue" },
              },
            },
          },
          filetypes = { "typescript", "javascript", "javascriptreact", "typescriptreact", "vue" },
          on_attach = function(client, bufnr)
            -- Enhanced cyberpunk Vue highlighting
            vim.schedule(function()
              local neon_green = "#39ff14"
              local electric_blue = "#00d4ff"
              local hot_pink = "#ff0080"
              local matrix_green = "#00ff41"
              
              -- Enhanced Vue Component highlighting
              vim.api.nvim_set_hl(0, "@tag.vue", { fg = electric_blue, bold = true })
              vim.api.nvim_set_hl(0, "@tag.delimiter.vue", { fg = electric_blue })
              vim.api.nvim_set_hl(0, "@tag.attribute.vue", { fg = neon_green, italic = true })
              
              -- Custom Vue components (PascalCase)
              vim.api.nvim_set_hl(0, "@constructor.vue", { fg = electric_blue, bold = true })
              vim.api.nvim_set_hl(0, "@type.vue", { fg = electric_blue, bold = true })
              
              -- Vue directives and bindings
              vim.api.nvim_set_hl(0, "@attribute.vue", { fg = neon_green, bold = true })
              vim.api.nvim_set_hl(0, "@string.special.vue", { fg = matrix_green })
              
              -- JavaScript expressions in templates
              vim.api.nvim_set_hl(0, "@punctuation.bracket.vue", { fg = hot_pink })
              vim.api.nvim_set_hl(0, "@variable.vue", { fg = "#00ffff" })
              vim.api.nvim_set_hl(0, "@property.vue", { fg = "#00ffff" })
              vim.api.nvim_set_hl(0, "@function.call.vue", { fg = electric_blue, bold = true })
              
              -- Template interpolation {{ }}
              vim.api.nvim_set_hl(0, "@punctuation.special.vue", { fg = hot_pink, bold = true })
              vim.api.nvim_set_hl(0, "@text.literal.vue", { fg = matrix_green })
            end)
          end,
        },
        
        -- Volar (Vue Language Server) - Basic setup
        volar = {},
        
        -- HTML Language Server
        html = {},
        
        -- CSS Language Server  
        cssls = {},
        
        -- ESLint Language Server
        eslint = {},
      },
    },
  },

  -- Mason tool installer
  {
    "williamboman/mason.nvim",
    opts = function(_, opts)
      vim.list_extend(opts.ensure_installed or {}, {
        "vue-language-server", -- Volar
        "typescript-language-server", -- TypeScript support
        "html-lsp", -- HTML support
        "css-lsp", -- CSS support
        "eslint-lsp", -- ESLint support
      })
    end,
  },

  -- Vue file type detection
  {
    "nathom/filetype.nvim",
    opts = {
      overrides = {
        extensions = {
          vue = "vue",
        },
      },
    },
  },

  -- Enhanced Vue syntax support
  {
    "posva/vim-vue",
    ft = "vue",
    config = function()
      -- Enable syntax highlighting for different blocks
      vim.g.vue_pre_processors = { "pug", "scss", "sass", "less", "stylus", "typescript" }
      
      -- Custom Vue highlighting after plugin loads
      vim.schedule(function()
        local neon_green = "#39ff14"
        local electric_blue = "#00d4ff"
        local hot_pink = "#ff0080"
        local matrix_green = "#00ff41"
        
        -- Vue-specific syntax groups
        vim.api.nvim_set_hl(0, "vueComponentName", { fg = electric_blue, bold = true })
        vim.api.nvim_set_hl(0, "vueDirective", { fg = neon_green, bold = true })
        vim.api.nvim_set_hl(0, "vueDirectiveValue", { fg = matrix_green })
        vim.api.nvim_set_hl(0, "vueSurroundingTag", { fg = electric_blue })
        vim.api.nvim_set_hl(0, "vueAttributeValue", { fg = matrix_green })
        vim.api.nvim_set_hl(0, "vueObjectKey", { fg = "#00ffff" })
        
        -- Template interpolation
        vim.api.nvim_set_hl(0, "vueInterpolation", { fg = hot_pink, bold = true })
        vim.api.nvim_set_hl(0, "vueInterpolationDelimiter", { fg = hot_pink, bold = true })
        
        -- JavaScript in template expressions
        vim.api.nvim_set_hl(0, "vueJSExpression", { fg = "#00ffff" })
        vim.api.nvim_set_hl(0, "vueJSFunction", { fg = electric_blue, bold = true })
        vim.api.nvim_set_hl(0, "vueJSVariable", { fg = "#00ffff" })
      end)
    end,
  },

  -- Auto-completion for Vue
  {
    "hrsh7th/nvim-cmp",
    dependencies = {
      "hrsh7th/cmp-nvim-lsp",
      "hrsh7th/cmp-buffer",
      "hrsh7th/cmp-path",
      "hrsh7th/cmp-cmdline",
      "L3MON4D3/LuaSnip",
      "saadparwaiz1/cmp_luasnip",
    },
    opts = function(_, opts)
      local cmp = require("cmp")
      
      -- Enhanced Vue completion
      opts.sources = cmp.config.sources({
        { name = "nvim_lsp", priority = 1000 },
        { name = "luasnip", priority = 750 },
        { name = "buffer", priority = 500 },
        { name = "path", priority = 250 },
      })
      
      -- Vue-specific completion behavior
      opts.formatting = opts.formatting or {}
      opts.formatting.format = function(entry, vim_item)
        -- Add icons for Vue-specific completions
        if entry.source.name == "nvim_lsp" then
          if vim_item.kind == "Component" then
            vim_item.kind = "🔵 Component"
          elseif vim_item.kind == "Property" then
            vim_item.kind = "🟢 Prop"
          elseif vim_item.kind == "Method" then
            vim_item.kind = "⚡ Method"
          end
        end
        return vim_item
      end
      
      return opts
    end,
  },
}
