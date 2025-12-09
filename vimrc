"───────────────────────────────────────────────────────────────
"      VimRed by Alexsander/MX404error
"───────────────────────────────────────────────────────────────

syntax on

set nocompatible
set mouse=a
set clipboard=unnamedplus
set encoding=utf-8
set number
set relativenumber
set cursorline
set showmatch
set termguicolors
set splitbelow
set splitright
set wrap
set expandtab
set tabstop=4
set shiftwidth=4

"───────────────────────────────────────────────────────────────
" PLUGINS — usando vim-plug
"───────────────────────────────────────────────────────────────
call plug#begin('~/.vim/plugged')

" Tema futurista neon vermelho
Plug 'embark-theme/vim', { 'branch': 'main' }

" Statusline estilosa
Plug 'itchyny/lightline.vim'

" Syntax highlight avançado
Plug 'sheerun/vim-polyglot'

" File explorer (NERDTree)
Plug 'preservim/nerdtree'

" Autocomplete inteligente
Plug 'neoclide/coc.nvim', {'branch': 'release'}

" Ícones futuristas
Plug 'ryanoasis/vim-devicons'

" FZF — modo hacker de busca instantânea
Plug 'junegunn/fzf', { 'do': { -> fzf#install() } }
Plug 'junegunn/fzf.vim'

" Surround — manipulação ninja de parênteses/citações
Plug 'tpope/vim-surround'

" Comentários rápidos
Plug 'preservim/nerdcommenter'

" Barra de indentação estilo neon
Plug 'Yggdroot/indentLine'

" Git integrado (hacker real usa git no editor)
Plug 'airblade/vim-gitgutter'

" Syntax mais poderosa que polyglot
Plug 'nvim-treesitter/nvim-treesitter', {'do': ':TSUpdate'}

call plug#end()

"───────────────────────────────────────────────────────────────
" TEMA — Neon Vermelho
"───────────────────────────────────────────────────────────────

colorscheme embark

hi Normal guifg=#f93857 guibg=#000000
hi CursorLine guibg=#1a0007
hi LineNr guifg=#93212e
hi CursorLineNr guifg=#ff0037
hi Comment guifg=#8a2030
hi String guifg=#ff5577
hi Identifier guifg=#ff203f
hi Function guifg=#ff4d6e
hi Statement guifg=#ff0037
hi Type guifg=#ff334c

"───────────────────────────────────────────────────────────────
" STATUSLINE — Lightline (vermelho neon)
"───────────────────────────────────────────────────────────────
let g:lightline = {
    \ 'colorscheme': 'wombat',
    \ 'active': {
    \   'left': [ [ 'mode', 'paste' ],
    \             [ 'readonly', 'filename', 'modified' ] ]
    \ },
    \ }

hi StatusLine guibg=#0c0003 guifg=#ff1f3a
hi StatusLineNC guibg=#0c0003 guifg=#5f1a26

"───────────────────────────────────────────────────────────────
" NERDTree — Atalhos e estilo
"───────────────────────────────────────────────────────────────
map <C-n> :NERDTreeToggle<CR>
let g:NERDTreeDirArrowExpandable="▶"
let g:NERDTreeDirArrowCollapsible="▼"

hi NERDTreeDir guifg=#ff0037
hi NERDTreeFile guifg=#d0d0d0

"───────────────────────────────────────────────────────────────
" AUTOCOMPLETE — CoC
"───────────────────────────────────────────────────────────────
inoremap <silent><expr> <TAB>
      \ pumvisible() ? "\<C-n>" :
      \ CheckBackspace() ? "\<TAB>" :
      \ coc#refresh()

function! CheckBackspace() abort
  let col = col('.') - 1
  return !col || getline('.')[col] =~ '\s'
endfunction

inoremap <expr> <CR> pumvisible() ? "\<C-y>" : "\<CR>"

"───────────────────────────────────────────────────────────────
" DESEMPENHO
"───────────────────────────────────────────────────────────────
set lazyredraw
set ttyfast

"───────────────────────────────────────────────────────────────
" ATALHOS ÚTEIS
"───────────────────────────────────────────────────────────────
nnoremap <C-s> :w<CR>
nnoremap <C-q> :q<CR>
nnoremap <C-x> :wq<CR>
nnoremap <C-f> /
nnoremap <C-Right> :tabn<CR>
nnoremap <C-Left> :tabp<CR>

"───────────────────────────────────────────────────────────────
" MELHORIAS PARA C, PYTHON, BASH
"───────────────────────────────────────────────────────────────
filetype plugin indent on
autocmd FileType c setlocal tabstop=4 shiftwidth=4 expandtab
autocmd FileType python setlocal tabstop=4 shiftwidth=4 expandtab

