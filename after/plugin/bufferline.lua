require("bufferline").setup({
    options = {
        -- Sekmeleri tıklanabilir yapar ve iconları gösterir
        show_buffer_close_icons = true,
        show_close_icon = true,
    }
})

-- Sekmeler arası geçiş için Shift + Sağ/Sol Yön Tuşları
vim.keymap.set('n', '<S-Right>', ':BufferLineCycleNext<CR>', { silent = true })
vim.keymap.set('n', '<S-Left>', ':BufferLineCyclePrev<CR>', { silent = true })