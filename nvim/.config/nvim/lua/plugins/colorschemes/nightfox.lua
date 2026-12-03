-- [1] Installing
vim.pack.add({ { src = "https://github.com/EdenEast/nightfox.nvim" } })

-- [2] Setup/Configuring
require("nightfox").setup({
  options = {
    transparent = true, -- let kitty's translucent background show through
    styles = {
      comments = "italic",
      keywords = "bold",
      types = "italic,bold",
    },
  },
  groups = {
    all = {
      -- Floating windows / popups also transparent (snacks, which-key, blink)
      NormalFloat = { bg = "NONE" },
      FloatBorder = { fg = "palette.blue", bg = "NONE" },
      FloatTitle = { fg = "palette.cyan", bg = "NONE", style = "bold" },
      Pmenu = { bg = "palette.bg0" },
      WinSeparator = { fg = "palette.bg3", bg = "NONE" },
    },
  },
})

-- Options are:
-- Nightfox
-- Dayfox
-- Dawnfox
-- Duskfox
-- Nordfox
-- Terafox
-- Carbonfox

-- Execute only when needed (after 1st installation or any upgrade).
-- vim.cmd("NightfoxCompile")

-- [3] Define colorscheme
vim.cmd("colorscheme nightfox")
-- vim.cmd("colorscheme nordfox")
-- vim.cmd("colorscheme terafox")
