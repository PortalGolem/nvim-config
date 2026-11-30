-- Add and initilize color scheme

vim.opt.termguicolors = true
vim.pack.add({
  { src = "https://github.com/bluz71/vim-moonfly-colors", name = "moonfly" },
})

vim.cmd [[colorscheme moonfly]]

-- Options

vim.opt.number = true
vim.opt.relativenumber = true
vim.opt.cursorline = true
vim.opt.wrap = false
vim.opt.scrolloff = 15
vim.opt.sidescrolloff = 10

vim.opt.tabstop = 2
vim.opt.shiftwidth = 2
vim.opt.softtabstop = 2
vim.opt.expandtab = true
vim.opt.smartindent = true
vim.opt.autoindent = true

vim.opt.ignorecase = true
vim.opt.smartcase = true
vim.opt.hlsearch = true
vim.opt.incsearch = true

vim.opt.signcolumn = "yes"
vim.opt.showmatch = true
vim.opt.cmdheight = 1
vim.opt.completeopt = "menuone,noinsert,noselect"
vim.opt.showmode = false
vim.opt.pumheight = 10
vim.opt.pumblend = 10
vim.opt.winblend = 0
vim.opt.conceallevel = 0
vim.opt.concealcursor = ""
vim.opt.synmaxcol = 300
vim.opt.fillchars =  { eob = " " } 

local undodir = vim.fn.expand("~/.vim/undodir")
if
  vim.fn.isdirectory(undodir) == 0
then
  vim.fn.mkdir(undodir, "p")
end

vim.opt.backup = false
vim.opt.writebackup = false
vim.opt.swapfile = false
vim.opt.undofile = true
vim.opt.undodir = undodir
vim.opt.updatetime = 300
vim.opt.timeoutlen = 500
vim.opt.ttimeoutlen = 50
vim.opt.autoread = true
vim.opt.autowrite = false

vim.opt.hidden = true
vim.opt.errorbells = false
vim.opt.backspace = "indent,eol,start"
vim.opt.autochdir = false
vim.opt.iskeyword:append("_")
vim.opt.path:append("**")
vim.opt.selection = "inclusive"
vim.opt.mouse = "a"
vim.opt.clipboard:append("unnamedplus")
vim.opt.modifiable = true
vim.opt.encoding = "utf-8"

vim.opt.foldmethod = "expr"
vim.opt.foldexpr = "v:lua.vim.treesitter.foldexpr()"
vim.opt.foldlevel  = 99

vim.opt.splitbelow = true
vim.opt.splitright = true

vim.opt.wildmenu = true
vim.opt.wildmode = "longest:full,full"
vim.opt.diffopt:append("linematch:60")
vim.opt.redrawtime = 1000
vim.opt.maxmempattern = 20000



vim.pack.add({
  { src = "https://github.com/Aasim-A/scrollEOF.nvim", name = "scrollEOF" },
  'https://github.com/nvim-tree/nvim-web-devicons',
  { src = "https://github.com/nvim-lualine/lualine.nvim", name = "lualine" },
  { src = "https://github.com/nvim-treesitter/nvim-treesitter", name = "nvim-treesitter" },
  "https://github.com/akinsho/bufferline.nvim",
  "https://github.com/nvim-lua/plenary.nvim",
  "https://github.com/nvim-telescope/telescope.nvim",
  "https://github.com/nvim-telescope/telescope-file-browser.nvim",
  "https://github.com/folke/which-key.nvim",
})

-- File Browser

require("telescope").setup {
  extensions = {
    file_browser = {
      hijack_netrw = true,
      mappings = {
        ["i"] = {
          -- your custom insert mode mappings
        },
        ["n"] = {
          -- your custom normal mode mappings
        },
      },
    },
  },
}
-- To get telescope-file-browser loaded and working with telescope,
-- you need to call load_extension, somewhere after setup function:
require("telescope").load_extension "file_browser"

-- ScrollEOF so scroll off goes past end of file.
require('scrollEOF').setup()

-- Statusline
require('lualine').setup {
  options = {
    icons_enabled = true,
    theme = 'auto',
    component_separators = { left = '', right = ''},
    section_separators = { left = '', right = ''},
    disabled_filetypes = {
      statusline = {},
      winbar = {},
    },
    ignore_focus = {},
    always_divide_middle = true,
    always_show_tabline = true,
    globalstatus = false,
    refresh = {
      statusline = 1000,
      tabline = 1000,
      winbar = 1000,
      refresh_time = 16, -- ~60fps
      events = {
        'WinEnter',
        'BufEnter',
        'BufWritePost',
        'SessionLoadPost',
        'FileChangedShellPost',
        'VimResized',
        'Filetype',
        'CursorMoved',
        'CursorMovedI',
        'ModeChanged',
      },
    }
  },
  sections = {
    lualine_a = {'mode'},
    lualine_b = {'branch', 'diff', 'diagnostics'},
    lualine_c = {'filename'},
    lualine_x = {'encoding', 'fileformat', 'filetype'},
    lualine_y = {'progress'},
    lualine_z = {'location'}
  },
  inactive_sections = {
    lualine_a = {},
    lualine_b = {},
    lualine_c = {'filename'},
    lualine_x = {'location'},
    lualine_y = {},
    lualine_z = {}
  },
  tabline = {},
  winbar = {},
  inactive_winbar = {},
  extensions = {}
}

--Tabs:

require("bufferline").setup{}

--Treesitter for doing whatever treesitter does

require('nvim-treesitter').setup {
  -- Directory to install parsers and queries to (prepended to `runtimepath` to have priority)
  install_dir = vim.fn.stdpath('data') .. '/site'
}

require('nvim-treesitter').install { 
  'lua', 'javascript', 'python',
  'go', 'c_sharp', 'cmake',
  'cpp', 'c', 'odin',
  'html', 'gdscript', 'gdshader',
  'glsl', 'hlsl', }

-- Keymaps

vim.g.mapleader = " "
vim.g.maplocalleader = " "

vim.keymap.set("n", "<leader>v", ":belowright vsplit | terminal<CR>", {desc = "Open Terminal Verically"})
vim.keymap.set("n", "<leader>h", ":belowright split | terminal<CR>", {desc = "Open Terminal Horizontally"})

vim.keymap.set("t", "<Esc>", "<C-\\><C-n>", {desc = "Exit Terminal"})
vim.keymap.set("t", "<C-g>", "<C-\\><C-n>:q<CR>", {desc = "Close Terminal"})

vim.keymap.set("n", "J", ":bprevious<CR>", {desc = "previous buffer"})
vim.keymap.set("n", "K", ":bnext<CR>", {desc = "next buffer"})

if vim.uv.os_uname().sysname == "Windows_NT" then
  vim.api.nvim_create_autocmd("FileType", {
      pattern = "odin",
      callback = function()
          vim.keymap.set("n", "<leader>b", ":!.\\build.bat<CR>", { buffer = true, desc = "Build" })
      end,
  })
end

if vim.uv.os_uname().sysname == "Linux" then
  vim.api.nvim_create_autocmd("FileType", {
      pattern = "odin",
      callback = function()
          vim.keymap.set("n", "<leader>b", ":!sh ./build.sh<CR>", { buffer = true, desc = "Build" })
      end,
  })
end

local os = vim.uv.os_uname().sysname

vim.api.nvim_create_autocmd("FileType", {
    pattern = "odin",
    callback = function()
        if os == "Windows_NT" then
            vim.keymap.set("n", "<leader>r", function()
                vim.cmd([[!powershell -NoProfile -Command "& { .\build.bat; if ($LASTEXITCODE -eq 0) { $exe = Get-ChildItem '.\build\*.exe' | Select-Object -First 1; if ($exe) { & $exe.FullName } } }"]])
            end, { buffer = true, desc = "Build and run" })

        elseif os == "Linux" then
            vim.keymap.set("n", "<leader>r", function()
                vim.cmd([[!bash -c './build.sh && find ./build -maxdepth 1 -type f -executable | head -n 1 | xargs -r -I {} {}']])
            end, { buffer = true, desc = "Build and run" })
        end
    end,
})

--  File Managment

local home = vim.uv.os_homedir()

vim.keymap.set("n", "<leader>f", ":Telescope file_browser files=false cwd_to_path=true path=" .. home .. "<CR>", {desc = "Browse Files"})
vim.keymap.set("n", "<leader>n", ":Telescope file_browser path=%:p:h select_buffer=true<CR>", {desc = "Browse local files"})
