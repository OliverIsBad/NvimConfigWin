local key = vim.keymap.set

-- Basics
key("n", "<leader>e", vim.cmd.Ex)
key("n", "<leader>w", ":w<CR>")
key("n", "<leader>q", ":q<CR>")
key("i", "<C-v>", "<C-r>+")
key("n", "<leader>e", ":NvimTreeToggle<CR>", { desc = "Toggle File Explorer" })

-- Buffer wechseln
key("n", "<Tab>", ":bnext<CR>", { desc = "Next buffer" })
key("n", "<S-Tab>", ":bprev<CR>", { desc = "Previous buffer" })

-- Buffer schließen
key("n", "<leader>bd", ":bdelete<CR>", { desc = "Delete buffer" })

key("n", "<C-F5>", ":!dotnet run<CR>", { desc = "Run dotnet project" })

-- LSP Diagnostics
key('n', '<leader>se', vim.diagnostic.open_float, { desc = "Show diagnostics" })

-- <leader>sn → alle Neovim Lua-Files durchsuchen
vim.keymap.set('n', '<leader>sn', function()
  require('telescope.builtin').find_files({
    prompt_title = "Neovim Lua Config",
    cwd = vim.fn.stdpath('config') .. '/lua',  -- Lua-Ordner der Config
  })
end, { desc = "Edit Neovim Lua files" })



-- Startmenü beim Start
vim.api.nvim_create_autocmd("VimEnter", {
  callback = function()
    print("🟢 Press <Leader>sf to Search Files, <Leader>sg to Grep, <Leader>sb for Buffers")
  end,
})
