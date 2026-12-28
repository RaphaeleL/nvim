vim.keymap.set("n", "<leader>sf", function() require("telescope.builtin").find_files(require("telescope.themes").get_ivy({ no_ignore = true })) end)
vim.keymap.set("n", "<leader>sb", function() require("telescope.builtin").buffers(require("telescope.themes").get_ivy()) end)
vim.keymap.set("n", "<leader>sg", function() require("telescope.builtin").live_grep(require("telescope.themes").get_ivy()) end)

require("oil").setup({
    default_file_explorer = true,
    skip_confirm_for_simple_edits = true,
    experimental_watch_for_changes = false,
    use_default_keymaps = true,
    float = {
        max_width = 0.8,
        max_height = 0.7,
    },
    preview_win = {
        update_on_cursor_moved = true,
        preview_method = "fast_scratch",
        disable_preview = false,
        win_options = {},
    },
    columns = {
        "permissions",
        "size",
        "mtime",
    },
    view_options = {
        show_hidden = true,
        natural_order = true,
    },
})
