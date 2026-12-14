return {
  {
    'bbfh-dev/tree-sitter-mcfunction',
    dependencies = { 'nvim-treesitter/nvim-treesitter' },
    init = function()
      -- Register the .mcfunction file extension on startup
      vim.filetype.add({
        extension = {
          mcfunction = 'mcfunction',
        },
      })

      -- Register the custom parser for nvim-treesitter (main branch / Neovim 0.12+)
      vim.api.nvim_create_autocmd('User', {
        pattern = 'TSUpdate',
        callback = function()
          require('nvim-treesitter.parsers').mcfunction = {
            install_info = {
              url = 'https://github.com/bbfh-dev/tree-sitter-mcfunction',
              files = { 'src/parser.c' },
              branch = 'main',
              queries = 'queries/mcfunction',
            },
          }
        end,
      })


      vim.api.nvim_create_autocmd('FileType', {
        pattern = 'mcfunction',
        callback = function(args)
          vim.treesitter.start(args.buf, 'mcfunction')
        end,
      })
    end,
  },
}
