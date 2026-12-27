# vim-tick-talk

[English](README.md) | Français

**Une horloge dans la barre d'état**, qui avance toute seule, même quand vous
ne touchez pas au clavier. Pour tous les Vim depuis 8.0.

![l'horloge](assets/demo.gif)

- **À l'heure** : elle change en même temps que la minute, pas quelques
  secondes plus tard.
- **Légère** : Vim se réveille une fois par minute, et jamais quand l'horloge
  n'est pas à l'écran.
- **Discrète** : elle attend pendant que vous tapez une commande ou complétez
  un mot.
- **Votre format** : 24 ou 12 heures, secondes, date, jour.
- **Marche avec
  [vim-status-quo](https://github.com/Alexiisgrd/vim-status-quo)**, sans rien
  régler, ou dans votre propre `'statusline'`.
- **Marche avec [vim-tuner](https://github.com/Alexiisgrd/vim-tuner)** : le
  format se change dans `:Tuner`. Aucun des deux n'est nécessaire.
- **ASCII simple**, et aucune couleur à elle.
- Testée sur Vim 8.0.0000 et sur Vim 9.

## Captures d'écran

| Avec vim-status-quo | Vim 8.0.0000, seule, dans `'statusline'` |
| --- | --- |
| ![barre d'état](assets/statusline.png) | ![Vim 8.0](assets/vim80.png) |

L'option dans vim-tuner :

![tuner](assets/tuner.png)

## Installation

Le dépôt suit l'organisation habituelle des plugins : toutes les méthodes
conviennent.

### [Pathogen](https://github.com/tpope/vim-pathogen)

```sh
cd ~/.vim/bundle
git clone https://github.com/Alexiisgrd/vim-tick-talk.git
```

Lancez ensuite `:Helptags` une fois pour créer les index de l'aide.

### Paquets natifs de Vim 8

Aucun gestionnaire de plugins n'est nécessaire (voir `:help packages`) :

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

Puis `:PlugInstall`.

### [Vundle](https://github.com/VundleVim/Vundle.vim)

```vim
Plugin 'Alexiisgrd/vim-tick-talk'
```

Puis `:PluginInstall`.

### [minpac](https://github.com/k-takata/minpac)

```vim
call minpac#add('Alexiisgrd/vim-tick-talk')
```

Puis `:call minpac#update()`.

### [dein.vim](https://github.com/Shougo/dein.vim)

```vim
call dein#add('Alexiisgrd/vim-tick-talk')
```

Puis `:call dein#install()`.

### À la main

Copiez `plugin/`, `autoload/` et `doc/` dans `~/.vim/` (ou `vimfiles\` sous
Windows), puis lancez `:helptags ~/.vim/doc`.

## Utilisation

Avec vim-status-quo, l'horloge est là tout de suite. Sans lui, ajoutez-la à
votre propre barre d'état :

```vim
set laststatus=2
set statusline=%f\ %m%=%l:%c\ \ %{ticktalk#text()}
```

`:TickTalk` affiche la date et l'heure, avec les secondes.

## Configuration

Une seule option, le format de `strftime()` :

```vim
let g:ticktalk_format = '%H:%M'          " 14:05, par défaut
let g:ticktalk_format = '%H:%M:%S'       " 14:05:09
let g:ticktalk_format = '%I:%M %p'       " 02:05 PM
let g:ticktalk_format = '%d/%m %H:%M'    " 26/12 14:05
```

Tout le reste est dans `:help ticktalk@fr`.

## Lancer les tests

```sh
test/run.sh                 # avec le vim de votre PATH
test/run.sh /path/to/vim    # avec un autre Vim, par exemple un Vim 8.0.0000
```

Les tests durent une dizaine de secondes : ils regardent l'horloge avancer.

## Licence

MIT, voir [LICENSE](LICENSE).
