# vim-tick-talk

English | [French](README.fr.md)

**A clock in the status line** that moves by itself, even when you do not touch
the keyboard. For every Vim from 8.0 on.

![the clock](assets/demo.gif)

- **On time**: it changes when the minute does, not some seconds later.
- **Light**: Vim wakes up once a minute, and not at all when the clock is not
  on the screen.
- **Out of the way**: it waits while you type a command or complete a word.
- **Your format**: 24 or 12 hours, seconds, date, day.
- **Works with [vim-status-quo](https://github.com/Alexiisgrd/vim-status-quo)**,
  with nothing to set, or in your own `'statusline'`.
- **Works with [vim-tuner](https://github.com/Alexiisgrd/vim-tuner)**: the
  format can be changed in `:Tuner`. Neither of them is needed.
- **Plain ASCII**, and no color of its own.
- Tested on Vim 8.0.0000 and on Vim 9.

## Screenshots

| With vim-status-quo | Vim 8.0.0000, alone, in `'statusline'` |
| --- | --- |
| ![status line](assets/statusline.png) | ![Vim 8.0](assets/vim80.png) |

The option in vim-tuner:

![tuner](assets/tuner.png)

## Installation

The repository follows the standard plugin layout, so any method works.

### [Pathogen](https://github.com/tpope/vim-pathogen)

```sh
cd ~/.vim/bundle
git clone https://github.com/Alexiisgrd/vim-tick-talk.git
```

Then run `:Helptags` once to build the help tags.

### Vim 8 native packages

No plugin manager needed (see `:help packages`):

```sh
mkdir -p ~/.vim/pack/plugins/start
cd ~/.vim/pack/plugins/start
git clone https://github.com/Alexiisgrd/vim-tick-talk.git
vim -u NONE -c 'helptags vim-tick-talk/doc' -c q
```

### [vim-plug](https://github.com/junegunn/vim-plug)

```vim
Plug 'Alexiisgrd/vim-tick-talk'
```

Then `:PlugInstall`.

### [Vundle](https://github.com/VundleVim/Vundle.vim)

```vim
Plugin 'Alexiisgrd/vim-tick-talk'
```

Then `:PluginInstall`.

### [minpac](https://github.com/k-takata/minpac)

```vim
call minpac#add('Alexiisgrd/vim-tick-talk')
```

Then `:call minpac#update()`.

### [dein.vim](https://github.com/Shougo/dein.vim)

```vim
call dein#add('Alexiisgrd/vim-tick-talk')
```

Then `:call dein#install()`.

### Manually

Copy `plugin/`, `autoload/` and `doc/` into `~/.vim/` (or `vimfiles\` on
Windows), then run `:helptags ~/.vim/doc`.

## Usage

With vim-status-quo, the clock is there at once. Without it, add it to your own
status line:

```vim
set laststatus=2
set statusline=%f\ %m%=%l:%c\ \ %{ticktalk#text()}
```

`:TickTalk` shows the date and the time, with the seconds.

## Configuration

One option, the format of `strftime()`:

```vim
let g:ticktalk_format = '%H:%M'          " 14:05, the default
let g:ticktalk_format = '%H:%M:%S'       " 14:05:09
let g:ticktalk_format = '%I:%M %p'       " 02:05 PM
let g:ticktalk_format = '%d/%m %H:%M'    " 26/12 14:05
```

Everything else is in `:help ticktalk`.

## Running the tests

```sh
test/run.sh                 # with the vim in your PATH
test/run.sh /path/to/vim    # with another Vim, e.g. a Vim 8.0.0000 build
```

The tests take about ten seconds: they watch the clock move.

## License

MIT, see [LICENSE](LICENSE).
