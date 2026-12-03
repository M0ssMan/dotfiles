" Claude told me to add this to get same behavior as not having a .vimrc
source $VIMRUNTIME/defaults.vim
" Adds syntax highlighting for all .zprofile_ files
autocmd BufNewFile,BufRead .zprofile_* set filetype=zsh
