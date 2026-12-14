return {
    'nvim-treesitter/nvim-treesitter',
    lazy = false,
    build = ':TSUpdate',
    config = function()
        require'nvim-treesitter'.setup {
            auto_isntall = true,
            ensure_installed = {
                "lua","cpp","markdown","markdown_inline","bash",
            },
            highlight = {enable = true},
            indent = {enable = true},
        }
    end
}
