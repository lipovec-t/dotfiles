call plug#begin()
" Default plugin directory:
"   - Vim (Linux/macOS): '~/.vim/plugged'

Plug 'tmhedberg/SimpylFold'
Plug 'Vimjas/vim-python-pep8-indent'
Plug 'Valloric/YouCompleteMe'
Plug 'dense-analysis/ale'
Plug 'preservim/nerdtree'
Plug 'ctrlpvim/ctrlp.vim'
Plug 'preservim/nerdcommenter'
Plug 'christoomey/vim-tmux-navigator'

" Call plug#end to update &runtimepath and initialize the plugin system.
" - It automatically executes `filetype plugin indent on` and `syntax enable`
call plug#end()

" Put non-Plugin stuff after this line
set relativenumber
set autoindent
set mouse=a
colorscheme slate
hi Normal guibg=NONE ctermbg=NONE
set guifont=JetBrains\ Mono
set splitbelow
set splitright
let mapleader=" "
nnoremap <leader>s :w<CR>
nnoremap <leader>q :q<CR>
nnoremap <leader>w :bd<CR>

" Split navigations
nnoremap <C-J> <C-W><C-J>
nnoremap <C-K> <C-W><C-K>
nnoremap <C-L> <C-W><C-L>
nnoremap <C-H> <C-W><C-H>

"------------------------------------------------------------------
" Handle buffers
"------------------------------------------------------------------
" Toggles between the current and most recently used buffers
nnoremap <leader><tab> :b#<cr>

" See a list with all buffers and their numbers
" nnoremap <leader>bb :buffers<cr>:b<space>

" CtrlP Buffer feature
nnoremap <leader>t :CtrlPBuffer<CR>

" Switch between buffers
nnoremap <tab> :bnext<CR>

" CtrlP
nnoremap <leader>p :CtrlP<CR>
"------------------------------------------------------------------

" Enable folding using za
set foldmethod=indent
set foldlevel=99

" Syntax highlighting
" filetype plugin indent on - automatically triggerd by vim-plug
autocmd BufRead,BufNewFile *.py let python_highlight_all=1
" syntax on - automatically triggered by vim-plug

" Settings for .py files
au BufNewFile,BufRead *.py
    \ set tabstop=4 |
    \ set softtabstop=4 |
    \ set shiftwidth=4 |
    \ set textwidth=79 |
    \ set expandtab |
    \ set fileformat=unix |
    \ set encoding=utf-8

" JS, HTML, CSS indentation
au BufNewFile,BufRead *.js, *.html, *.css
    \ set tabstop=2 |
    \ set softtabstop=2 |
    \ set shiftwidth=2

au BufNewFile,BufRead *.c
    \ set tabstop=4 |
    \ set softtabstop=4 |
    \ set shiftwidth=4 |
    \ set expandtab

" Define BadWhitespace before using in a match
highlight BadWhitespace ctermbg=red guibg=darkred

" Flagging Unnecessary Whitespace
au BufRead,BufNewFile *.py,*.pyw,*.c,*.h match BadWhitespace /\s\+$/

" YouCompleteMe settings
let g:ycm_autoclose_preview_window_after_completion=1
map <leader>g  :YcmCompleter GoToDefinitionElseDeclaration<CR>

" Nerdtree
let NERDTreeIgnore=['\.pyc$', '\~$'] "ignore files in NERDTree
nnoremap <leader>b :NERDTreeToggle<CR>

" Nerdcommenter
nnoremap <leader>/ <Plug>NERDCommenterToggle
vnoremap <leader>/ <Plug>NERDCommenterToggle
