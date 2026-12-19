local settings = require("user.settings")
local mini_misc = require("mini.misc")

if not settings.enable_java then
    return
end

mini_misc.safely("later", function()
    vim.cmd.packadd("intellij-server.nvim")

    require("intellij-server").setup({
        -- Raise the server's heap for large projects (default: the JVM's own)
        jvm_args = { "-Xmx8g" },

        -- One server per project, shared by the Neovims on it (default: "socket",
        -- one shared server for every project)
        -- connection = { mode = "router" },

        -- on_attach = function(client, bufnr)
            --   vim.keymap.set("n", "gd", vim.lsp.buf.definition, { buffer = bufnr })
            -- end,
    })
end)
