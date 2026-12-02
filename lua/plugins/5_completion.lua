require("blink.cmp").setup({
    -- sources = { default = { "lsp", "path", "snippets", "buffer" }, },
    sources = { default = { "lsp" } },
    providers = {
        lsp = {
            fallbacks = {},
            transform_items = function(_, items)
                local kinds = require("blink.cmp.types").CompletionItemKind
                return vim.tbl_filter(function(item)
                    return item.kind ~= kinds.Snippet and item.kind ~= kinds.Text
                end, items)
            end,
        },
    },
    keymap = {
        ["<C-Space>"] = { "show", "show_documentation", "hide_documentation" },
        ["<Up>"] = { "select_prev", "fallback" },
        ["<Down>"] = { "select_next", "fallback" },
        ["<C-N>"] = { "select_next", "show" },
        ["<C-P>"] = { "select_prev", "show" },
        ["<C-J>"] = { "select_next", "fallback" },
        ["<C-K>"] = { "select_prev", "fallback" },
        ["<C-U>"] = { "scroll_documentation_up", "fallback" },
        ["<C-D>"] = { "scroll_documentation_down", "fallback" },
        ["<C-e>"] = { "hide", "fallback" },
        ["<CR>"] = { "accept", "fallback" },
        ["<Tab>"] = {
            -- "snippet_forward",
            "select_next",
            "fallback",
        },
        ["<S-Tab>"] = {
            -- "snippet_backward",
            "select_prev",
            "fallback",
        },
    },
    fuzzy = {
        implementation = "lua",
        -- prebuilt_binaries = {
        --     force_version = "v1.10.2", -- Match a valid GitHub release tag
        -- },
    },
    completion = {
        list = { selection = { preselect = false, auto_insert = true } },
        menu = {
            auto_show = function(ctx) return ctx.mode ~= "cmdline" end,
            border = "rounded",
            winhighlight =
            "Normal:NormalFloat,FloatBorder:FloatBorder,CursorLine:PmenuSel,Search:None",
            draw = { treesitter = { "lsp" }, },
        },
        accept = {
            auto_brackets = { enabled = true },
        },
        documentation = {
            auto_show = true,
            auto_show_delay_ms = 200,
            window = {
                border = "rounded",
                winhighlight =
                "Normal:NormalFloat,FloatBorder:FloatBorder,CursorLine:PmenuSel,Search:None",
            },
        },
    },
    signature = {
        window = {
            border = "rounded",
            winhighlight = "Normal:NormalFloat,FloatBorder:FloatBorder",
        },
    },
})
