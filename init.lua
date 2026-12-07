--color
vim.pack.add ({
  { src = "https://github.com/ricardoraposo/gruvbox-minor.nvim"},
})
vim.opt.termguicolors = true -- 24-bit RGB (for modern color schemes)
vim.cmd.colorscheme("gruvbox-minor")

-- line settings
vim.opt.number = true
vim.opt.relativenumber = true
vim.opt.wrap = true

-- tabs & indents 
vim.opt.tabstop = 2 -- spaces for <Tab>
vim.opt.shiftwidth = 2 -- spaces for auto-indent
vim.opt.expandtab = true -- convert tabs to spaces
vim.opt.smartindent = true -- auto-indent new lines smartly

-- scrolling & appearance
vim.opt.scrolloff = 6 -- keep at least these no. of lines visible
vim.opt.cursorline = true -- show line cursor is on

-- text search
vim.opt.ignorecase = true
vim.opt.smartcase = true -- case-sensitive if uppercase is used
vim.opt.hlsearch = true --highlight all matches
vim.opt.incsearch = true -- jump to matches while typing

--style and behavior
vim.opt.clipboard = "unnamedplus" --sync nvim clipboard with OS
vim.opt.undofile = true --save undo history to disk
vim.opt.splitright = true -- open vertical split to the right
vim.opt.splitbelow = true -- open horizontal split below
vim.opt.errorbells = false -- no beeping
vim.opt.encoding = "UTF-8" -- character storage in buffers


-- file explorer
vim.g.netrw_banner = 0 -- no info at the topk
vim.g.netrw_liststyle = 3 -- 'tree' like
vim.g.netrw_winsize = 18 -- width in explorer(percentage)


-- keybindings
-- --------------------------------------------------
vim.g.mapleader = " "
vim.g.maplocalleader = " "


vim.keymap.set("n", "<Esc>", "<cmd>nohlsearch<CR>", {
	desc = "clear search highlights"
}) -- undo higlighting when done

-- tab manipulation
vim.keymap.set("n", "<Leader>tc", ":tabnew<CR>")
vim.keymap.set("n", "<Leader>tn", ":tabnext<CR>")
vim.keymap.set("n", "<Leader>tp", ":tabprev<CR>")
vim.keymap.set("n", "<Leader>td", ":tabclose<CR>")

-- buffer
vim.keymap.set("n", "<Leader>bn", ":bn<CR>")
vim.keymap.set("n", "<Leader>bp", ":bp<CR>")

-- find and explorer
vim.keymap.set("n", "<Leader>f", ":find ") -- file in current path
vim.keymap.set("n", "<Leader>s", "/") -- word current file
vim.keymap.set("n", "<Leader>e", ":Lexplore<CR>") -- file explorer


-- Lualine
-- --------------------------------------------------
vim.pack.add ({
  "https://github.com/nvim-tree/nvim-web-devicons",
  "https://github.com/nvim-lualine/lualine.nvim"
})

require("lualine").setup({
  options = {
    theme = "auto", -- Automatically matches your current colorscheme
    globalstatus = true, -- Single statusline across all splits
    component_separators = { left = "|", right = "|" },
    section_separators = { left = " ", right = " " },
  },
  sections = {
    lualine_a = { "mode" },
    lualine_b = { "branch", "diff", "diagnostics" },
    lualine_x = { "" },
    lualine_y = { "encoding","fileformat", "filetype","progress" },
    lualine_z = { "location" },
  },
})


-- LSP
-- --------------------------------------------------
vim.pack.add ({
  { src = "https://github.com/neovim/nvim-lspconfig"},
})

vim.lsp.enable ({ 'lua_lsp', 'gopls', 'clangd', 'c3lsp' })

-- warnings and errors
vim.keymap.set("n", "<Leader>li", vim.diagnostic.open_float) -- lsp info
vim.keymap.set("n", "<Leader>lw", function() -- lsp warings(lw)
  local enabled = not vim.diagnostic.is_enabled()
  vim.diagnostic.enable(enabled)
  vim.notify("Diagnostics " .. (enabled and "ON" or "OFF"))
end,
  { desc = "Toggle LSP diagnostics"}
)

-- autocomplete
vim.opt.autocomplete = true
vim.keymap.set("n", "<Leader>la", function() -- lsp autocomplete(la)
  vim.opt.autocomplete = not vim.opt.autocomplete:get()
  vim.notify("Autocomplete " .. (vim.opt.autocomplete:get()
  and "ON" or "OFF"))
end,
  { desc = "Toggle autocomplete" }
)

vim.opt.complete:append ("o")
vim.opt.completeopt = { "menuone", "noselect" }

vim.opt.pumheight = 4 -- popup menu (pum)
vim.opt.pumborder = "rounded"
-- use Ctrl+n and Ctrl+p to navigate the popup (or arrows)
-- Ctrl+y to select (or enter)

