" Unwrap hard-wrapped Markdown prose.
" Maintainer: Matthew Brett <matthew.brett@gmail.com>
" License: BSD-2-clause

if exists('g:loaded_markdown_unwrap')
  finish
endif
let g:loaded_markdown_unwrap = 1

let s:save_cpo = &cpoptions
set cpoptions&vim

" Whole buffer by default. A range, including the one Visual mode inserts,
" unwraps just those lines.
command! -range=% -bar MarkdownUnwrap
      \ call markdown_unwrap#unwrap(<line1>, <line2>)

" :call MarkdownUnwrap() — parentheses are required. Always the whole buffer.
function! MarkdownUnwrap() abort
  call markdown_unwrap#unwrap(1, line('$'))
endfunction

" <Cmd> does not keep a visual range, so only normal mode uses it.
nnoremap <silent> <Plug>(markdown-unwrap) <Cmd>MarkdownUnwrap<CR>
xnoremap <silent> <Plug>(markdown-unwrap) :MarkdownUnwrap<CR>

let &cpoptions = s:save_cpo
unlet s:save_cpo
