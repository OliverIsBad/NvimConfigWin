local status_ok, bufferline = pcall(require, "bufferline")
if not status_ok then return end

bufferline.setup({
  options = {
    numbers = "ordinal",       -- Zeigt 1,2,3... über den Buffern
    close_command = "bdelete! %d",   -- Buffer schließen
    right_mouse_command = "bdelete! %d",
    left_mouse_command = "buffer %d",
    middle_mouse_command = nil,
    indicator = {
      icon = "▎",             -- Markierung für aktiven Buffer
      style = "icon",
    },
    buffer_close_icon = "",
    modified_icon = "●",
    close_icon = "",
    show_buffer_icons = true,
    show_buffer_close_icons = true,
    show_close_icon = false,
    show_tab_indicators = true,
    persist_buffer_sort = true,
    separator_style = "slant",  -- Trennlinie zwischen Tabs
    enforce_regular_tabs = false,
    always_show_bufferline = true,
  }
})
