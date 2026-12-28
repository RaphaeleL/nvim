" Ardo indentation.
" Blocks are the indented lines below a header: a line after
" `if c`, `for x in xs`, `while c`, `match v`, `case P then`, `else`, a
" signature, `T :: struct`, `defer`, `#scope`, ... is indented one level
" deeper; a line after an open `(`, `[`, `{` or a trailing operator or `,`
" too; any other line keeps the indentation of the line before it.

if exists("b:did_indent")
  finish
endif

let b:did_indent = 1
let b:undo_indent = "setlocal indentexpr< indentkeys< autoindent< cindent<"

setlocal nocindent autoindent
setlocal indentexpr=ArdoIndent(v:lnum)
setlocal indentkeys=0),0],!^F,o,O

if exists("*ArdoIndent")
  finish
endif

" Whether `line` (without its comment) is a header whose block follows.
function! ArdoOpensBlock(line) abort
  let l = substitute(a:line, '\s*//.*$', '', '')
  let l = substitute(l, '\s\+$', '', '')
  if l =~# '\<then\s\+\S'
    return 0
  endif
  if l =~# '\<then$' || l =~# '\<else$' || l =~# '\<else\s*(\s*\w\+\s*)$' || l =~# '::$'
    return 1
  endif
  if l =~# '^\s*\%(\%x27\w\+\s\+\)\?\%(if\|else\|for\|while\|match\|defer\|try\|#if\|#scope\|#unsafe\|#run\|compile_time\)\>'
    return 1
  endif
  if l =~# '\<\%(struct\|enum\|union\)\%(<[^>]*>\)\?\%(:\s*\w\+\)\?$'
    return 1
  endif
  " `x := #code`, `x := #run`: the block that gives the value; a template's body
  if l =~# '#\%(code\|run\)$' || l =~# '::\s*#template\s*\%(<[^>]*>\s*\)\?(.*)$'
    return 1
  endif
  return l =~# '::.*\<fn\>' && l !~# '#extern'
endfunction

function! ArdoIndent(lnum) abort
  let prev = prevnonblank(a:lnum - 1)
  if prev == 0
    return 0
  endif
  let line = substitute(getline(prev), '\s*//.*$', '', '')
  let ind = indent(prev)
  if ArdoOpensBlock(line) || line =~# '[([{,]\s*$' || line =~# '\%([-+*/%=<>|&^]\|\<and\|\<or\)\s*$'
    return ind + shiftwidth()
  endif
  return ind
endfunction
