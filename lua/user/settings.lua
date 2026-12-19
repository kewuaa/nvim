local M = {}
local utils = require("utils")

M.exclude_filetypes = {
    "qf",
    "lazy",
    "help",
    "tutor",
    "netrw",
    "TelescopePrompt",
    "mininotify-history",
    "mason",
    "pager",
    "crates.nvim",
    "dap-repl",
    "dap-float",
    "dapui_watches",
    "dapui_console",
    "dapui_stacks",
    "dapui_breakpoints",
    "dapui_scopes",
    "DiffviewFiles",
    "DiffviewFileHistory",
}

M.exclude_buftypes = {
    "terminal",
    "nofile"
}

M.enable_java = utils.has("java", "javac")

return M
