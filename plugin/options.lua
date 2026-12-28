vim.opt.guicursor = ""                                                -- Uses the terminal's default cursor instead of Neovim's cursor shapes.
vim.opt.fillchars = { eob = " " }                                     -- Hides the ~ characters on empty lines below the end of the buffer.
vim.opt.backup = false                                                -- Disables creating backup files before overwriting files.
vim.opt.conceallevel = 0                                              -- Displays concealed text normally instead of hiding or replacing it.
vim.opt.fileencoding = "utf-8"                                        -- Uses UTF-8 when writing files.
vim.opt.hlsearch = true                                               -- Highlights all matches of the current search pattern.
vim.opt.ignorecase = true                                             -- Makes searches case-insensitive by default.
vim.opt.mouse = ""                                                    -- Disables mouse support in all Neovim modes. (Enable with 'a')
vim.opt.pumheight = 10                                                -- Limits the completion popup menu to a maximum of 10 entries.
vim.opt.showmode = false                                              -- Hides the current mode indicator (e.g. -- INSERT --).
vim.opt.showtabline = 0                                               -- Never displays the tab page line.
vim.opt.smartcase = true                                              -- Makes searches case-sensitive if the search pattern contains uppercase letters.
vim.opt.smartindent = true                                            -- Automatically adjusts indentation based on the syntax of the previous line.
vim.opt.splitbelow = true                                             -- Opens horizontal splits below the current window.
vim.opt.splitright = true                                             -- Opens vertical splits to the right of the current window.
vim.opt.swapfile = false                                              -- Disables swap files used for crash recovery.
vim.opt.timeoutlen = 400                                              -- Waits 400 milliseconds for the next key in a mapped key sequence.
vim.opt.undofile = true                                               -- Saves undo history to a file so it persists between Neovim sessions.
vim.opt.updatetime = 250                                              -- Sets the idle time to 250 milliseconds before triggering CursorHold events and writing swap-related updates.
vim.opt.writebackup = false                                           -- Disables creating a backup of the original file during a write operation.
vim.opt.expandtab = true                                              -- Converts inserted tab characters into spaces.
vim.opt.shiftwidth = 4                                                -- Uses 4 spaces for automatic indentation and indentation commands.
vim.opt.tabstop = 4                                                   -- Displays a tab character as 4 spaces wide.
vim.opt.softtabstop = 4                                               -- Makes the Tab and Backspace keys behave as if tabs were 4 spaces wide.
vim.opt.cursorline = true                                             -- Highlights the screen line containing the cursor.
vim.opt.number = true                                                 -- Displays absolute line numbers.
vim.opt.relativenumber = true                                         -- Displays relative line numbers for all lines except the current line.
vim.opt.numberwidth = 4                                               -- Reserves at least 4 columns for the line number display.
vim.opt.signcolumn = "yes"                                            -- Always reserves space for signs such as diagnostics and Git indicators.
vim.opt.wrap = true                                                   -- Wraps long lines instead of requiring horizontal scrolling.
vim.opt.scrolloff = 8                                                 -- Keeps at least 8 screen lines visible above and below the cursor when possible.
vim.opt.sidescrolloff = 8                                             -- Keeps at least 8 screen columns visible to the left and right of the cursor when possible.
vim.opt.shortmess:append("c")                                         -- Suppresses the completion-menu messages in the command line.
vim.opt.whichwrap:append("<,>,[,],h,l")                               -- Allows selected navigation keys to move across line boundaries.
vim.opt.iskeyword:append("-")                                         -- Treats hyphens as part of a word for word-based motions and searches.
vim.opt.shell = "/bin/zsh"                                            -- Uses Zsh as the shell for commands executed by Neovim.
vim.opt.autochdir = false                                             -- Prevents Neovim from automatically changing the working directory to the current file's directory.
vim.opt.smoothscroll = true                                           -- Enables smooth scrolling when scrolling through wrapped lines.
vim.opt.winborder = "single"                                          -- Uses a single-line border for floating windows.
vim.opt.breakindent = true                                            -- Indents wrapped lines to visually align with the beginning of the text.
vim.opt.linebreak = true                                              -- Wraps lines at convenient word boundaries instead of splitting words.
vim.opt.virtualedit = "block"                                         -- Allows the cursor to move freely beyond text boundaries in Visual Block mode.
vim.opt.inccommand = "split"                                          -- Previews substitutions live in a split window.
vim.opt.confirm = true                                                -- Asks for confirmation instead of failing when closing with unsaved changes.
vim.opt.autowrite = false                                             -- Prevents automatic writes when switching buffers or executing commands.
vim.opt.undolevels = 10000                                            -- Keeps up to 10.000 undo levels.
vim.opt.grepprg = "rg --vimgrep"                                      -- Uses ripgrep for :grep and :vimgrep-compatible output.
vim.opt.foldenable = false                                            -- Disable Folding
vim.opt.completeopt = { "menuone", "noselect" }                       -- Always shows the completion menu, even with one item, without automatically selecting an entry.
vim.schedule(function() vim.opt.clipboard = "unnamedplus" end)        -- Uses the system clipboard for all yank, delete, and paste operations, scheduled after startup.
vim.opt.statusline = table.concat({ " %f", " %m", "%=", " %l:%c", })  -- Defines a custom statusline showing the filename, modification status, and cursor position.
vim.opt.cmdheight = 0                                                 -- Hides the command line when it is not being used.
vim.opt.laststatus = 3                                                -- Uses a single global statusline instead of one for each window.
vim.opt.showcmd = false                                               -- Hides partially entered commands and key sequences in the command line.
vim.opt.ruler = false                                                 -- Disables the built-in ruler because the custom statusline already displays the cursor position.
