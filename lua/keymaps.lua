local map = vim.keymap.set

-- general
map("n", "<leader>w", "<cmd>w<cr>", { desc = "Save" })
map("n", "<leader>q", "<cmd>q<cr>", { desc = "Exit" })
map("n", "<C-a>", "ggVG", { desc = "Select all" })
map("x", "<", "<gv", { desc = "Indent left" })
map("x", ">", ">gv", { desc = "Indent right" })

-- buffer/window manipulation
map("n", "<leader><leader>", "<cmd>b#<cr>", { desc = "Switch to last buffer" })
map("n", "<leader>d", "<cmd>bdelete<cr>", { desc = "Delete current buffer" })
map("n", "<leader>-", "<C-w>s", { desc = "Split window below" })
map("n", "<leader>|", "<C-w>v", { desc = "Split window right" })

map("n", "<C-h>", "<C-w>h", { desc = "Focus left window" })
map("n", "<C-j>", "<C-w>j", { desc = "Focus lower window" })
map("n", "<C-k>", "<C-w>k", { desc = "Focus upper window" })
map("n", "<C-l>", "<C-w>l", { desc = "Focus right window" })

map("n", "<C-Left>", "<cmd>vertical resize -2<cr>", { desc = "Decrease window width" })
map("n", "<C-Right>", "<cmd>vertical resize +2<cr>", { desc = "Increase window width" })
map("n", "<C-Up>", "<cmd>resize +2<cr>", { desc = "Increase window height" })
map("n", "<C-Down>", "<cmd>resize -2<cr>", { desc = "Decrease window height" })

-- plugins
map("n", "-", "<cmd>Oil --float<cr>", { desc = "Open parent directory" })
map("n", "<leader>l", "<cmd>Lazy<cr>", { desc = "Open lazy.nvim" })
map("n", "<leader>m", "<cmd>Mason<cr>", { desc = "Open mason.nvim" })

-- fuzzy finder
map("n", "<leader>ff", "<cmd>Telescope find_files<cr>", { desc = "Find files" })
map("n", "<leader>fg", "<cmd>Telescope live_grep<cr>", { desc = "Live grep" })
map("n", "<leader>fb", "<cmd>Telescope buffers<cr>", { desc = "Buffers" })
map("n", "<leader>fh", "<cmd>Telescope help_tags<cr>", { desc = "Help tags" })

-- git
map("n", "<leader>gb", "<cmd>Gitsigns toggle_current_line_blame<cr>", { desc = "Toggle line blame" })
map("n", "<leader>gd", "<cmd>CodeDiff<cr>", { desc = "Git diff" })

-- lsp
map("n", "gD", "<cmd>Trouble lsp_declarations toggle<cr>", { desc = "Goto declarations" })
map("n", "gd", "<cmd>Trouble lsp_definitions toggle<cr>", { desc = "Goto definitions" })
map("n", "gi", "<cmd>Trouble lsp_implementations toggle<cr>", { desc = "Goto implementation" })
map("n", "gR", "<cmd>Trouble lsp_references toggle<cr>", { desc = "Goto references" })

map("n", "<leader>cd", "<cmd>Trouble diagnostics toggle<cr>", { desc = "Diagnostics" })
map("n", "<leader>cD", "<cmd>Trouble diagnostics toggle filter.buf=0<cr>", { desc = "Buffer diagnostics" })
map("n", "<leader>cs", "<cmd>AerialToggle!<cr>", { desc = "Symbols" })

map({ "n", "x" }, "<leader>cf", function()
  require("conform").format({ async = true })
end, { desc = "Format document" })

-- code review
map("n", "<leader>rr", "<cmd>Review<cr>", { desc = "Review working tree" })
map("n", "<leader>rc", "<cmd>Review commits<cr>", { desc = "Review commits" })
map({ "n", "v" }, "<leader>rn", ":Review note<cr>", { desc = "Review: note here" })
map("n", "<leader>re", "<cmd>Review edit<cr>", { desc = "Review: edit comment" })
map("n", "<leader>rd", "<cmd>Review delete<cr>", { desc = "Review: delete comment" })
map("n", "<leader>rx", "<cmd>Review export<cr>", { desc = "Review: export" })
