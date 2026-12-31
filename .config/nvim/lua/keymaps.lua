-- prevent comments when pressing o for new line
vim.api.nvim_create_autocmd("FileType", {
  pattern = "*",
  callback = function()
    -- remove 'c', 'r', 'o' from formatoptions
    vim.opt_local.formatoptions:remove { "c", "r", "o" }
  end,
})

vim.api.nvim_set_keymap("n", "<C-n>", ":Neotree toggle<CR>", { noremap = true, silent = true })

vim.api.nvim_set_keymap("n", "<space><space>", ":w<CR>", { noremap = true, silent = true })

vim.api.nvim_set_keymap("n", "<space>gh", ":q<CR>:q<CR>", { noremap = true, silent = true })

vim.api.nvim_set_keymap(
  "n",
  "<space>v",
  ":vsplit<CR>",
  { noremap = true, silent = true, desc = "Split window vertically" }
)
vim.api.nvim_set_keymap(
  "n",
  "<space>h",
  ":split<CR>",
  { noremap = true, silent = true, desc = "Slit window horizontally" }
)
vim.api.nvim_set_keymap("n", "<space>q", ":close<CR>", { noremap = true, silent = true, desc = "Close window" })

-- Remap for dealing with word wrap
vim.keymap.set("n", "k", "v:count == 0 ? 'gk' : 'k'", { expr = true, silent = true })
vim.keymap.set("n", "j", "v:count == 0 ? 'gj' : 'j'", { expr = true, silent = true })

-- Keymaps for better default experience
vim.keymap.set("n", "H", "^", { silent = true })
vim.keymap.set("n", "L", "$", { silent = true })

-- Move text up and down
vim.keymap.set("v", "K", ":m '<-2<CR>gv=gv", { silent = true })
vim.keymap.set("v", "J", ":m '>+1<CR>gv=gv", { silent = true })

-- Key cursor in place when moving following line up
vim.keymap.set("n", "J", "mzJ`z")

-- Prevent overwriting sys clipboard when deleting textjo
-- vim.keymap.set("n", "dd", '"_dd', { noremap = true, silent = true })
-- vim.keymap.set("n", "d", '"_d', { noremap = true, silent = true })
-- vim.keymap.set("n", "c", '"_c', { noremap = true, silent = true })
--
-- -- Map delete in visual mode to use the black hole register
-- vim.keymap.set("v", "d", '"_d', { noremap = true, silent = true })
--
-- -- map 'c' to use the black hole register in normal mode
-- vim.keymap.set("n", "c", '"_c', { noremap = true, silent = true })
--
-- vim.keymap.set("v", "c", '"_c', { noremap = true, silent = true })
-- Map 'c' to use the black hole register in visual mode

--
-- vim.api.nvim_set_keymap(
--   "n",
--   "<leader><f2>",
--   "<cmd>lua require('telescope.builtin').grep_string({search = vim.fn.expand(\"<cword>\")})<cr>",
--   {}
-- )

vim.keymap.set("n", "<leader><", ":vertical resize -10<CR>")
vim.keymap.set("n", "<leader>>", ":vertical resize +10<CR>")

vim.api.nvim_set_keymap(
  "n",
  "<leader>sd",
  [[<cmd>lua require('telescope.builtin').grep_string()<cr>]],
  { silent = true, noremap = true, desc = "Find occurence of hovered word in project" }
)

vim.opt.wrap = true

vim.opt.swapfile = false
vim.opt.backup = false
vim.opt.writebackup = false

-- Load file navigation utilities
local file_nav = require "utils.file_navigation"
local productivity = require "utils.productivity"

-- Open or create test file for current file
vim.keymap.set(
  "n",
  "<leader>ot",
  file_nav.open_test_file,
  { noremap = true, silent = true, desc = "Open or create test file" }
)

-- Open or create Storybook story file for current file
vim.keymap.set(
  "n",
  "<leader>os",
  file_nav.open_story_file,
  { noremap = true, silent = true, desc = "Open or create Storybook story file" }
)

-- Productivity keymaps
vim.keymap.set(
  "n",
  "<leader>pt",
  productivity.run_test,
  { noremap = true, silent = true, desc = "Run test for current file" }
)
vim.keymap.set(
  "n",
  "<leader>it",
  productivity.insert_todo,
  { noremap = true, silent = true, desc = "Insert TODO comment" }
)
vim.keymap.set(
  "n",
  "<leader>il",
  productivity.insert_console_log,
  { noremap = true, silent = true, desc = "Insert console.log" }
)
vim.keymap.set(
  "v",
  "<leader>il",
  productivity.insert_console_log,
  { noremap = true, silent = true, desc = "Insert console.log" }
)
vim.keymap.set(
  "n",
  "<leader>iL",
  productivity.fuzzy_console_log,
  { noremap = true, silent = true, desc = "Fuzzy find variable to log" }
)

-- Jump list navigation
vim.keymap.set("n", "<leader>j", "<C-o>", { noremap = true, silent = true, desc = "Go back in jump list" })
vim.keymap.set("n", "<leader>k", "<C-i>", { noremap = true, silent = true, desc = "Go forward in jump list" })

-- Quickfix list
vim.keymap.set("n", "<leader>xn", "<cmd>cnext<cr>")
vim.keymap.set("n", "<leader>xp", "<cmd>cprev<cr>")

-- Toggle quickfix
vim.keymap.set("n", "<leader>xc", function()
  for _, win in ipairs(vim.fn.getwininfo()) do
    if win.quickfix == 1 then
      vim.cmd "cclose"
      return
    end
  end
  vim.cmd "copen"
end)

-- Quickfix remove current entry
vim.keymap.set("n", "<leader>xd", function()
  local idx = vim.fn.getqflist({ idx = 0 }).idx
  vim.cmd(idx .. "cc")
  vim.cmd("cfilter! " .. vim.fn.expand "<cword>")
end)

-- Quickfix clear list
vim.keymap.set("n", "<leader>xx", "<cmd>cexpr []<cr>")
-- Quickfix populate with diagnostics for all buffers
vim.keymap.set("n", "<leader>xe", function() vim.diagnostic.setqflist { open = true } end)

-- Neotest
local neotest = require "neotest"

vim.keymap.set("n", "<leader>tt", function() neotest.run.run() end, { desc = "Run nearest test" })

vim.keymap.set(
  "n",
  "<leader>tf",
  function() neotest.run.run(vim.fn.expand "%") end,
  { desc = "Run all tests in current file" }
)

vim.keymap.set("n", "<leader>ts", function() require("neotest").summary.toggle() end, { desc = "Toggle test summary" })

vim.keymap.set(
  "n",
  "<leader>to",
  function() neotest.output.open { enter = true } end,
  { desc = "Show test output (current test)" }
)

vim.keymap.set(
  "n",
  "<leader>tO",
  function() neotest.output.open { enter = true } end,
  { desc = "Show test output (cursor-based)" }
)

vim.keymap.set(
  "n",
  "<leader>tp",
  function() neotest.output_panel.toggle() end,
  { desc = "Toggle persistent output panel" }
)

vim.keymap.set("n", "<leader>tl", function() require("neotest").run.run_last() end, { desc = "Run last test" })

vim.keymap.set("n", "<leader>go", "<cmd>Gvsplit HEAD:%<CR>", { silent = true, desc = "Open current file at HEAD" })

-- Git: browse changed files
vim.keymap.set("n", "<leader>fg", function() Snacks.picker.git_status() end, { desc = "Git status (changed files)" })

-- Git: open combined staged and unstaged diff
vim.keymap.set("n", "<leader>od", function()
  local diff = vim.fn.systemlist "git diff --cached"

  vim.cmd "tabnew"
  vim.bo.buftype = "nofile"
  vim.bo.bufhidden = "wipe"
  vim.bo.swapfile = false
  vim.bo.filetype = "diff"

  vim.api.nvim_buf_set_lines(0, 0, -1, false, diff)
  vim.bo.modified = false
  vim.cmd "normal! gg"
end, { desc = "Open staged and unstaged diff" })

vim.keymap.set("n", "<leader>n", "<cmd>Neotree focus<CR>", {
  noremap = true,
  silent = true,
  desc = "Focus Neo-tree",
})

-- Open new file
vim.keymap.set("n", "<leader>on", "<cmd>enew<CR>", {
  noremap = true,
  silent = true,
  desc = "New file",
})

-- Focus neotree
vim.keymap.set("n", "<C-n>", function()
  local current_win = vim.api.nvim_get_current_win()

  vim.cmd "Neotree toggle"

  if vim.api.nvim_win_is_valid(current_win) then vim.api.nvim_set_current_win(current_win) end
end, { noremap = true, silent = true, desc = "Toggle Neo-tree" })

-- Go to previous window
vim.keymap.set("n", "<leader>r", "<C-w>p", {
  noremap = true,
  silent = true,
  desc = "Return to previous window",
})

-- Move windows
vim.keymap.set("n", "<leader>wh", "<C-w>H", {
  desc = "Move window left",
})

vim.keymap.set("n", "<leader>wl", "<C-w>L", {
  desc = "Move window right",
})

vim.keymap.set("n", "<leader>wk", "<C-w>K", {
  desc = "Move window up",
})

vim.keymap.set("n", "<leader>wj", "<C-w>J", {
  desc = "Move window down",
})

vim.keymap.set("n", "<Leader>ob", "<Cmd>Tsc<CR>", {
  desc = "TypeScript build check",
})

-- Yank current file's absolute path to system clipboard
vim.keymap.set("n", "<leader>yp", function()
  local path = vim.fn.expand "%:p"
  vim.fn.setreg("+", path)
  vim.notify("Yanked file path to clipboard", vim.log.levels.INFO)
end, {
  noremap = true,
  silent = true,
  desc = "Yank current file path",
})

-- Create a new file in the current file's directory
vim.keymap.set("n", "<leader>of", function()
  local dir = vim.fn.expand "%:p:h"

  if dir == "" or dir == "." then dir = vim.fn.getcwd() end

  vim.ui.input({ prompt = "New file: " }, function(filename)
    if not filename or filename == "" then return end

    local path = dir .. "/" .. filename

    vim.cmd("edit " .. vim.fn.fnameescape(path))
  end)
end, {
  noremap = true,
  silent = true,
  desc = "Create file in current directory",
})

-- Duplicate current file in the same directory
vim.keymap.set("n", "<leader>oF", function()
  local current_file = vim.fn.expand "%:p"

  if current_file == "" then
    vim.notify("No file is currently open", vim.log.levels.WARN)
    return
  end

  local dir = vim.fn.expand "%:p:h"
  local filename = vim.fn.expand "%:t"

  vim.ui.input({ prompt = "Copy file as: ", default = filename }, function(new_name)
    if not new_name or new_name == "" then return end

    local new_path = dir .. "/" .. new_name

    if vim.fn.filereadable(new_path) == 1 then
      vim.notify("File already exists!", vim.log.levels.ERROR)
      return
    end

    local lines = vim.api.nvim_buf_get_lines(0, 0, -1, false)

    vim.fn.writefile(lines, new_path)

    vim.cmd("edit " .. vim.fn.fnameescape(new_path))

    vim.notify("Created copy: " .. new_name, vim.log.levels.INFO)
  end)
end, {
  noremap = true,
  silent = true,
  desc = "Duplicate current file",
})
