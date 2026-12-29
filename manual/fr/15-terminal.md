# Terminal

[Foot](https://codeberg.org/dnkl/foot) est le terminal par défaut d'Omarchy. Il est rapide, léger, et compatible même avec les ordinateurs anciens. Il ne prend cependant pas en charge nativement les onglets ni les divisions.

Si vous utilisez Tmux, cela ne vous dérangera peut-être pas, mais si ce n'est pas le cas, nous prenons également entièrement en charge _Alacritty_, _Ghostty_ et _Kitty_ comme options. Choisissez votre préférence sous _Install > Terminal_ dans le menu Omarchy.

Vous ouvrez un nouveau terminal avec `Super + Return`. (Ce raccourci pointera automatiquement vers le Terminal que vous avez installé via _Install > Terminal_, et vous pouvez basculer entre les terminaux installés sous _Setup > Defaults > Terminal_.)

## Tmux

Tmux fournit une interface cohérente et programmable pour les panneaux, les fenêtres (alias les onglets) et les sessions pouvant être reprises, quel que soit votre terminal. Il fonctionne même sur les hôtes distants, donc lorsque vous vous connectez en SSH à un serveur, vous pouvez utiliser la même approche.

`Super + Alt + Return` ouvre Tmux dans un nouveau terminal. La première fois, il démarre une session appelée Work ; comme Tmux est un processus persistant, fermer ce terminal n'y met pas fin, et le même raccourci clavier vous y ramène directement. Appuyez sur `Ctrl + Space` (appelée la touche préfixe) puis sur `s` pour voir toutes vos sessions actives.

Omarchy est livré avec une configuration Tmux optimisée pour l'ergonomie, qui comporte de nombreux raccourcis clavier à apprendre, alors gardez [l'aide-mémoire à portée de main](07-hotkeys.md#tmux).

## Fonctions de disposition Tmux

Comme Tmux est programmable, nous pouvons utiliser des fonctions pour créer des dispositions. Omarchy est livré avec quatre fonctions différentes pour les dispositions courantes de développement.

`tdl [agent]` démarre une interface de type IDE divisée en trois parties, avec votre éditeur à gauche, l'agent IA de votre choix à droite (comme `c` pour opencode ou `cx` pour Claude ou `codex` pour OpenAI), puis un terminal en bas. L'éditeur est celui vers lequel pointe `$EDITOR`, alors choisissez d'abord Neovim (ou un autre éditeur en terminal) sous _Setup > Defaults > Editor_ ; Plain, le choix par défaut sur les nouvelles installations, s'ouvre dans sa propre fenêtre au lieu du panneau.

Ainsi, `tdl c` démarrerait ceci (ou simplement `ic`) :

 ![tmux-tdl](images/tmux-tdl.webp)

Vous pouvez aussi démarrer un second agent avec `tdl c cx` (opencode + claude) (ou simplement `icx`) :

 ![tmux-tdl2](images/tmux-tdl2.webp)

Il y a aussi `tds`, qui démarre un carré divisé en quatre parties avec Neovim en haut à gauche, un observateur de diff en direct en haut à droite, un terminal en bas à gauche et opencode en bas à droite. Il nécessite Hunk depuis _Install > CLI_ et OpenCode depuis _Install > AI > CLI_.

Vous pouvez aussi démarrer cette configuration de disposition pour chaque sous-répertoire du répertoire actuel avec `tdlm [agent]`, puis naviguer avec `alt + 1/2/3/4/5/...` :

 ![tmux-tdlm](images/tmux-tdlm.webp)

Enfin, vous pouvez démarrer un essaim d'agents avec `tsl [panes] [command]`. Ainsi, `tsl 4 c` vous donnera une grille divisée en quatre parties d'agents opencode :

 ![tmux-tsl](images/tmux-tsl.webp)
