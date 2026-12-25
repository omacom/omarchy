# Neovim

[Neovim](https://neovim.io/) est un éditeur de texte piloté au clavier qui s'exécute dans le terminal. Ce n'est pas l'éditeur par défaut sur les nouvelles installations (c'est [Plain](20-guis.md#plain)), mais il est installé avec une configuration complète, le package `omarchy-nvim`, qui a été amoureusement peaufiné pour mettre en valeur le meilleur de ce qui est possible dès l'installation. Sans que vous ayez à écrire une seule ligne de configuration ! Il est basé sur [LazyVim](https://www.lazyvim.org/), une distribution de plugins et de configurations Neovim. C'est génial.

Neovim est une implémentation moderne de [l'éditeur vi](<https://en.wikipedia.org/wiki/Vi_(text_editor)>) créé par Bill Joy dès 1976. C'est un éditeur modal où le mode insertion et le mode commande sont séparés, et c'est un peu un super-pouvoir une fois que vous apprenez ne serait-ce qu'un sous-ensemble de l'ensemble incroyablement profond de commandes clavier. Mais la courbe d'apprentissage est aussi sacrément raide !

## Démarrer Neovim

Il est généralement plus simple de piloter Neovim depuis le terminal en naviguant jusqu'au répertoire dans lequel vous souhaitez travailler et en tapant `n`. Le `n` est l'alias de `nvim`, qui ouvrira le répertoire actuel par défaut. Vous pouvez ouvrir un seul fichier avec `n myfile.txt`.

`Super + Shift + N` lance votre éditeur par défaut, qui est Plain sur les nouvelles installations. Choisissez Neovim sous _Setup > Defaults > Editor_ pour qu'il lance Neovim à la place.

## Apprendre vim

Si vous êtes totalement novice en édition de style vim, je vous recommande de regarder [la série Vim As Your Editor de ThePrimeagen](https://www.youtube.com/watch?v=X6AR2RMB5tE&list=PLm323Lc7iSW_wuxqmKx_xxNtJC_hJbQ7R) sur YouTube. Elle vous apprendra les bases. Sachez simplement que, contrairement aux éditeurs grand public plus familiers, il vous faudra plus de temps pour acquérir une maîtrise de base avec vim. Mais une fois que vous y parviendrez, la récompense est aussi plus grande.

Si vous voulez apprendre le langage vim de base, j'ai écrit sur [la syntaxe en trois parties](https://world.hey.com/dhh/wonderful-vi-a1d034d3) et sur la façon d'exécuter ces combos de folie !

Neovim est pratiquement configurable à l'infini. Si vous voulez vraiment vous lâcher, vous pouvez créer votre propre configuration Neovim de zéro. Il y a un excellent cours de [Typecraft sur la configuration de Neovim de zéro](https://www.youtube.com/watch?v=zHTeCSVAFNY). Et [ThePrimeagen en a un aussi](https://www.youtube.com/watch?v=w7i4amO_zaE).

## Les bases de LazyVim

Je ne vais pas vous apprendre vim dans cette courte introduction, mais je peux vous montrer quelques bases de LazyVim, et comment vous y retrouver.

D'abord, Neovim a la notion de touche leader. C'est essentiellement la porte d'entrée vers toutes les commandes. LazyVim l'a définie sur `Space`. Alors appuyez simplement dessus, attendez une seconde, et vous verrez un tas d'options expliquées en ligne.

Voici quelques commandes de base que j'utilise tout le temps :

- `Space Space` - Rechercher n'importe quel fichier dans le répertoire actuel par recherche floue.
- `Space S G` - Rechercher dans tous les fichiers à l'aide de grep avec un aperçu.
- `Space E` - Afficher/masquer l'arborescence de fichiers.
- `Ctrl + W W` - Passer de l'arborescence de fichiers à l'éditeur et inversement.
- `Shift + H` - Aller à gauche parmi les onglets ouverts (vim les appelle des buffers).
- `Shift + L` - Aller à droite parmi les onglets ouverts.
- `Space B D` - Fermer un onglet.
- `Space B O` - Fermer tous les autres onglets sauf l'actuel.
- `Space G G` - Lancer LazyGit dans un panneau flottant depuis le répertoire actuel.
- `Space U W` - Activer/désactiver le retour à la ligne souple.

Pendant que vous êtes dans l'arborescence de fichiers (`Space E` pour l'afficher, `Ctrl + W W` pour y aller), vous pouvez ajouter un nouveau fichier avec `a` ou un nouveau répertoire avec `A`. Appuyez sur `?` pendant que vous êtes dans l'arborescence pour voir toutes les commandes.

Vous pouvez voir toutes les commandes possibles sur [la page Keymaps de LazyVim](https://www.lazyvim.org/keymaps), et celles ci-dessus figurent aussi dans la référence [des raccourcis clavier](10-hotkeys.md#neovim-w-lazyvim).

## Utiliser Neovim pour les modifications sudo

Si vous devez modifier des fichiers que vous ne pouvez changer qu'en tant qu'administrateur (root), exécutez `sudoedit /etc/sudoers.d/00-sudo-only-file`. Cela ouvre votre éditeur par défaut, alors définissez Neovim sous _Setup > Defaults > Editor_ si vous voulez l'y avoir avec tous vos plugins.
