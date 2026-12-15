" --- General ---
set nocompatible             " Disable Vi compatibility
set encoding=utf-8           " UTF-8 encoding
set hidden                   " Switch buffers without saving
set mouse=a                  " Enable mouse support
set clipboard=unnamedplus    " Use system clipboard (if supported)

" --- Appearance ---
syntax on                   " Syntax highlighting
set number                  " Show line numbers
set relativenumber          " Relative line numbers
set cursorline              " Highlight current line
set showmatch               " Highlight matching brackets
set laststatus=2            " Always show status line
set showcmd                 " Show partial commands
set wildmenu                " Enhanced command completion
set scrolloff=5             " Keep 5 lines around cursor
set background=dark         " Dark terminal background

" --- Indentation ---
set tabstop=4               " Tab displays as 4 spaces
set shiftwidth=4            " Indent by 4 spaces
set softtabstop=4           " Editing tab width
set expandtab               " Insert spaces instead of tabs
set autoindent              " Preserve indentation
set smartindent             " Smart indentation

" --- Search ---
set ignorecase              " Case-insensitive search
set smartcase               " Case-sensitive if uppercase used
set incsearch               " Search while typing
set hlsearch                " Highlight search matches

" --- Editing ---
set backspace=indent,eol,start
set nowrap                  " Disable line wrapping
set splitbelow              " Horizontal splits below
set splitright              " Vertical splits right
set undofile                " Persistent undo
set undodir=~/.vim/undo//   " Dir for undo files
set history=1000            " Command history
set updatetime=300          " Faster CursorHold events

" --- Whitespace ---
set list
set listchars=tab:>-,trail:.,extends:>,precedes:<

" --- ESC Delay ---
set timeoutlen=1000   " Wait 1 second for user-defined multi-key mappings
set ttimeoutlen=10    " Wait only 10 milliseconds for terminal keycode sequences

" --- Useful Keybindings ---
let mapleader = " "

" Clear search highlighting
nnoremap <leader>h :nohlsearch<CR>

" Save quickly
nnoremap <leader>w :w<CR>

" Quit quickly
nnoremap <leader>q :q<CR>

" Navigate splits with Ctrl + hjkl
nnoremap <C-h> <C-w>h
nnoremap <C-j> <C-w>j
nnoremap <C-k> <C-w>k
nnoremap <C-l> <C-w>l

" Keep selection when indenting
vnoremap < <gv
vnoremap > >gv

" --- Filetype Support ---
filetype plugin indent on

" --- Filetype-Specific Settings ---
augroup custom_filetypes
    autocmd!
    autocmd FileType yaml setlocal shiftwidth=2 tabstop=2 softtabstop=2
    autocmd FileType json setlocal shiftwidth=2 tabstop=2 softtabstop=2
    autocmd FileType make setlocal noexpandtab
augroup END
