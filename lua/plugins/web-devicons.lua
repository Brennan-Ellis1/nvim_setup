return {
    'nvim-tree/nvim-web-devicons',
    lazy = false,
    priority = 1000,
    opts = {
        override_by_extension = {
            ['mcfunction'] = {
                icon = '󰆧',
                color = '#cb8d65',
                name = 'MCFunction'
            },
            ['mcmeta'] = {
                icon = '󰆦',
                color = '#694ec6',
                name = 'MCMeta'
            }
        }
    }
}
