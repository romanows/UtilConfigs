-- copy this into ~/.config/nvim/lua/custom.lua and add `require("custom")`
-- into ~/.config/nvim/init.lua

-- Change leader key to space
vim.g.mapleader = " "

-- Colorscheme and syntax
vim.cmd("colorscheme desert")
vim.cmd("syntax on")

-- Global defaults: 4 spaces, no smartindent
vim.opt.number = true
vim.opt.wrap = false
vim.opt.hlsearch = true
vim.opt.expandtab = true
vim.opt.tabstop = 4
vim.opt.softtabstop = 4
vim.opt.shiftwidth = 4
vim.opt.autoindent = true
vim.opt.smartindent = false
vim.opt.cindent = false
vim.cmd("filetype plugin indent on")

-- Disable auto-comment continuation on Enter or o/O
vim.api.nvim_create_autocmd("FileType", {
  pattern = "*",
  callback = function()
    vim.opt_local.formatoptions:remove({ "r", "o" })
  end,
})

-- 2-space overrides (bash/sh and web)
vim.api.nvim_create_autocmd("FileType", {
  pattern = { "sh", "bash", "html", "css", "javascript" },
  callback = function()
    vim.opt_local.expandtab = true
    vim.opt_local.tabstop = 2
    vim.opt_local.softtabstop = 2
    vim.opt_local.shiftwidth = 2
  end,
})

-- Keymaps
vim.keymap.set("i", "jj", "<Esc>")

vim.api.nvim_create_autocmd("FileType", {
  pattern = "tex",
  callback = function()
    vim.keymap.set("n", "<F1>", "0i% <Esc>j", { buffer = true })
  end,
})


-------------------------------------------------------------------------------
-------------------------------------------------------------------------------
-- Helper to trim whitespace on selected filetypes
-------------------------------------------------------------------------------
-------------------------------------------------------------------------------
local function trim_whitespace_and_trailing_newlines()
  local view = vim.fn.winsaveview()

  -- Strip trailing spaces/tabs on all lines
  vim.cmd([[keeppatterns %s/\s\+$//e]])

  -- Collapse multiple trailing blank lines at EOF down to at most one
  local last = vim.fn.line("$")
  while last > 1 and vim.fn.getline(last):match("^%s*$") and vim.fn.getline(last - 1):match("^%s*$") do
    vim.cmd(last .. "delete _")
    last = last - 1
  end
  if last > 1 and vim.fn.getline(last):match("^%s*$") then
    vim.cmd(last .. "delete _")
  end

  vim.fn.winrestview(view)
end

vim.api.nvim_create_user_command("TrimWhitespace", trim_whitespace_and_trailing_newlines, {
  desc = "Strip trailing whitespace and extra trailing blank lines",
})

-- Manual trigger on any buffer/filetype
vim.keymap.set("n", "<leader>tw", trim_whitespace_and_trailing_newlines, {
  desc = "Strip trailing whitespace and extra trailing blank lines",
})

local trim_whitespace_and_newlines_filetypes = {
  "rust",
  "python",
  "javascript",
  "sql",
  "mysql",
  "plsql",
  "sh",
  "bash",
  "lua",
}

vim.api.nvim_create_autocmd("BufWritePre", {
  pattern = trim_whitespace_and_newlines_filetypes,
  callback = trim_whitespace_and_trailing_newlines,
})


-------------------------------------------------------------------------------
-------------------------------------------------------------------------------
-- Rust LSP
-------------------------------------------------------------------------------
-------------------------------------------------------------------------------
-- On neovim v0.8 - v0.10
vim.api.nvim_create_autocmd('FileType', {
  pattern = 'rust',
  callback = function()
    vim.lsp.start({
      name = 'rust-analyzer',
      cmd = { 'rust-analyzer' },
      root_dir = vim.fs.dirname(vim.fs.find({ 'Cargo.toml', '.git' }, { upward = true })[1]),
    })
  end,
})

-- On neovim v0.11
-- vim.lsp.config('rust_analyzer', {
--   cmd = { 'rust-analyzer' },
--   filetypes = { 'rust' },
--   root_markers = { 'Cargo.toml', '.git' },
-- })
-- vim.lsp.enable('rust_analyzer')
