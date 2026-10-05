vim.g.clipboard = {
  name = "win32yank",
  copy = {
    ["+"] = "win32yank.exe -i --crlf",
    ["*"] = "win32yank.exe -i --crlf",
  },
  paste = {
    ["+"] = "win32yank.exe -o --lf",
    ["*"] = "win32yank.exe -o --lf",
  },
  cache_enabled = 0,
}

-- quoted from https://github.com/watasuke102/dotfiles/blob/31cc30cb604493d14c5f086d8dd252504c0e2dcf/.config/nvim/lua/base.lua.

vim.opt["clipboard"] = "unnamedplus"
vim.g.mapleader = " "

vim.opt.clipboard:append({ "unnamedplus", "unnamed" })
vim.opt.encoding = "utf-8"
vim.opt.list = false
vim.opt.number = true

-- relative number
vim.opt.rnu = true
vim.opt.swapfile = false
vim.opt.mouse = ""
vim.opt.backspace = "indent,eol,start"

vim.opt.smarttab = true
vim.opt.expandtab = true
-- use same indentation for new line
vim.opt.autoindent = true
vim.opt.smartindent = true
-- amount of automatic indent
vim.opt.shiftwidth = 2
-- amount of indentation by <Tab>
vim.opt.tabstop = 2

vim.opt.incsearch = true
vim.opt.hlsearch = true
-- case sensitive only when the pattern contains upper char
vim.opt.smartcase = true

vim.opt.completeopt = {
  "fuzzy",
  "popup",
  "menuone", -- show menu even if only one candidate
  "noinsert",
}

vim.api.nvim_create_autocmd("CursorHold", {
  callback = function()
    vim.diagnostic.open_float(nil, {
      focusable = false,
      close_events = { "BufLeave", "CursorMoved", "InsertEnter", "FocusLost" },
      border = "rounded",
      source = "always", -- どのLSPからのエラーか表示
      prefix = " ",
      scope = "cursor",
    })
  end,
})

vim.opt.updatetime = 300
