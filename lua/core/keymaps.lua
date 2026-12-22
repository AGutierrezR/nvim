local keymap = vim.keymap.set

-- ════════════════════════════════════════════════════════════════════════════
-- Essential Operations
-- ════════════════════════════════════════════════════════════════════════════

-- Insert mode mappings
keymap("i", "<C-a>", "<C-o>^", { desc = "Beginning of line" })
keymap("i", "<C-x><C-a>", "<C-a>", { desc = "Insert previously inserted text" })
keymap("c", "<C-a>", "<Home>", { desc = "Beginning of line" })
keymap("c", "<C-x><C-a>", "<C-a>", { desc = "Insert previously inserted text" })

keymap("i", "<C-b>", "<Left>", { desc = "Back one character" })
keymap("c", "<C-b>", "<Left>", { desc = "Move cursor left" })

keymap("i", "<C-d>", '<C-o>"_X', { desc = "Delete character in front" })
keymap("c", "<C-d>", "<BS>", { desc = "Delete character in front" })

keymap("i", "<A-d>", '<C-o>"_dw', { desc = "Delete word in front" })

keymap("i", "<C-e>", "<C-o>$", { desc = "End of line" })

keymap("i", "<C-f>", "<Right>", { desc = "Move cursor right" })
keymap("c", "<C-f>", "<Right>", { desc = "Move cursor right" })
keymap("c", "<C-x><C-f>", "<C-f>", { desc = "Move cursor right" })

keymap("i", "<A-f>", "<Esc>wa", { desc = "Move forward one word" })
keymap("i", "<A-b>", "<Esc>bi", { desc = "Move backward one word" })

keymap("i", "<C-z>", "<C-o>u", { desc = "Undo last change" })

-- Save and go to Normal mode
keymap({ "i", "x" }, "<C-S>", "<Esc><Cmd>silent! update | redraw<CR>", { desc = "Save and go to Normal mode" })

-- Replace word under cursor globally (confirm each match)
keymap("n", "<leader>sr", [[:%s/\<<C-r><C-w>\>/<C-r><C-w>/gcI<Left><Left><Left><Left>]], { desc = "Replace word globally" })

-- Save file
keymap("n", "<C-S>", "<Cmd>silent! update | redraw<CR>", { desc = "Save" })

-- restart
keymap("n", "<leader>re", "<cmd>restart<cr>", { desc = "Restart Neovim" })

-- Quit
-- keymap("n", "<leader>Qq", "<cmd>q<cr>", { desc = "Quit" })
-- keymap("n", "<leader>QQ", "<cmd>qa<cr>", { desc = "Quit All" })

-- Clear search highlighting and multicursors
keymap("n", "<Esc>", function()
  vim.cmd("nohlsearch")
  local mc_ns = vim.api.nvim_create_namespace("nvim.multicursor")
  vim.api.nvim_buf_clear_namespace(0, mc_ns, 0, -1)
end, { silent = true, desc = "Clear search highlighting and multicursors" })

-- remove Q keymap
-- Disable Q (Ex mode) only on Neovim < 0.13
local nvim_version = vim.version()
if nvim_version.major == 0 and nvim_version.minor < 13 then
  keymap("n", "Q", "<nop>")
end

-- quickfix list (toggle open/close)
local function toggle_quickfix()
  local ok = pcall(function()
    if vim.fn.getqflist({ winid = 0 }).winid ~= 0 then
      vim.cmd.cclose()
    else
      vim.cmd.copen()
    end
  end)
  if not ok then
    vim.notify("Quickfix list is empty", vim.log.levels.WARN)
  end
end
keymap("n", "<leader>q", toggle_quickfix, { desc = "Toggle Quickfix List" })
-- keymap("n", "<leader>xq", toggle_quickfix, { desc = "Toggle Quickfix List" })

-- Quickfix (Unimpaird style)
keymap("n", "[q", "<cmd>cprev<CR>", { desc = "Go to prev quickfix item" })
keymap("n", "]q", "<cmd>cnext<CR>", { desc = "Go to next quickfix item" })

-- diagnostic
local diagnostic_goto = function(next, severity)
  return function()
    vim.diagnostic.jump({
      count = (next and 1 or -1) * vim.v.count1,
      severity = severity and vim.diagnostic.severity[severity] or nil,
      float = true,
    })
  end
end
keymap("n", "<leader>cd", vim.diagnostic.open_float, { desc = "Line Diagnostics" })
keymap("n", "]d", diagnostic_goto(true), { desc = "Next Diagnostic" })
keymap("n", "[d", diagnostic_goto(false), { desc = "Prev Diagnostic" })
keymap("n", "]e", diagnostic_goto(true, "ERROR"), { desc = "Next Error" })
keymap("n", "[e", diagnostic_goto(false, "ERROR"), { desc = "Prev Error" })
keymap("n", "]w", diagnostic_goto(true, "WARN"), { desc = "Next Warning" })
keymap("n", "[w", diagnostic_goto(false, "WARN"), { desc = "Prev Warning" })

-- ════════════════════════════════════════════════════════════════════════════
-- Window Navigation (no prefix for speed)
-- ════════════════════════════════════════════════════════════════════════════

-- Windows resizing
keymap("n", "<C-w>.", ":vertical resize +20<cr>")
keymap("n", "<C-w>,", ":vertical resize -20<cr>")

-- ════════════════════════════════════════════════════════════════════════════
-- Line Movement (Visual Mode) / USING MINI.move instead
-- ════════════════════════════════════════════════════════════════════════════

-- keymap("v", "J", ":m .+1<CR>==", { desc = "Move line down in v mode" })
-- keymap("v", "K", ":m .-2<CR>==", { desc = "Move line down in v mode" })
-- keymap("x", "J", ":move '>+1<CR>gv-gv", { desc = "Move line down in x mode" })
-- keymap("x", "K", ":move '<-2<CR>gv-gv", { desc = "Move line down in x mode" })

-- ════════════════════════════════════════════════════════════════════════════
-- Better Navigation
-- ════════════════════════════════════════════════════════════════════════════

-- Wrapped line navigation
keymap({ "n", "x" }, "k", "v:count == 0 ? 'gk' : 'k'", { expr = true, desc = "Up (wrapped)" })
keymap({ "n", "x" }, "j", "v:count == 0 ? 'gj' : 'j'", { expr = true, desc = "Down (wrapped)" })

keymap("n", "<C-d>", "<C-d>zz", { desc = "Scroll half page down and center cursor" })
keymap("n", "<C-u>", "<C-u>zz", { desc = "Scroll half page up and center cursor" })

-- ════════════════════════════════════════════════════════════════════════════
-- Better Editing
-- ════════════════════════════════════════════════════════════════════════════

-- delete single character without copying into register
keymap("n", "x", '"_x')

-- Select last pasted text
keymap("n", "gV", "`[v`]", { desc = "Select last pasted text" })

-- better indent handling
keymap("v", "<", "<gv", { desc = "Indent Left" })
keymap("v", ">", ">gv", { desc = "Indent Right" })

-- Yank block
keymap("n", "YY", "va{Vy", { desc = "Yank Block {}" })

-- Better join lines
keymap("n", "J", "mzJ`z")

-- Split line (opposite of J)
keymap(
  "n",
  "X",
  ":keeppatterns substitute/\\s*\\%#\\s*/\\r/e <bar> normal! ==^<cr>",
  { desc = "Split Line", silent = true }
)

-- Search within visual selection
-- Use <C-\\><C-n> to exit visual mode properly and not <Esc> which can have issues in some terminals
keymap("x", "g/", "<C-\\><C-n>`</\\%V", { silent = false, desc = "Search inside visual selection" })

-- Yank to system clipboard
-- keymap({ "n", "v" }, "<leader>y", '"+y', { desc = "Copy to system clipboard" })
keymap({ "n", "v" }, "gy", '"+y', { desc = "Copy to system clipboard" })

-- Move yank register 0 to system clipboard
keymap({ "n" }, "yc", function()
  local target_register = "+"
  -- Get the content and type of the yank register
  local yank_content = vim.fn.getreg("0")
  local yank_type = vim.fn.getregtype("0")
  -- Move the content to the specified register
  vim.fn.setreg(target_register, yank_content, yank_type)
  print(string.format("Text moved to register '%s'.", target_register))
end, { desc = "Paste register 0 to system clipboard" })

-- copy to to system clipboard (till end of line)
keymap({ "n" }, "gY", '"+y$', { desc = "Yank to clipboard EOL" })

-- paste from the system clipboard
-- keymap({ "n", "v" }, "<leader>p", '"+p', { desc = "Paste from system clipboard" })
keymap({ "n", "v" }, "gp", '"+p', { desc = "Paste from system clipboard" })
keymap({ "n", "v" }, "gP", '"+P', { desc = "Paste from system clipboard (above)" })

-- Helper function to insert empty lines
_G.put_empty_line = function(put_above)
  if type(put_above) == "boolean" then
    vim.o.operatorfunc = "v:lua.put_empty_line"
    vim.g._put_empty_line_above = put_above
    return "g@l"
  end

  local target = vim.fn.line(".") - (vim.g._put_empty_line_above and 1 or 0)
  vim.fn.append(target, vim.fn["repeat"]({ "" }, vim.v.count1))
end

-- NOTE: if you don't want to support dot-repeat, use this snippet:
-- ```
-- keymap('n', 'gO', "<Cmd>call append(line('.') - 1, repeat([''], v:count1))<CR>")
-- keymap('n', 'go', "<Cmd>call append(line('.'),     repeat([''], v:count1))<CR>")
-- ```
keymap("n", "gO", "v:lua.put_empty_line(v:true)", { expr = true, desc = "Put empty line above" })
keymap("n", "go", "v:lua.put_empty_line(v:false)", { expr = true, desc = "Put empty line below" })

-- ════════════════════════════════════════════════════════════════════════════
-- File related Operations
-- ════════════════════════════════════════════════════════════════════════════

-- Create new file
keymap("n", "<leader>fn", "<cmd>enew<cr>", { desc = "New File", silent = true })

-- Copy file paths with line and column numbers
keymap("n", "<leader>fyp", function()
  local file = vim.fn.expand("%:.") -- Relative path
  local line = vim.fn.line(".") -- Current line
  local col = vim.fn.col(".") -- Current column
  local path_with_pos = string.format("%s:%d:%d", file, line, col)

  -- Copy to clipboard
  vim.fn.setreg("+", path_with_pos)
  vim.notify("filepath: " .. path_with_pos .. " has been copied to clipboard", vim.log.levels.INFO)
end, { desc = "Copy relative filepath with line and column", silent = true })

-- Copy different file paths
keymap("n", "<leader>fya", ":let @+ = expand('%:p')<cr>", { desc = "Copy absolute filepath", silent = true })
keymap("n", "<leader>fyr", ":let @+ = expand('%:.')<cr>", { desc = "Copy relative filepath", silent = true })
keymap("n", "<leader>fyn", ":let @+ = expand('%:t')<cr>", { desc = "Copy filename", silent = true })

-- Open current file in system file explorer (like yazi reveal)
keymap("n", "<leader>fO", function()
  local file = vim.fn.expand("%:p")
  if vim.fn.has("mac") == 1 then
    vim.fn.jobstart({ "open", "-R", file }, { detach = true })
  elseif vim.fn.has("unix") == 1 then
    vim.fn.jobstart({ "xdg-open", file }, { detach = true })
  else
    vim.fn.jobstart({ "start", file }, { detach = true })
  end
end, { desc = "Open current file in system file explorer", silent = true })

-- ═══════════════════════════════════════════════════════════════════════════
-- Buffer and Tab Management
-- ════════════════════════════════════════════════════════════════════════════

-- Switch to last accessed buffer
keymap("n", "ga", "<cmd>b#<CR>", { desc = "Switch to last accessed buffer" })

-- Close current buffer
keymap("n", "<leader>bD", "<cmd>:bd<CR>", { desc = "Delete Buffer and Window", silent = true })

-- Tabs
keymap("n", "<C-t>", ":tabnew<cr>", { desc = "New tab" }) -- remove ctags keymap
keymap("n", "<leader><tab><tab>", "<cmd>tabnew<cr>", { desc = "New Tab" })
keymap("n", "<leader><tab>l", "<cmd>tablast<cr>", { desc = "Last Tab" })
keymap("n", "<leader><tab>o", "<cmd>tabonly<cr>", { desc = "Close Other Tabs" })
keymap("n", "<leader><tab>f", "<cmd>tabfirst<cr>", { desc = "First Tab" })
keymap("n", "<leader><tab>]", "<cmd>tabnext<cr>", { desc = "Next Tab" })
keymap("n", "<leader><tab>d", "<cmd>tabclose<cr>", { desc = "Close Tab" })
keymap("n", "<leader><tab>[", "<cmd>tabprevious<cr>", { desc = "Previous Tab" })

-- ════════════════════════════════════════════════════════════════════════════
-- TMUX
-- ════════════════════════════════════════════════════════════════════════════

keymap("n", "<C-f>", "<cmd>silent !tmux neww tmux-sessionizer<CR>")

-- ════════════════════════════════════════════════════════════════════════════
-- Terminal
-- ════════════════════════════════════════════════════════════════════════════

-- Open terminal (like buffer)
keymap("n", "<leader>zt", "<cmd>terminal<cr>", { desc = "Open terminal" })

-- Close terminal
keymap("t", "<esc><esc>", "<c-\\><c-n>")

-- These two keymaps go together because some terminals may register <C-/> as <C-_>
keymap("t", "<C-/>", "<cmd>close<cr>", { desc = "Hide Terminal" })
keymap("t", "<c-_>", "<cmd>close<cr>", { desc = "which_key_ignore" })

-- ════════════════════════════════════════════════════════════════════════════
-- Emacs-style keybindings
-- ════════════════════════════════════════════════════════════════════════════

-- File operations
keymap("n", "<C-x><C-s>", ":w<CR>", { desc = "Save file (Emacs style)" })
keymap("n", "<C-x><C-c>", ":q<CR>", { desc = "Quit (Emacs style)" })

-- ════════════════════════════════════════════════════════════════════════════
-- Spelling
-- https://youtu.be/uLFAMYFmpkE
-- ════════════════════════════════════════════════════════════════════════════

-- Keymap to switch spelling language to English
-- To save the language settings configured on each buffer, you need to add
-- "localoptions" to vim.opt.sessionoptions in the `lua/core/options.lua` file
keymap("n", "<leader>Sle", function()
  vim.opt_local.spelllang = "en"
  vim.cmd("echo 'Spell language set to English'")
end, { desc = "Spelling language English" })

-- Keymap to switch spelling language to Spanish
keymap("n", "<leader>Sls", function()
  vim.opt_local.spelllang = "es"
  vim.cmd("echo 'Spell language set to Spanish'")
end, { desc = "Spelling language Spanish" })

-- Keymap to switch spelling language to both spanish and english
keymap("n", "<leader>Slb", function()
  vim.opt_local.spelllang = "en,es"
  vim.cmd("echo 'Spell language set to Spanish and English'")
end, { desc = "Spelling language Spanish and English" })

-- Accept the first spelling suggestion
keymap("n", "<leader>Ss", function()
  -- Simulate pressing "z=" with "m" option using feedkeys
  -- vim.api.nvim_replace_termcodes ensures "z=" is correctly interpreted
  -- 'm' is the {mode}, which in this case is 'Remap keys'. This is default.
  -- If {mode} is absent, keys are remapped.
  --
  -- I tried this keymap as usually with
  vim.cmd("normal! 1z=")
  -- But didn't work, only with nvim_feedkeys
  -- vim.api.nvim_feedkeys(vim.api.nvim_replace_termcodes("z=", true, false, true), "m", true)
end, { desc = "Spelling suggestions" })

-- Add word under the cursor as a good word
keymap("n", "<leader>Sg", function()
  vim.cmd("normal! zg")
  -- I do a write so that harper is updated
  vim.cmd("silent write")
end, { desc = "Spelling add word to spellfile" })

-- Undo zw, remove the word from the entry in 'spellfile'.
keymap("n", "<leader>Su", function()
  vim.cmd("normal! zug")
end, { desc = "Spelling undo, remove word from list" })

-- Repeat the last spell correction on all instances of the corrected word
keymap("n", "<leader>Sr", function()
  vim.cmd("spellrepall")
end, { desc = "Spelling repeat correction all instances" })

