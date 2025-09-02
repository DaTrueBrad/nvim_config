-- Autocmds are automatically loaded on the VeryLazy event
-- Default autocmds that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/autocmds.lua
--
-- Add any additional autocmds here
-- with `vim.api.nvim_create_autocmd`
--
-- Or remove existing autocmds by their group name (which is prefixed with `lazyvim_` for the defaults)
-- e.g. vim.api.nvim_del_augroup_by_name("lazyvim_wrap_spell")

-- FORCE BRIGHT GREEN CURSOR - Override LazyVim defaults
vim.api.nvim_create_autocmd({ "ColorScheme", "VimEnter", "BufEnter" }, {
  group = vim.api.nvim_create_augroup("ForceBrightCursor", { clear = true }),
  callback = function()
    -- Force cursor shape to thick vertical line
    vim.opt.guicursor = "n-v-c-sm:ver100,i-ci-ve:ver100,r-cr-o:ver100,a:blinkwait300-blinkoff200-blinkon300"
    
    -- Force bright green cursor colors - run after a small delay to override everything
    vim.defer_fn(function()
      local bright_green = "#00ff00"  -- Pure bright green
      vim.api.nvim_set_hl(0, "Cursor", { bg = bright_green, fg = "#000000", bold = true })
      vim.api.nvim_set_hl(0, "TermCursor", { bg = bright_green, fg = "#000000", bold = true })
      vim.api.nvim_set_hl(0, "lCursor", { bg = bright_green, fg = "#000000", bold = true })
      vim.api.nvim_set_hl(0, "CursorIM", { bg = bright_green, fg = "#000000", bold = true })
      vim.api.nvim_set_hl(0, "TermCursorNC", { bg = bright_green, fg = "#000000", bold = true })
      vim.api.nvim_set_hl(0, "CursorLine", { bg = "#001100" }) -- Dim green line highlight
    end, 100) -- 100ms delay to ensure it runs after LazyVim
  end,
})

-- Create a command to manually test cursor colors
vim.api.nvim_create_user_command("TestCursor", function()
  -- Try terminal escape sequence first
  io.write("\027]12;#00ff00\007")
  io.flush()
  
  -- Also set highlight groups
  local bright_green = "#00ff00"
  vim.api.nvim_set_hl(0, "Cursor", { bg = bright_green, fg = "#000000", bold = true })
  vim.api.nvim_set_hl(0, "TermCursor", { bg = bright_green, fg = "#000000", bold = true })
  vim.opt.guicursor = "n-v-c-sm:ver100,i-ci-ve:ver100,r-cr-o:ver100,a:blinkwait300-blinkoff200-blinkon300"
  
  print("Cursor test applied! Try switching to insert mode.")
end, {})
