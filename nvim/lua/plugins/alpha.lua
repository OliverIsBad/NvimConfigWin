local status_ok, alpha = pcall(require, "alpha")
if not status_ok then return end
local dashboard = require("alpha.themes.dashboard")

-- Header ASCII Art
dashboard.section.header.val = {
}

-- Buttons
dashboard.section.buttons.val = {
  dashboard.button("sf", "  Search File", ":Telescope find_files <CR>"),
  dashboard.button("sg", "  Live Grep", ":Telescope live_grep <CR>"),
  dashboard.button("sb", "  Buffers", ":Telescope buffers <CR>"),
  dashboard.button("e", "  Explorer", ":NvimTreeToggle <CR>"),
  dashboard.button("q", "  Quit", ":qa<CR>"),
}

-- Setup
alpha.setup(dashboard.opts)
