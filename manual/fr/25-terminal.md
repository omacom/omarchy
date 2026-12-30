# Terminal

Le terminal est l'endroit où vous tapez des commandes, et dans Omarchy, vous l'utiliserez beaucoup. Vous en ouvrez un nouveau avec `Super + Return`.

[Foot](https://codeberg.org/dnkl/foot) est le terminal par défaut d'Omarchy. Il est rapide, léger et compatible même avec de vieux ordinateurs. Il ne prend toutefois pas en charge nativement les onglets ni les divisions.

Si vous utilisez [Tmux](#tmux), cela ne vous dérangera peut-être pas, mais sinon, Omarchy prend aussi entièrement en charge _Alacritty_, _Ghostty_ et _Kitty_ comme options. Choisissez votre préférence sous _Install > Terminal_ dans le menu Omarchy. `Super + Return` pointera automatiquement vers le terminal que vous aurez installé de cette façon, et vous pouvez basculer entre les terminaux installés sous _Setup > Defaults > Terminal_.

## Tmux

Tmux divise un terminal en panneaux et fenêtres (autrement dit des onglets), et les maintient en fonctionnement dans une session après la fermeture du terminal. Il fonctionne de la même manière quel que soit votre terminal, et même sur des hôtes distants, donc lorsque vous vous connectez en SSH à un serveur, vous pouvez utiliser la même approche.

`Super + Alt + Return` ouvre Tmux dans un terminal tout neuf. La première fois, il démarre une session appelée Work. Fermer ce terminal ne met pas fin à la session, et le même raccourci clavier vous y ramène directement.

La plupart des raccourcis clavier Tmux commencent par la touche préfixe : appuyez sur `Ctrl + Space`, relâchez, puis appuyez sur la touche suivante. Ainsi, `Ctrl + Space` puis `s` affiche toutes vos sessions actives.

Omarchy est livré avec une configuration Tmux optimisée pour l'ergonomie, qui comporte de nombreux raccourcis clavier à apprendre, alors gardez [l'aide-mémoire à portée de main](10-hotkeys.md#tmux) (`Super + Alt + K` l'affiche à l'écran).

## Fonctions de disposition Tmux

Comme Tmux est programmable, une seule commande peut construire toute une disposition. Omarchy est livré avec quatre fonctions pour les dispositions courantes de développement. Exécutez-les à l'intérieur d'une session Tmux. La liste courte se trouve dans [fonctions shell](28-shell-functions.md#dev-layouts).

`tdl [agent]` démarre une interface de type IDE divisée en trois, avec votre éditeur à gauche, votre [agent IA](32-ai.md) choisi à droite (comme `c` pour opencode ou `cx` pour Claude ou `codex` pour OpenAI), puis un terminal en bas.

L'éditeur est celui vers lequel pointe `$EDITOR`, alors choisissez d'abord Neovim (ou un autre éditeur de terminal) sous _Setup > Defaults > Editor_. Plain, le choix par défaut sur les nouvelles installations, s'ouvre dans sa propre fenêtre au lieu du panneau.

Donc `tdl c` démarrerait ceci (ou simplement `ic`) :

![La disposition tdl : éditeur à gauche, un agent à droite et un terminal en bas](images/tmux-tdl.webp)

Vous pouvez aussi démarrer un second agent avec `tdl c cx` (opencode + claude) (ou simplement `icx`) :

![La disposition tdl avec deux agents empilés à droite](images/tmux-tdl2.webp)

Il y a aussi `tds`, qui démarre un carré en quatre parties avec Neovim en haut à gauche, un observateur de diff en direct en haut à droite, un terminal en bas à gauche et opencode en bas à droite. Il nécessite Hunk depuis _Install > CLI_ et OpenCode depuis _Install > AI > CLI_.

Vous pouvez aussi démarrer cette configuration de disposition pour chaque sous-répertoire du répertoire courant avec `tdlm [agent]`, puis naviguer avec `Alt + 1/2/3/4/5/...` :

![La disposition tdlm avec une fenêtre tmux par dossier de projet](images/tmux-tdlm.webp)

Enfin, vous pouvez démarrer un essaim d'agents avec `tsl [panes] [command]`. Ainsi, `tsl 4 c` vous donnera une grille en quatre parties d'agents opencode :

![La disposition tsl avec quatre agents en grille](images/tmux-tsl.webp)
