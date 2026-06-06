return {
  {
    "mfussenegger/nvim-dap",
    config = function()
      local dap = require("dap")

      dap.adapters.gdb = {
        type = "executable",
        command = "gdb",
        args = { "--interpreter=dap" },
      }

      dap.configurations.c = {
        {
          name = "Debug build/game",
          type = "gdb",
          request = "launch",
          program = "${workspaceFolder}/build/game",
          cwd = "${workspaceFolder}",
          stopAtBeginningOfMainSubprogram = false,
        },
      }

      dap.configurations.cpp = dap.configurations.c
    end,
  },
}
