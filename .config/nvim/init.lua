-- KANAGAWA
vim.pack.add({ { src = "https://github.com/rebelot/kanagawa.nvim" } })

-- theme
vim.cmd.colorscheme("kanagawa")
vim.api.nvim_set_hl(0, "Normal", { bg = "none" }) -- disable background

-- basic
vim.opt.tabstop = 4
vim.opt.shiftwidth = 4
vim.opt.expandtab = true
vim.g.mapleader = " "

-- lsp
vim.pack.add { { src = 'https://github.com/neovim/nvim-lspconfig' } }
vim.lsp.enable('serve_d')
vim.lsp.enable('basedpyright')
vim.lsp.enable('clangd')
vim.lsp.enable('gdscript')
vim.lsp.enable('zls')
vim.lsp.enable('ruff')
require("lua_ls") -- curstom lua_ls config
vim.lsp.enable('lua_ls')
vim.lsp.enable('nim_langserver')

-- blink
vim.pack.add({ 'https://github.com/saghen/blink.lib', 'https://github.com/saghen/blink.cmp' })
local cmp = require('blink.cmp')
cmp.build():pwait()
cmp.setup({
    signature = {
        enabled = true,
    },
})

-- fzf
vim.pack.add({ { src = "https://github.com/ibhagwan/fzf-lua" } })
require("fzf-lua")
vim.keymap.set("n", "<leader>g", FzfLua.git_files)
vim.keymap.set("n", "<leader>b", FzfLua.buffers)
vim.keymap.set("n", "<leader>d", FzfLua.diagnostics_document)


-- nvim-treesitter
vim.pack.add({ { src = 'https://github.com/nvim-treesitter/nvim-treesitter' } })
require('nvim-treesitter').setup()
require('nvim-treesitter').install { 'lua', 'c', 'zig', 'python', 'nim' }

vim.api.nvim_create_autocmd('FileType', {
    pattern = { '<filetype>' },
    callback = function() vim.treesitter.start() end,
})

vim.filetype.add({
    extension = {
        h = 'c',
        hpp = 'cpp',
    },
})

-- conform.nvim
vim.pack.add({ { src = "https://github.com/stevearc/conform.nvim" } })
local conform = require("conform")
conform.setup({ formatters_by_ft = { markdown = { "prettier" }, gdscript = { "gdscript-formatter" } } })
vim.keymap.set("n", "<leader>f", function()
    conform.format({ lsp_format = "fallback" })
end, { desc = "Format buffer" })

-- vim.wo[0][0].foldexpr = 'v:lua.vim.treesitter.foldexpr()'
-- vim.wo[0][0].foldmethod = 'expr'
