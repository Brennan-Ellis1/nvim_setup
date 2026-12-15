--Date
vim.keymap.set('n', '<leader>d', ':%s/\\({{date}}\\|Date Last Modified: \\zs.*\\)/\\=strftime("%m\\/%d\\/%Y")<CR>')

--CPP Templates
vim.keymap.set('n', 'tcppm', ':0r ~/AppData/Local/nvim/templates/cpp/main.cpp<CR>', { silent = true })
vim.keymap.set('n', 'tcpph', ':0r ~/AppData/Local/nvim/templates/cpp/header.cpp<CR>', { silent = true })
vim.keymap.set('n', 'tcppf', ':.-1r ~/AppData/Local/nvim/templates/cpp/function.cpp<CR>', { silent = true })

--MCFUNCTION Templates
vim.keymap.set('n', 'tmcprf', function()
    vim.cmd('0r ~/AppData/Local/nvim/templates/mcfunction/runfunctions.mcfunction', { silent = true })
    vim.cmd('%s/temp/\\=expand(\'%:p:h:h:t\')/g', { silent = true })
end
)
vim.keymap.set('n', 'tmcpstartsong', ':.r ~/AppData/Local/nvim/templates/mcfunction/start_song.mcfunction<CR>', { silent = true })
vim.keymap.set('n', 'tmcpmutatorsetup', function()
    vim.cmd('0r ~/AppData/Local/nvim/templates/mcfunction/mutator_setup.mcfunction', { silent = true })
    vim.cmd('%s/temp/\\=expand(\'%:p:h:h:t\')/g', { silent = true })
end
)
vim.keymap.set('n', 'tmcpend', function()
    vim.cmd('0r ~/AppData/Local/nvim/templates/mcfunction/end.mcfunction', { silent = true })
    vim.cmd('%s/temp/\\=expand(\'%:p:h:h:t\')/g', { silent = true })
end
)
