" Hotkeys to convert to PDF
" ~/.config/pandoc/markdown.yml should contain the following lines, in case I
" forget to move it when migrating computers
" from: gfm+tex_math_dollars+pipe_tables
" variables:
"  colorlinks: true
"  linkcolor: blue
func Compile()
    :!pandoc --defaults ~/.config/pandoc/markdown.yml -o /tmp/vim-markdown.pdf %
endfunc
nmap <buffer> <leader>n :silent call Compile()<CR>
nmap <buffer> <leader>v :silent !zathura /tmp/vim-markdown.pdf&<CR>

setlocal spell spelllang=en_gb
