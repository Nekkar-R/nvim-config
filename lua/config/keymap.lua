local map = vim.api.nvim_set_keymap

-- buffer
map("n", "<leader>h", "<cmd>bprev<CR>", { desc = "Buffer prev", silent = true })
map("n", "<leader>l", "<cmd>bnext<CR>", { desc = "Buffer next", silent = true })
map("n", "<leader>d", "<cmd>bd<CR>", { desc = "Delete buffer", silent = true })

-- terminal
local term = { buf = nil, win = nil }

local function toggle_float_term()
  -- 表示中なら隠す
  if term.win and vim.api.nvim_win_is_valid(term.win) then
    vim.api.nvim_win_hide(term.win)
    term.win = nil
    return
  end

  local new = false
  if not (term.buf and vim.api.nvim_buf_is_valid(term.buf)) then
    term.buf = vim.api.nvim_create_buf(false, true)
    new = true
  end

  local w = math.floor(vim.o.columns * 0.8)
  local h = math.floor(vim.o.lines * 0.8)
  term.win = vim.api.nvim_open_win(term.buf, true, {
    relative = "editor",
    width = w,
    height = h,
    col = math.floor((vim.o.columns - w) / 2),
    row = math.floor((vim.o.lines - h) / 2),
    style = "minimal",
    border = "rounded",
  })

  if new then
    vim.fn.termopen(vim.o.shell)
  end
  vim.cmd("startinsert")
end

vim.keymap.set({ "n", "t" }, "<C-t>", toggle_float_term, { desc = "Floating terminal" })
