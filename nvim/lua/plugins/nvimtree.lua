local status_ok, nvim_tree = pcall(require, "nvim-tree")
if not status_ok then return end

nvim_tree.setup({
  -- Standard-Konfiguration, nichts geändert
  hijack_cursor = true,
  update_cwd = true,
  view = {
    width = 30,
    side = "left",
  },
  renderer = {
    highlight_opened_files = "name",
    icons = {
      show = {
        file = true,
        folder = true,
        folder_arrow = true,
      },
    },
  },
})
