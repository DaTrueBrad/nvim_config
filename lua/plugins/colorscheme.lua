return {
  -- Override LazyVim's colorscheme setting
  {
    "LazyVim/LazyVim",
    opts = {
      colorscheme = "tokyonight-night", -- Set to tokyonight-night
    },
  },
  
  -- Alternative: Night Owl Cyberpunk Theme
  {
    "oxfist/night-owl.nvim",
    enabled = false, -- Disabled for TokyoNight
    lazy = false,
    priority = 900,
    config = function()
      require("night-owl").setup({
        bold = true,
        italics = true,
        underline = true,
        undercurl = true,
        transparent_background = true,
      })
    end,
  },
  
  -- Alternative: Pure Cyberpunk Theme
  {
    "scottmckendry/cyberdream.nvim",
    lazy = false,
    priority = 999,
    config = function()
      require("cyberdream").setup({
        transparent = true,
        italic_comments = true,
        hide_fillchars = true,
        borderless_telescope = true,
        terminal_colors = true,
      })
      -- Uncomment to use cyberdream instead:
      -- vim.cmd("colorscheme cyberdream")
    end,
  },
  
  -- Alternative: Neon Theme
  {
    "rafamadriz/neon",
    lazy = false,
    priority = 998,
    config = function()
      vim.g.neon_style = "dark"
      vim.g.neon_italic_keyword = true
      vim.g.neon_italic_function = true
      vim.g.neon_transparent = true
      -- Uncomment to use neon instead:
      -- vim.cmd("colorscheme neon")
    end,
  },
  
  -- Alternative: Synthwave84 (Disabled for TokyoNight)
  {
    "artanikin/vim-synthwave84",
    enabled = false, -- Disabled to use TokyoNight cyberpunk
    lazy = false,
    priority = 1002, -- Highest priority to load first
    config = function()
      -- Enable synthwave84 theme
      vim.cmd("colorscheme synthwave84")
      
      -- Enhanced Synthwave Customizations
      vim.schedule(function()
        -- Transparent background for terminal integration
        vim.api.nvim_set_hl(0, "Normal", { bg = "none" })
        vim.api.nvim_set_hl(0, "NormalFloat", { bg = "none" })
        vim.api.nvim_set_hl(0, "NormalNC", { bg = "none" })
        vim.api.nvim_set_hl(0, "SignColumn", { bg = "none" })
        vim.api.nvim_set_hl(0, "FoldColumn", { bg = "none" })
        
        -- Synthwave cursor with neon pink glow
        local neon_pink = "#ff0090"  -- Synthwave pink
        local neon_cyan = "#00ffff"  -- Synthwave cyan
        local neon_purple = "#8a2be2" -- Synthwave purple
        vim.api.nvim_set_hl(0, "Cursor", { bg = neon_pink, fg = "#000000", bold = true })
        vim.api.nvim_set_hl(0, "TermCursor", { bg = neon_pink, fg = "#000000", bold = true })
        vim.api.nvim_set_hl(0, "CursorLine", { bg = "#2a0845", sp = neon_pink, underline = true })
        vim.api.nvim_set_hl(0, "CursorColumn", { bg = "#1a0230" })
        
        -- Enhanced synthwave syntax highlighting
        vim.api.nvim_set_hl(0, "Keyword", { fg = neon_pink, italic = true, bold = true }) -- Synthwave pink
        vim.api.nvim_set_hl(0, "Function", { fg = neon_cyan, bold = true }) -- Synthwave cyan
        vim.api.nvim_set_hl(0, "String", { fg = "#00ff90" }) -- Synthwave green
        vim.api.nvim_set_hl(0, "Type", { fg = "#ff6600", bold = true }) -- Synthwave orange
        vim.api.nvim_set_hl(0, "Constant", { fg = neon_pink }) -- Synthwave pink
        vim.api.nvim_set_hl(0, "Variable", { fg = neon_cyan }) -- Synthwave cyan
        vim.api.nvim_set_hl(0, "Operator", { fg = neon_pink, bold = true }) -- Synthwave pink
        vim.api.nvim_set_hl(0, "Number", { fg = "#ff3366" }) -- Synthwave red
        vim.api.nvim_set_hl(0, "Boolean", { fg = neon_pink, bold = true }) -- Synthwave pink
        
        -- Comments with retro glow
        vim.api.nvim_set_hl(0, "Comment", { fg = "#666699", italic = true })
        
        -- Enhanced synthwave UI elements
        vim.api.nvim_set_hl(0, "StatusLine", { bg = "#1a0230", fg = neon_pink, bold = true })
        vim.api.nvim_set_hl(0, "TabLine", { bg = "none", fg = "#666699" })
        vim.api.nvim_set_hl(0, "TabLineSel", { bg = "#2a0845", fg = neon_pink, bold = true })
        
        -- Synthwave search highlights
        vim.api.nvim_set_hl(0, "Search", { bg = neon_pink, fg = "#000000", bold = true })
        vim.api.nvim_set_hl(0, "IncSearch", { bg = neon_cyan, fg = "#000000", bold = true })
        
        -- Synthwave error and warning colors
        vim.api.nvim_set_hl(0, "Error", { fg = "#ff0066", bold = true })
        vim.api.nvim_set_hl(0, "Warning", { fg = "#ffaa00", bold = true })
        vim.api.nvim_set_hl(0, "Info", { fg = neon_cyan })
        vim.api.nvim_set_hl(0, "Hint", { fg = "#00ff90" })
        
        -- Transparent sidebars with synthwave borders
        vim.api.nvim_set_hl(0, "NvimTreeNormal", { bg = "none" })
        vim.api.nvim_set_hl(0, "NeoTreeNormal", { bg = "none" })
        vim.api.nvim_set_hl(0, "TelescopeNormal", { bg = "none" })
        vim.api.nvim_set_hl(0, "TelescopeBorder", { fg = neon_pink })
        vim.api.nvim_set_hl(0, "FloatBorder", { fg = neon_cyan })
        
        -- Synthwave git diff colors
        vim.api.nvim_set_hl(0, "DiffAdd", { bg = "#003300", fg = "#00ff90" })
        vim.api.nvim_set_hl(0, "DiffChange", { bg = "#330066", fg = neon_pink })
        vim.api.nvim_set_hl(0, "DiffDelete", { bg = "#330000", fg = "#ff0066" })
        
        -- Matching parentheses with synthwave glow
        vim.api.nvim_set_hl(0, "MatchParen", { bg = "none", fg = neon_cyan, bold = true, underline = true })
        
        -- Visual selection with synthwave colors
        vim.api.nvim_set_hl(0, "Visual", { bg = "#4a0e4e", fg = "none" })
        vim.api.nvim_set_hl(0, "VisualNOS", { bg = "#4a0e4e", fg = "none" })
      end)
    end,
  },
  
  -- Primary: TokyoNight Cyberpunk Theme (Load first)
  {
    "folke/tokyonight.nvim",
    enabled = true, -- Re-enabled as primary theme
    lazy = false,
    priority = 1000, -- Load before everything else
    name = "tokyonight", -- Explicit name
    opts = {
      style = "night", -- Changed to night for darker cyberpunk look
      transparent = true,
      terminal_colors = true,
      styles = {
        comments = { italic = true },
        keywords = { italic = true, bold = true },
        functions = { bold = true },
        variables = {},
        sidebars = "transparent",
        floats = "transparent",
      },
      sidebars = { "qf", "help", "vista_kind", "terminal", "packer" },
      day_brightness = 0.3,
      hide_inactive_statusline = false,
      dim_inactive = false,
      lualine_bold = true,
    },
    config = function(_, opts)
      require("tokyonight").setup(opts)
      vim.cmd([[colorscheme tokyonight-night]])
      
      -- Enhanced Cyberpunk Customizations
      vim.schedule(function()
        -- Pure transparent background
        vim.api.nvim_set_hl(0, "Normal", { bg = "none" })
        vim.api.nvim_set_hl(0, "NormalFloat", { bg = "none" })
        vim.api.nvim_set_hl(0, "NormalNC", { bg = "none" })
        vim.api.nvim_set_hl(0, "SignColumn", { bg = "none" })
        vim.api.nvim_set_hl(0, "FoldColumn", { bg = "none" })
        
        -- Cyberpunk cursor with glow effect
        local neon_green = "#39ff14"  -- Neon green
        local electric_blue = "#00d4ff" -- Electric blue
        vim.api.nvim_set_hl(0, "Cursor", { bg = neon_green, fg = "#000000", bold = true })
        vim.api.nvim_set_hl(0, "TermCursor", { bg = neon_green, fg = "#000000", bold = true })
        vim.api.nvim_set_hl(0, "CursorLine", { bg = "#1a1a2e", sp = neon_green, underline = true })
        vim.api.nvim_set_hl(0, "CursorColumn", { bg = "#16213e" })
        
        -- Enhanced cyberpunk syntax highlighting
        vim.api.nvim_set_hl(0, "Keyword", { fg = "#ff0080", italic = true, bold = true }) -- Hot pink
        vim.api.nvim_set_hl(0, "Function", { fg = electric_blue, bold = true }) -- Electric blue
        vim.api.nvim_set_hl(0, "String", { fg = "#00ff41" }) -- Matrix green
        vim.api.nvim_set_hl(0, "Type", { fg = "#ff6600", bold = true }) -- Electric orange
        vim.api.nvim_set_hl(0, "Constant", { fg = "#ff0080" }) -- Hot pink
        vim.api.nvim_set_hl(0, "Variable", { fg = "#00ffff" }) -- Cyan
        vim.api.nvim_set_hl(0, "Operator", { fg = "#ff0080", bold = true }) -- Hot pink
        vim.api.nvim_set_hl(0, "Number", { fg = "#ff6600" }) -- Electric orange
        vim.api.nvim_set_hl(0, "Boolean", { fg = "#ff0080", bold = true }) -- Hot pink
        
        -- HTML/Vue Tag Highlighting
        vim.api.nvim_set_hl(0, "htmlTag", { fg = electric_blue, bold = true }) -- Electric blue tags
        vim.api.nvim_set_hl(0, "htmlEndTag", { fg = electric_blue, bold = true }) -- Electric blue end tags
        vim.api.nvim_set_hl(0, "htmlTagName", { fg = "#ff0080", bold = true }) -- Hot pink tag names
        vim.api.nvim_set_hl(0, "htmlArg", { fg = neon_green, italic = true }) -- Neon green attributes
        vim.api.nvim_set_hl(0, "htmlString", { fg = "#00ff41" }) -- Matrix green attribute values
        vim.api.nvim_set_hl(0, "htmlSpecialChar", { fg = "#ff6600" }) -- Electric orange special chars
        
        -- Vue.js Specific Highlighting
        vim.api.nvim_set_hl(0, "vueTag", { fg = electric_blue, bold = true }) -- Vue tags
        vim.api.nvim_set_hl(0, "vueTagName", { fg = "#ff0080", bold = true }) -- Vue tag names
        vim.api.nvim_set_hl(0, "vueDirective", { fg = neon_green, bold = true }) -- v-if, v-for, etc.
        vim.api.nvim_set_hl(0, "vueDirectiveValue", { fg = "#00ff41" }) -- Directive values
        vim.api.nvim_set_hl(0, "vueSlot", { fg = "#ff6600", italic = true }) -- Vue slots
        vim.api.nvim_set_hl(0, "vueComponentName", { fg = electric_blue, bold = true }) -- Custom components
        
        -- XML/JSX/TSX Tags
        vim.api.nvim_set_hl(0, "xmlTag", { fg = electric_blue, bold = true })
        vim.api.nvim_set_hl(0, "xmlTagName", { fg = "#ff0080", bold = true })
        vim.api.nvim_set_hl(0, "xmlEndTag", { fg = electric_blue, bold = true })
        vim.api.nvim_set_hl(0, "xmlAttrib", { fg = neon_green, italic = true })
        
        -- TreeSitter HTML/Vue Highlighting (Modern syntax)
        vim.api.nvim_set_hl(0, "@tag", { fg = electric_blue, bold = true }) -- HTML/XML tags
        vim.api.nvim_set_hl(0, "@tag.delimiter", { fg = electric_blue }) -- < > brackets
        vim.api.nvim_set_hl(0, "@tag.attribute", { fg = neon_green, italic = true }) -- Attributes
        vim.api.nvim_set_hl(0, "@string.html", { fg = "#00ff41" }) -- HTML strings
        vim.api.nvim_set_hl(0, "@tag.builtin", { fg = "#ff0080", bold = true }) -- Built-in HTML tags
        
        -- Modern TreeSitter Vue/HTML highlights
        vim.api.nvim_set_hl(0, "@markup.heading", { fg = electric_blue, bold = true })
        vim.api.nvim_set_hl(0, "@markup.link", { fg = neon_green, underline = true })
        vim.api.nvim_set_hl(0, "@markup.strong", { fg = "#ff0080", bold = true })
        vim.api.nvim_set_hl(0, "@markup.italic", { fg = "#ff6600", italic = true })
        
        -- Vue 3 Composition API
        vim.api.nvim_set_hl(0, "@keyword.vue", { fg = "#ff0080", bold = true, italic = true })
        vim.api.nvim_set_hl(0, "@function.vue", { fg = electric_blue, bold = true })
        
        -- JavaScript expressions in Vue templates
        vim.api.nvim_set_hl(0, "@variable.member.javascript", { fg = "#00ffff" }) -- obj.property
        vim.api.nvim_set_hl(0, "@property.javascript", { fg = "#00ffff" }) -- object properties
        vim.api.nvim_set_hl(0, "@function.call.javascript", { fg = electric_blue, bold = true }) -- function calls
        vim.api.nvim_set_hl(0, "@variable.javascript", { fg = "#00ffff" }) -- variables
        vim.api.nvim_set_hl(0, "@constant.javascript", { fg = "#ff0080" }) -- constants
        
        -- Vue template binding syntax
        vim.api.nvim_set_hl(0, "@punctuation.delimiter.vue", { fg = "#ff0080" }) -- : in :items
        vim.api.nvim_set_hl(0, "@punctuation.bracket.vue", { fg = "#ff0080" }) -- quotes in attributes
        vim.api.nvim_set_hl(0, "@string.regexp.vue", { fg = neon_green }) -- attribute values
        
        -- Vue component names (PascalCase)
        vim.api.nvim_set_hl(0, "@type.builtin.vue", { fg = electric_blue, bold = true })
        vim.api.nvim_set_hl(0, "@constructor.javascript", { fg = electric_blue, bold = true })
        vim.api.nvim_set_hl(0, "@type.javascript", { fg = electric_blue, bold = true })
        
        -- Template interpolation {{ expressions }}
        vim.api.nvim_set_hl(0, "@text.todo.vue", { fg = "#ff0080", bold = true }) -- {{ }} delimiters
        vim.api.nvim_set_hl(0, "@text.emphasis.vue", { fg = "#00ffff" }) -- content inside {{ }}
        
        -- Vue directives with dynamic values
        vim.api.nvim_set_hl(0, "@string.special.symbol.vue", { fg = neon_green, bold = true }) -- v-bind:
        vim.api.nvim_set_hl(0, "@symbol.vue", { fg = neon_green, bold = true }) -- @ and # in directives
        
        -- CSS/SCSS in Vue files
        vim.api.nvim_set_hl(0, "cssTagName", { fg = "#ff0080", bold = true }) -- CSS selectors
        vim.api.nvim_set_hl(0, "cssClassName", { fg = electric_blue }) -- CSS classes
        vim.api.nvim_set_hl(0, "cssIdentifier", { fg = neon_green }) -- CSS IDs
        vim.api.nvim_set_hl(0, "cssProp", { fg = "#00ffff" }) -- CSS properties
        vim.api.nvim_set_hl(0, "cssAttr", { fg = "#ff6600" }) -- CSS values
        
        -- Comments with subtle glow
        vim.api.nvim_set_hl(0, "Comment", { fg = "#565f89", italic = true })
        
        -- Enhanced UI elements
        vim.api.nvim_set_hl(0, "StatusLine", { bg = "#16213e", fg = neon_green, bold = true })
        vim.api.nvim_set_hl(0, "TabLine", { bg = "none", fg = "#565f89" })
        vim.api.nvim_set_hl(0, "TabLineSel", { bg = "#16213e", fg = neon_green, bold = true })
        
        -- Search highlights
        vim.api.nvim_set_hl(0, "Search", { bg = "#ff0080", fg = "#000000", bold = true })
        vim.api.nvim_set_hl(0, "IncSearch", { bg = neon_green, fg = "#000000", bold = true })
        
        -- Error and warning colors
        vim.api.nvim_set_hl(0, "Error", { fg = "#ff0040", bold = true })
        vim.api.nvim_set_hl(0, "Warning", { fg = "#ffaa00", bold = true })
        vim.api.nvim_set_hl(0, "Info", { fg = electric_blue })
        vim.api.nvim_set_hl(0, "Hint", { fg = "#00ff80" })
        
        -- Transparent sidebars and popups
        vim.api.nvim_set_hl(0, "NvimTreeNormal", { bg = "none" })
        vim.api.nvim_set_hl(0, "NeoTreeNormal", { bg = "none" })
        vim.api.nvim_set_hl(0, "TelescopeNormal", { bg = "none" })
        vim.api.nvim_set_hl(0, "TelescopeBorder", { fg = neon_green })
        vim.api.nvim_set_hl(0, "FloatBorder", { fg = electric_blue })
        
        -- Git diff colors
        vim.api.nvim_set_hl(0, "DiffAdd", { bg = "#003300", fg = "#00ff00" })
        vim.api.nvim_set_hl(0, "DiffChange", { bg = "#330066", fg = "#ff00ff" })
        vim.api.nvim_set_hl(0, "DiffDelete", { bg = "#330000", fg = "#ff0000" })
        
        -- Matching parentheses with neon glow
        vim.api.nvim_set_hl(0, "MatchParen", { bg = "none", fg = neon_green, bold = true, underline = true })
        
        -- Visual selection with cyberpunk colors
        vim.api.nvim_set_hl(0, "Visual", { bg = "#2d1b69", fg = "none" })
        vim.api.nvim_set_hl(0, "VisualNOS", { bg = "#2d1b69", fg = "none" })
      end)
    end,
  },
}
