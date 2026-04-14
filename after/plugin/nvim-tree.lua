require("nvim-tree").setup({
    view = {
        width = 30,
        side = "left",
    },
})

-- Sol paneli aç/kapat için Ctrl+B kısayolu (VS Code ile aynı)
vim.keymap.set('n', '<C-b>', ':NvimTreeToggle<CR>', { noremap = true, silent = true, desc = "Toggle File Explorer" })
-- nvim/after/plugin/nvim-tree.lua dosyasının sonuna ekleyin

-- Sadece sol panele odaklanmak için (Aç/Kapa yapmaz)
vim.keymap.set('n', '<leader>e', ':NvimTreeFocus<CR>', { noremap = true, silent = true, desc = "Focus File Explorer" })