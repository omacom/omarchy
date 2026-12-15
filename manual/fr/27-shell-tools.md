# Outils du shell

En plus des outils Linux standard, Omarchy est également livré avec un tas d'outils améliorés pour le shell, la ligne de commande dans laquelle vous tapez dans le terminal. Voici les principaux.

| Outil | Ce qu'il fait |
| --- | --- |
| `ff` (fzf) | Recherche floue de fichiers |
| `cd` (Zoxide) | Aller directement aux répertoires déjà visités |
| `rg` (ripgrep) | Rechercher dans le contenu des fichiers |
| `ls` (eza) | Lister les répertoires |
| `fd` | Trouver des fichiers par leur nom |
| `bat` | Afficher un fichier avec coloration syntaxique |
| `tldr` | Exemples courts pour n'importe quelle commande |
| `yt-dlp` | Télécharger des vidéos |
| `try` | Garder vos expériences de programmation bien rangées |

## fzf

[fzf](https://junegunn.github.io/fzf/) vous offre la recherche floue de fichiers via l'alias `ff`. Allez dans n'importe quel répertoire, tapez `ff`, et vous pourrez retrouver n'importe quel fichier de cette arborescence grâce à la recherche floue, tout en voyant à droite un aperçu des fichiers à mesure que votre recherche se resserre.

Vous pouvez utiliser `Ctrl + R` pour utiliser fzf afin de faire une recherche floue dans l'historique de vos commandes.

Neovim intègre le même type de recherche floue de fichiers avec `Space Space`.

Le manuel complet est accessible via `man fzf`.

## Zoxide

[Zoxide](https://github.com/ajeetdsouza/zoxide) remplace cd. Il retient les répertoires dans lesquels vous êtes déjà allé, pour que vous puissiez y retourner plus facilement la fois suivante. Disons que vous faites `cd ~/.config/omarchy` une fois. La fois suivante, vous pouvez simplement faire `cd omarchy` (ou même juste `cd oma`), et Zoxide vous y emmènera directement.

Le manuel complet est accessible via `man zoxide`.

## ripgrep

[ripgrep](https://github.com/BurntSushi/ripgrep) recherche dans le contenu des fichiers à l'aide de `rg <pattern> <path>`, comme `rg Controller app/` pour trouver toutes les mentions de `Controller` dans le répertoire app.

Cet outil est aussi utilisé par Neovim lorsque vous tapez `Space S G`.

Le manuel complet est accessible via `man rg`.

## eza

[eza](https://eza.rocks/) remplace ls. Il vous donne des listes de répertoires avec plus d'informations, de la couleur et des icônes. Par défaut, eza possède un alias ls. Vous pouvez aussi utiliser `lt` pour obtenir une liste sur deux niveaux d'imbrication. `lsa` vous donne une liste incluant les fichiers cachés. Et `lta` une liste imbriquée avec les fichiers cachés.

Le manuel complet est accessible via `man eza`.

## fd

[fd](https://github.com/sharkdp/fd) est un remplaçant de `find` plus facile à utiliser. Utilisez `fd person.rb` pour trouver un fichier nommé `person.rb` dans l'arborescence actuelle. `fd person.rb /` recherchera dans l'ensemble du système de fichiers. `fd person.rb / -H` recherche dans l'ensemble du système de fichiers, y compris les répertoires cachés.

Le manuel complet est accessible via `man fd`.

## bat

[bat](https://github.com/sharkdp/bat) c'est `cat` avec coloration syntaxique, numéros de ligne et pagination. Lancez `bat somefile.rb` et vous verrez pourquoi il est difficile de revenir en arrière. Il travaille aussi discrètement pour vous ailleurs : c'est lui qui met en couleur vos pages man (les manuels que vous ouvrez avec `man`), et qui affiche les aperçus dans `ff`.

Le manuel complet est accessible via `man bat`.

## tldr

[tldr](https://tldr.sh/) est l'antidote aux pages man qui s'ouvrent sur trois écrans d'historique avant de vous montrer un seul exemple. `tldr tar` vous donne la poignée d'invocations que vous vouliez vraiment.

## yt-dlp

[yt-dlp](https://github.com/yt-dlp/yt-dlp) télécharge des vidéos depuis YouTube et des centaines d'autres sites. `yt-dlp <url>` récupère la meilleure qualité disponible dans le répertoire actuel.

Le manuel complet est accessible via `man yt-dlp`.

## try

[try](https://github.com/tobi/try) facilite la gestion de vos expériences de programmation grâce à des répertoires horodatés. Toutes les expériences vivent dans `~/Work/tries` et vous pouvez y accéder via `try`.

## Répertoires bin des projets

Omarchy n'ajoute pas automatiquement le répertoire `bin/` d'un projet à `PATH`. Exécutez les outils locaux de confiance d'un projet avec un chemin relatif explicite, comme `bin/rails` ou `./bin/dev`.
