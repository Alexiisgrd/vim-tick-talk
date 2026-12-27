" Run the tests from the root of the repository:
"
"   test/run.sh [path/to/vim]
"
" The exit code is 0 when every test passes.

set nocompatible encoding=utf-8 hidden noswapfile
let s:root = expand('<sfile>:p:h:h')
execute 'set runtimepath^=' . fnameescape(s:root)
set columns=80 lines=24
runtime plugin/ticktalk.vim

let s:results = []

" The status line on the screen, without drawing it again.
function! s:screen() abort
  let row = &lines - &cmdheight
  return substitute(join(map(range(1, &columns), 'nr2char(screenchar(row, v:val))'), ''), '\s\+$', '', '')
endfunction

function! s:show(on) abort
  set laststatus=2
  let &statusline = a:on ? '[%{ticktalk#text()}]' : 'nothing'
  redraw!
endfunction

function! Test_text() abort
  let before = strftime('%H:%M')
  let text = ticktalk#text()
  call assert_true(index([before, strftime('%H:%M')], text) >= 0)
  let g:ticktalk_format = 'at %Y'
  call assert_equal('at ' . strftime('%Y'), ticktalk#text())
  let g:ticktalk_format = 12
  call assert_match('^\d\d:\d\d$', ticktalk#text())
  let g:ticktalk_format = ''
  call assert_equal('', ticktalk#text())
  unlet g:ticktalk_format
endfunction

function! Test_delay() abort
  call assert_equal(60000, ticktalk#delay('%H:%M', 120))
  call assert_equal(1000, ticktalk#delay('%H:%M', 179))
  call assert_equal(35000, ticktalk#delay('%d/%m %H:%M', 145))
  for format in ['%H:%M:%S', '%T', '%c', '%s']
    call assert_equal(1000, ticktalk#delay(format, 145), format)
  endfor
  " A literal %%S is not the seconds.
  call assert_equal(35000, ticktalk#delay('%H %%S', 145))
endfunction

function! Test_ticks() abort
  let g:ticktalk_format = '%H:%M:%S'
  call s:show(1)
  let first = s:screen()
  call assert_match('^\[\d\d:\d\d:\d\d\]$', first)
  sleep 1500m
  let second = s:screen()
  call assert_notequal(first, second)
  sleep 1500m
  call assert_notequal(second, s:screen())
  call assert_equal(1, ticktalk#running())
  " Not shown any more: the timer stops. Shown again: it starts again.
  call s:show(0)
  sleep 2500m
  call assert_equal(0, ticktalk#running())
  call s:show(1)
  call assert_equal(1, ticktalk#running())
  call s:show(0)
  unlet g:ticktalk_format
endfunction

function! Test_refresh() abort
  let g:ticktalk_format = '%H:%M'
  call s:show(1)
  let g:ticktalk_format = 'year %Y'
  call ticktalk#refresh('g:ticktalk_format', 'year %Y')
  redraw
  call assert_equal('[year ' . strftime('%Y') . ']', s:screen())
  call assert_equal(1, ticktalk#running())
  unlet g:ticktalk_format
  call s:show(0)
endfunction

function! Test_integration() abort
  call assert_equal('ticktalk#text', g:statusquo_parts.clock.text)
  let options = g:tuner_registry['vim-tick-talk'].options
  call assert_equal(['ticktalk_format', '%H:%M', 'ticktalk#refresh'],
        \ [options[0].name, options[0].default, options[0].on_change])
  call assert_match('\d\{4}-\d\d-\d\d \d\d:\d\d:\d\d', execute('TickTalk'))
endfunction

" The French texts: README.fr.md, the help (same tags as in English), and the
" descriptions of the options shown by vim-tuner.
function! Test_french() abort
  let tags = {}
  for ext in ['txt', 'frx']
    let tags[ext] = []
    let file = glob(s:root . '/doc/*.' . ext)
    for line in readfile(file)
      call assert_true(strdisplaywidth(line) <= 80, file . ': ' . line)
      call assert_notmatch('[^\x01-\x7e]', line, file)
      call substitute(line, '\%(^\|\s\)\*\zs[^* \t|]\+\ze\*\%(\s\|$\)', '\=add(tags[ext], submatch(0))', 'g')
    endfor
  endfor
  call assert_equal(uniq(sort(tags.txt)), uniq(sort(tags.frx)))
  call assert_true(filereadable(s:root . '/README.fr.md'))
  for spec in values(get(g:, 'tuner_registry', {}))
    for item in [spec] + get(spec, 'options', [])
      call assert_true(get(item, 'description_fr', '') !=# '', string(item))
      call assert_notmatch('[^\x01-\x7e]', get(item, 'description_fr', ''))
    endfor
  endfor
endfunction

function! Test_ascii() abort
  for file in split(glob(s:root . '/{plugin,autoload,doc,test}/*.{vim,txt,sh}'), "\n")
        \ + [s:root . '/README.md']
    call assert_equal([], filter(readfile(file), 'v:val =~# "[^\\x01-\\x7e]"'), file)
  endfor
endfunction

let s:failed = 0
for s:name in ['Test_text', 'Test_delay', 'Test_ticks', 'Test_refresh', 'Test_integration', 'Test_french', 'Test_ascii']
  let v:errors = []
  try
    call call(s:name, [])
  catch
    call add(v:errors, v:exception . ' @ ' . v:throwpoint)
  endtry
  if empty(v:errors)
    call add(s:results, 'ok   ' . s:name)
  else
    let s:failed += 1
    call add(s:results, 'FAIL ' . s:name)
    call extend(s:results, map(copy(v:errors), '"     " . v:val'))
  endif
endfor
call add(s:results, printf('%s -- Vim %d.%d', s:failed ? 'FAILED' : 'PASSED',
      \ v:version / 100, v:version % 100))
if $TICKTALK_TEST_OUT !=# ''
  call writefile(s:results, $TICKTALK_TEST_OUT)
endif
if s:failed
  cquit!
endif
qall!
