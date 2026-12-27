" ticktalk.vim - a clock in the status line
" It shows in the status line of vim-status-quo, or in yours.
" Requires: Vim 8.0 or later.
" License:  MIT (see LICENSE)

if exists('g:loaded_ticktalk') || &compatible || v:version < 800 || !exists('*strftime')
  finish
endif
let g:loaded_ticktalk = 1

let s:save_cpo = &cpo
set cpo&vim

command! -bar TickTalk call ticktalk#show()
nnoremap <silent> <Plug>(ticktalk) :<C-u>call ticktalk#show()<CR>

" The part "clock" of vim-status-quo. vim-status-quo is not needed: this only
" fills a dictionary.
if !exists('g:statusquo_parts')
  let g:statusquo_parts = {}
endif
let g:statusquo_parts['clock'] = {'text': 'ticktalk#text', 'side': 'right', 'priority': 45}

" Options shown in vim-tuner (:Tuner). vim-tuner is not needed either.
if !exists('g:tuner_registry')
  let g:tuner_registry = {}
endif
let g:tuner_registry['vim-tick-talk'] = {
      \ 'description': 'A clock in the status line, always on time (:TickTalk).',
      \ 'description_fr': 'Une horloge dans la barre d''etat, toujours a l''heure (:TickTalk).',
      \ 'options': [
      \   {'name': 'ticktalk_format', 'type': 'string', 'default': '%H:%M',
      \    'on_change': 'ticktalk#refresh',
      \    'description': 'What to show: %H:%M, %H:%M:%S, %I:%M %p, %d/%m %H:%M... (:help strftime())',
      \    'description_fr': 'Ce qu''il faut afficher : %H:%M, %H:%M:%S, %I:%M %p, %d/%m %H:%M... (:help strftime())'},
      \ ]}

let &cpo = s:save_cpo
unlet s:save_cpo
