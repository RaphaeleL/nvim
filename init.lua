if vim.loader then
    -- builtin module cache
    vim.loader.enable()
end

vim.g.mapleader = " "
vim.g.maplocalleader = " "

local plugin_dir = vim.fn.stdpath("config") .. "/lua/plugins"

for _, file in ipairs(vim.fn.glob(plugin_dir .. "/*.lua", false, true)) do
    local name = vim.fn.fnamemodify(file, ":t:r")
    require("plugins." .. name)
end
