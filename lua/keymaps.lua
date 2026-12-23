-- All custom key mappings live here.
-- Loaded after lazy.nvim so the plugins are available.
local function map(lhs, rhs, desc)
  vim.keymap.set("n", lhs, rhs, { desc = desc })
end

-- General
map("<leader>yr", function()
  local rel_path = vim.fn.expand("%")
  if rel_path == "" then
    vim.notify("No file associated with buffer", vim.log.levels.WARN)
    return
  end
  vim.fn.setreg("*", rel_path)
  vim.notify("Copied path: " .. rel_path, vim.log.levels.INFO)
end, "Copy relative file path")

-- File explorer (Neo-tree)
map("|", "<cmd>Neotree toggle action=focus source=filesystem position=left<cr>", "Toggle file explorer")
map("<leader>gs", "<cmd>Neotree toggle action=focus source=git_status position=float<cr>", "Toggle git status window")

-- Git (gitsigns)
local gitsigns = require("gitsigns")
map("<leader>gp", gitsigns.preview_hunk, "Preview hunk")
map("<leader>gd", gitsigns.diffthis, "Diff this file")
map("<leader>gg", "<cmd>Gitsigns<cr>", "Gitsigns actions")
map("<leader>gl", "<cmd>Gitsigns blame_line full=true<cr>", "Blame line (full)")

-- Find (Telescope)
local builtin = require("telescope.builtin")
map("<leader>ff", builtin.find_files, "Find files")
map("<leader>fg", builtin.live_grep, "Live grep")
map("<leader>fb", builtin.buffers, "Buffers")
map("<leader>fh", builtin.help_tags, "Help tags")
map("<leader>fj", builtin.current_buffer_fuzzy_find, "Find in current file")
map("<leader>fo", builtin.lsp_document_symbols, "Document symbols")
map("<leader>fr", builtin.lsp_references, "References")
map("<leader>fi", builtin.lsp_implementations, "Implementations")

-- LSP
map("K", vim.lsp.buf.hover, "Hover")
map("gd", vim.lsp.buf.definition, "Go to definition")
map("<leader>ca", vim.lsp.buf.code_action, "Code action")
