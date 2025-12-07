local status_ok, telescope = pcall(require, "telescope")
if not status_ok then return end

telescope.setup({
  defaults = {
    file_ignore_patterns = { "node_modules", ".git/" },
  },
})

-- Shortcuts direkt nach Plugin Setup setzen
local key = vim.keymap.set
key("n", "<leader>sf", require("telescope.builtin").find_files)
key("n", "<leader>sg", require("telescope.builtin").live_grep)
key("n", "<leader>sb", require("telescope.builtin").buffers)
key("n", "<leader>sh", require("telescope.builtin").help_tags)
