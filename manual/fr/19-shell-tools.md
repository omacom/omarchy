# Outils shell

En plus des outils Linux standard, Omarchy est également livré avec un tas d'outils shell améliorés. Voici les principaux.

## fzf

[fzf](https://junegunn.github.io/fzf/) vous offre la recherche floue de fichiers via l'alias `ff`. Allez dans n'importe quel répertoire, tapez `ff`, et vous pourrez trouver en recherche floue n'importe quel fichier de cette arborescence, tout en voyant un aperçu des fichiers que vous affinez sur le côté droit.

Vous pouvez utiliser `Ctrl + R` pour utiliser fzf afin de parcourir votre historique de commandes en recherche floue.

Neovim dispose du même type de recherche floue de fichiers intégrée sur `Space Space`.

Vous trouverez le manuel complet via `man fzf`.

## Zoxide

[Zoxide](https://github.com/ajeetdsouza/zoxide) remplace cd. Il mémorise les répertoires dans lesquels vous êtes allé, pour que vous puissiez y retourner plus facilement la prochaine fois. Disons que vous faites `cd ~/.config/omarchy` une fois. La prochaine fois, vous pouvez simplement faire `cd omarchy` (ou même juste `cd oma`), et Zoxide vous y emmènera directement.

Vous trouverez le manuel complet via `man zoxide`.

## ripgrep

[ripgrep](https://github.com/BurntSushi/ripgrep) recherche dans le contenu des fichiers en utilisant `rg <pattern> <path>`, comme `rg Controller app/` pour trouver toutes les mentions de `Controller` dans le répertoire app.

Cet outil est également utilisé par Neovim lorsque vous tapez `Space S G`.

Vous trouverez le manuel complet via `man rg`.

## eza

[eza](https://eza.rocks/) remplace ls. Il vous donne des listes de répertoires avec plus d'informations, de la couleur et des icônes. Par défaut, eza a été aliasé en ls. Vous pouvez également utiliser `lt` pour obtenir une liste sur deux niveaux d'imbrication. `lsa` vous donne une liste incluant les fichiers cachés. Et `lta` une liste imbriquée avec les fichiers cachés.

Vous trouverez le manuel complet via `man eza`.

## fd

[fd](https://github.com/sharkdp/fd) remplace `find` avec une utilisation plus simple. Utilisez `fd person.rb` pour trouver un fichier appelé `person.rb` dans l'arborescence actuelle. `fd person.rb /` recherchera dans l'ensemble du système de fichiers. `fd person.rb / -H` recherche dans l'ensemble du système de fichiers, y compris les répertoires cachés.

Vous trouverez le manuel complet via `man fd`.

## bat

[bat](https://github.com/sharkdp/bat) est `cat` avec coloration syntaxique, numéros de ligne et pagination. Exécutez `bat somefile.rb` et vous verrez pourquoi il est difficile de revenir en arrière. Il travaille aussi discrètement pour vous ailleurs : c'est lui qui colore vos pages man, et qui affiche les aperçus dans `ff`.

Vous trouverez le manuel complet via `man bat`.

## tldr

[tldr](https://tldr.sh/) est l'antidote aux pages man qui s'ouvrent avec trois écrans d'historique avant de vous montrer un seul exemple. `tldr tar` vous donne la poignée d'invocations que vous vouliez vraiment.

## yt-dlp

[yt-dlp](https://github.com/yt-dlp/yt-dlp) télécharge des vidéos depuis YouTube et des centaines d'autres sites. `yt-dlp <url>` récupère la meilleure qualité disponible dans le répertoire actuel.

Vous trouverez le manuel complet via `man yt-dlp`.

## try

[try](https://github.com/tobi/try) facilite la gestion d'expérimentations de programmation avec des répertoires datés. Toutes les expérimentations vivent dans `~/Work/tries` et vous pouvez y accéder via `try`.

Omarchy n'ajoute pas automatiquement le répertoire `bin/` d'un projet à `PATH`. Exécutez les outils locaux de confiance d'un projet avec un chemin relatif explicite, comme `bin/rails` ou `./bin/dev`.
