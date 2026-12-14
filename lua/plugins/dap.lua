return {
    {
        "mfussenegger/nvim-dap",
        dependencies = {
            "rcarriga/nvim-dap-ui",
            "nvim-neotest/nvim-nio",
        },
        config = function()
            local dap = require("dap")
            local dapui = require("dapui")

            require("dapui").setup({
                render = {
                    max_type_length = 20, -- Set to desired character limit (or nil for no truncation)
                    max_value_lines = 100,
                    indent = 1,
                },
            })

            -- Automatically open/close DAP UI when debugging starts/ends
            dap.listeners.before.attach.dapui_config = function() dapui.open() end
            dap.listeners.before.launch.dapui_config = function() dapui.open() end
            dap.listeners.before.event_terminated.dapui_config = function() dapui.close() end
            dap.listeners.before.event_exited.dapui_config = function() dapui.close() end
            dap.adapters.gdb = {
                type = 'executable',
                command = 'gdb',
                args = { '--quiet', '--interpreter=dap' }, -- GDB 14+ supports native DAP
            }
            dap.configurations.cpp = {
                {
                    name = 'Lanch GDB',
                    type = 'gdb',
                    request = 'launch',
                    MIMode = 'gdb',
                    miDebuggerServerAddress = 'localhost:1234',
                    miDebuggerPath = 'C:/msys64/ucrt64/bin/gdb',
                    cwd = '${workspaceFolder}',
                    program = function()
                        return vim.fn.input('Path to executable: ', vim.fn.getcwd() .. '/', 'file')
                    end,

                    args = function()
                        local args_string = vim.fn.input("Arguments: ")
                        return vim.split(args_string, " +")
                    end,
                    setupCommands = {  
                        { 
                            text = '-enable-pretty-printing',
                            description =  'enable pretty printing',
                            ignoreFailures = false 
                        },
                    },
                },
            }
        end
    }
}
