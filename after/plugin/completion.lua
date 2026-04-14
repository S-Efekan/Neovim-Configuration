local cmp = require("cmp")
local luasnip = require("luasnip")
require("luasnip.loaders.from_vscode").lazy_load()

-- 1. Nvim-autopairs entegrasyonu (Fonksiyon seçince () eklemesi için)
local cmp_autopairs = require('nvim-autopairs.completion.cmp')
require("nvim-autopairs").setup({})
cmp.event:on('confirm_done', cmp_autopairs.on_confirm_done())

cmp.setup({
    -- 2. SNIPPET AYARI: nvim-cmp'nin çökmeksizin karmaşık LSP önerilerini sunması için şart
    snippet = {
        expand = function(args)
            luasnip.lsp_expand(args.body)
        end,
    },
    preselect = cmp.PreselectMode.Item,
    completion = { completeopt = "menu,menuone,noinsert" },
    window = { documentation = cmp.config.window.bordered() },
    
    mapping = cmp.mapping.preset.insert({
        ["<CR>"] = cmp.mapping.confirm({ select = false }),
        ["<C-e>"] = cmp.mapping.abort(),
        ["<C-Space>"] = cmp.mapping.complete(),
        ["<C-n>"] = cmp.mapping.select_next_item({ behavior = cmp.SelectBehavior.Select }),
        ["<C-p>"] = cmp.mapping.select_prev_item({ behavior = cmp.SelectBehavior.Select }),
        ["<C-f>"] = cmp.mapping.scroll_docs(4),
        ["<C-u>"] = cmp.mapping.scroll_docs(-4),
        
        -- 3. Gelişmiş TAB ayarı: Hem menüde gezinir hem de snippet argümanları arasında atlar (VS Code davranışı)
        ["<Tab>"] = cmp.mapping(function(fallback)
            if cmp.visible() then 
                cmp.select_next_item() 
            elseif luasnip.expand_or_jumpable() then
                luasnip.expand_or_jump()
            else 
                fallback() 
            end
        end, { "i", "s" }),
        ["<S-Tab>"] = cmp.mapping(function(fallback)
            if cmp.visible() then 
                cmp.select_prev_item() 
            elseif luasnip.jumpable(-1) then
                luasnip.jump(-1)
            else
                fallback()
            end
        end, { "i", "s" }),
    }),
    
    -- 4. Kaynaklara Luasnip eklendi
    sources = {
        { name = "nvim_lsp" },
        { name = "luasnip" }, 
        { name = "path" },
        { name = "buffer", keyword_length = 3 },
    },
    
    -- 5. Menü Görselliği (Hangi önerinin nereden geldiğini gösteren etiketler)
    formatting = {
        format = function(entry, vim_item)
            vim_item.menu = ({
                nvim_lsp = "[LSP]",
                luasnip  = "[Snip]",
                buffer   = "[Buf]",
                path     = "[Path]",
            })[entry.source.name]
            return vim_item
        end
    }
})