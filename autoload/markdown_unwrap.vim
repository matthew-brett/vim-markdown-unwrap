" Filter a range through unwrap-markdown-prose-rs.
" Maintainer: Matthew Brett <matthew.brett@gmail.com>

" On success the tool report its writes to stderr. It must not enter the
" buffer.
let s:noise = '^-: removed \d\+ manual line break(s)$'

" Unwrap buffer lines [line1, line2] inclusive.
function! markdown_unwrap#unwrap(line1, line2) abort
  let l:exe = get(g:, 'markdown_unwrap_executable', 'unwrap-markdown-prose-rs')
  if !executable(l:exe)
    call s:show([l:exe . ' is not executable (cargo install markdown-prose-hooks)'], 1)
    return
  endif

  let l:saved = getline(a:line1, a:line2)
  let l:tick = b:changedtick
  let l:errfile = tempname()
  " Run the unwrap command.
  let l:ran = s:filter(a:line1, a:line2, l:exe, l:errfile)
  let l:stderr = filereadable(l:errfile) ? readfile(l:errfile) : []
  call delete(l:errfile)

  if l:ran.error !=# ''
    call s:show([l:ran.error], 1)
    return
  endif

  if l:ran.code != 0
    if !s:restored(a:line1, a:line2, l:saved, l:tick)
      call add(l:stderr, 'Buffer was not restored; press u to recover the previous text')
    endif
    if empty(l:stderr)
      call add(l:stderr, l:exe . ' exited with status ' . l:ran.code)
    endif
    call s:show(l:stderr, 1)
    return
  endif

  " Exit 0. Drop the success report; show anything else (a warning).
  call s:show(filter(l:stderr, 'v:val !~# s:noise'), 0)
endfunction

" Run the filter. stdout replaces the range. stderr goes to errfile.
" 'shellredir' defaults to ">%s 2>&1", which would append stderr to the buffer.
function! s:filter(line1, line2, exe, errfile) abort
  let l:save_srr = &shellredir
  let &shellredir = '>%s'
  try
    execute 'silent' a:line1 . ',' . a:line2 . '!'
          \ . shellescape(a:exe) . ' - 2>' . shellescape(a:errfile)
    return {'code': v:shell_error, 'error': ''}
  catch
    return {'code': -1, 'error': v:exception}
  finally
    let &shellredir = l:save_srr
  endtry
endfunction

" A failed filter replaces the range with stdout, often empty. Undo that.
function! s:restored(line1, line2, saved, tick) abort
  if b:changedtick != a:tick
    silent! undo
  endif
  return getline(a:line1, a:line2) ==# a:saved
endfunction

function! s:show(lines, is_error) abort
  if empty(a:lines)
    return
  endif
  redraw
  execute 'echohl' (a:is_error ? 'ErrorMsg' : 'WarningMsg')
  for l:line in a:lines
    unsilent echom l:line
  endfor
  echohl None
endfunction
