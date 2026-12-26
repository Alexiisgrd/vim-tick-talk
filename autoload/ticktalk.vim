" autoload/ticktalk.vim - the text of the clock, and the timer that moves it
"
" The timer starts when a status line asks for the time, and stops when no one
" does any more: a clock that is not shown costs nothing. It wakes up when the
" minute changes, or each second if the format shows the seconds.

let s:save_cpo = &cpo
set cpo&vim

let s:timer = -1
let s:shown = ''
" The format the timer was started for.
let s:planned = ''
" Whether the text was asked for since the last tick.
let s:asked = 0

function! s:format() abort
  let format = get(g:, 'ticktalk_format', '%H:%M')
  return type(format) == type('') ? format : '%H:%M'
endfunction

" Two seconds of the same minute that give two texts: the seconds are shown.
function! s:has_seconds(format) abort
  return strftime(a:format, 1) !=# strftime(a:format, 2)
endfunction

" Milliseconds until the text changes. {now} is in seconds. Vim 8.0 does not
" know the fraction of the second: the minute may be up to a second late.
function! ticktalk#delay(format, now) abort
  return s:has_seconds(a:format) ? 1000 : (60 - a:now % 60) * 1000
endfunction

function! s:start(delay) abort
  if s:timer != -1
    call timer_stop(s:timer)
  endif
  let s:planned = s:format()
  let s:timer = timer_start(a:delay, function('s:tick'))
endfunction

function! s:tick(timer) abort
  let s:timer = -1
  if !s:asked
    " Not shown any more. ticktalk#text() starts again when it is.
    return
  endif
  " Not while a command is typed, a question is asked or a completion menu is
  " open: they would lose what they show.
  if mode() =~# '^[cr!]' || pumvisible() || getcmdwintype() !=# ''
    return s:start(1000)
  endif
  if strftime(s:format()) !=# s:shown
    let s:asked = 0
    redrawstatus!
  endif
  if s:timer == -1
    call s:start(ticktalk#delay(s:format(), localtime()))
  endif
endfunction

" The time, for 'statusline'.
function! ticktalk#text() abort
  let s:shown = strftime(s:format())
  let s:asked = 1
  if (s:timer == -1 || s:planned !=# s:format()) && has('timers') && s:shown !=# ''
    call s:start(ticktalk#delay(s:format(), localtime()))
  endif
  return s:shown
endfunction

" Whether the timer runs.
function! ticktalk#running() abort
  return s:timer != -1
endfunction

" Take a change of the format into account.
function! ticktalk#refresh(...) abort
  if s:timer != -1
    call timer_stop(s:timer)
    let s:timer = -1
  endif
  redrawstatus!
endfunction

" :TickTalk
function! ticktalk#show() abort
  echo strftime('%Y-%m-%d %H:%M:%S')
endfunction

let &cpo = s:save_cpo
unlet s:save_cpo
