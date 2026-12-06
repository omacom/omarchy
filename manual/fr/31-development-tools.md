# Outils de développement

Omarchy est conçu pour la programmation. Ce chapitre couvre les éditeurs, les environnements de langage, Docker et les outils Git qui sont soit déjà installés, soit accessibles en un seul choix dans le menu Omarchy.

## Éditeurs alternatifs

Omarchy est livré avec [Plain](20-guis.md#plain) comme éditeur par défaut sur les nouvelles installations et avec [Neovim](30-neovim.md) préinstallé, mais si vous voulez quelque chose d'un peu plus grand public et familier, ouvrez le menu Omarchy (`Super + Space`) et regardez les options sous _Install > Editor_ : VSCode, Grok Build (anciennement Cursor), Zed, Sublime Text, Helix, Vim et Emacs.

Si vous ne trouvez pas ce que vous cherchez, regardez dans _Install > Package_ s'il existe un paquet Arch pour cela, et sinon, essayez _Install > AUR_ pour vérifier dans l'AUR, l'Arch User Repository des paquets créés par la communauté. Voir [autres paquets](17-other-packages.md).

L'éditeur `vi` d'origine est aussi disponible dès le départ. Lancez `vi filename` pour modifier un fichier dans le terminal.

L'adaptation au thème est proposée pour `VSCode`, `Grok Build`, `VSCodium` et `Helix`.

Vous pouvez définir l'éditeur par défaut pour tout le système sous _Setup > Defaults > Editor_.

## Environnement

Omarchy permet de configurer toute une série d'environnements de développement via la section _Install > Development_ du menu Omarchy (`Super + Space`). Vous y trouverez bien sûr _Ruby on Rails_, mais aussi les trois principaux runtimes pour JavaScript (Node.js, Bun, Deno), ainsi que des frameworks PHP populaires comme Laravel et Symfony. Oh, et il y a aussi Go, Rust, Python, Java, Elixir (avec Phoenix), .NET, OCaml, Zig, Clojure et Scala. C'est une sélection très large !

La majorité de ces environnements sont gérés par [Mise](https://mise.jdx.dev/). C'est un outil qui vous permet d'installer et d'exécuter plusieurs versions d'un langage de programmation sur la même machine. C'est comme rbenv ou rvm pour Ruby ou virtualenv pour Python, mais il fonctionne pour plein d'environnements différents.

Pour installer, disons, Ruby vous-même, vous lanceriez `mise use -g ruby`, ce qui installera Ruby et le définira comme valeur par défaut globale. Ou, si votre projet a un fichier `.ruby-version`, vous pouvez simplement lancer `mise i` à la racine de ce projet.

Mise ne gère que les runtimes que vous configurez depuis _Install > Development_ ou avec `mise use` vous-même ; Omarchy n'installe rien par son intermédiaire de lui-même. `omarchy update` les met à jour avec le reste d'Omarchy, et l'alias `mup` met à jour uniquement les outils gérés par Mise.

## Outils CLI préinstallés

`uv`, Node.js et `playwright-cli` (pour que les agents pilotent un navigateur, en utilisant le Chrome installé) sont installés sous forme de paquets, et `omarchy update` les maintient à jour avec le reste du système. [Hunk](https://github.com/modem-dev/hunk) et les CLI GitHub, Basecamp, Cloudflare et HEY sont accessibles en un seul choix sous _Install > CLI_, et les [agents de codage](32-ai.md) sous _Install > AI > CLI_.

## Docker

[Docker](https://www.docker.com/) n'a guère besoin d'être présenté. Il vous permet d'exécuter des conteneurs isolés, et Omarchy installe tout ce qu'il faut pour bien l'exécuter, y compris Docker lui-même et [Docker Compose](https://docs.docker.com/compose/).

En ligne de commande, vous exécutez Docker avec `sudo` : `sudo docker ps`, `sudo docker compose up`. Les outils graphiques qui communiquent avec Docker, comme la [VM Windows](24-windows-vm.md), demandent une autorisation quand ils en ont besoin.

C'est parce que, par défaut, votre utilisateur n'est *pas* dans le groupe `docker`. Ce groupe donne en pratique un accès root sans mot de passe : tout ce qui en fait partie peut lancer `docker run -v /:/host` et prendre le contrôle de la machine, si bien qu'un simple script ou une dépendance malveillante s'exécutant sous votre compte serait sinon à une commande de devenir root.

Si vous voulez le confort d'exécuter Docker sans `sudo` et que vous comprenez le compromis, activez-le depuis _Setup > Security > Sudoless Docker_ (ou lancez `omarchy setup security sudoless docker`), ce qui vous ajoute au groupe `docker` après un avertissement. Ensuite, `docker` tout court et l'alias `d` fonctionnent sans `sudo`.

Vous pouvez configurer les bases de données courantes pour le développement local dans Docker en utilisant _Install > Development > Docker DB_ dans le menu Omarchy.

## GitHub CLI

[GitHub CLI](https://cli.github.com/) est `gh`, pour travailler avec les dépôts, les issues et les pull requests depuis le terminal. _Setup > Git_ l'installe quand vous choisissez de vous connecter à GitHub à cet endroit : il ouvre la page de nouveau token de GitHub avec le nom de votre ordinateur et les bonnes portées déjà remplis, si bien que vous n'avez qu'à générer le token et à le coller en retour. Ou installez-le séparément depuis _Install > CLI > GitHub_. Ensuite, `gh repo clone org/repo` clone un dépôt ; lancez `gh --help` pour explorer ses commandes.

[Lazygit](29-tuis.md#lazygit) est préinstallé pour travailler avec Git lui-même.
