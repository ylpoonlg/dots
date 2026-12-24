"*****************************************************************************
"" Basic Setup
"*****************************************************************************"
"" Encoding
set encoding=utf-8

"" Fix backspace indent
set backspace=indent,eol,start

"" Tabs. May be overridden by autocmd rules
set expandtab
set smarttab
set smartindent
set linebreak
set nowrap
set tabstop=4
set shiftwidth=4
set softtabstop=4

"" Enable hidden buffers
set hidden

"" Searching
set hlsearch
set incsearch
set ignorecase
set smartcase

set noswapfile
set nobackup
set undofile
set undodir=~/.vim/undodir
set history=512

set number
set relativenumber
set laststatus=2
set showtabline=1
set cursorline
set modeline
set noshowmode
set showmatch

syntax on
set termguicolors

set mouse=a
set splitright
set splitbelow
set nocompatible
set wildmenu


"*****************************************************************************
"" Styles
"*****************************************************************************

colorscheme koehler

highlight Normal guibg=NONE ctermbg=NONE
highlight NonText guibg=NONE ctermbg=NONE
highlight LineNr guibg=NONE guifg=#555555 ctermbg=NONE
highlight CursorLine guibg=#0a0a0a ctermbg=black
highlight CursorLineNr guibg=#0a0a0a ctermbg=black
highlight ErrorMsg guibg=NONE cterm=NONE
highlight ModeMsg guibg=NONE guifg=white ctermbg=NONE
highlight StatusLine guibg=black guifg=white
highlight EndOfBuffer guibg=NONE ctermbg=NONE

"*****************************************************************************
"" Mappings
"*****************************************************************************

let g:mapleader = ' '
let g:maplocalleader = '\\'

" Search mappings: These will make it so that going to the next one in a
" search will center on the line it's found in.
nnoremap n nzzzv
nnoremap N Nzzzv

"" Tabs
nnoremap <leader>Tc :tabnew<CR>
nnoremap <leader>Tn :tabnext<CR>
nnoremap <leader>Tp :tabprev<CR>

"" Buffers
nnoremap <leader>bn :bnext<CR>
nnoremap <leader>bp :bprev<CR>
nnoremap <leader>bd :bdelete<CR>

noremap H ^
noremap L $

"" Copy/Paste/Cut
if has('unnamedplus')
  set clipboard=unnamed,unnamedplus
endif

noremap YY "+y<CR>
noremap <leader>p "+gP<CR>
noremap XX "+x<CR>

"" Clean search (highlight)
nnoremap <silent> <leader><space> :noh<cr>

"" Switching windows
noremap <C-j> <C-w>j
noremap <C-k> <C-w>k
noremap <C-l> <C-w>l
noremap <C-h> <C-w>h

"" Vmap for maintain Visual Mode after shifting > and <
vmap < <gv
vmap > >gv

vmap H ^
vmap L $

"" Move visual block
vnoremap J :m '>+1<CR>gv=gv
vnoremap K :m '<-2<CR>gv=gv

"*****************************************************************************
"" Abbreviations
"*****************************************************************************
cnoreabbrev W! w!
cnoreabbrev Q! q!
cnoreabbrev Qall! qall!
cnoreabbrev Wq wq
cnoreabbrev Wa wa
cnoreabbrev wQ wq
cnoreabbrev WQ wq
cnoreabbrev W w
cnoreabbrev Q q
cnoreabbrev Qall qall

"*****************************************************************************
"" Commands
"*****************************************************************************

" remove trailing whitespaces
command! FixWhitespace :%s/\s\+$//e

"*****************************************************************************
"" Other
"*****************************************************************************

" ARM ASM
autocmd BufRead,BufNewFile *.s set filetype=armasm
autocmd FileType armasm setlocal tabstop=2
