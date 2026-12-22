# Outils de développement

Omarchy est conçu pour la programmation. Ce chapitre couvre les éditeurs, les environnements de langage, Docker et les outils Git déjà installés ou accessibles en un seul choix dans le menu Omarchy.

## Éditeurs alternatifs

Omarchy est livré avec [Plain](20-guis.md#plain) comme éditeur par défaut sur les nouvelles installations et avec [Neovim](30-neovim.md) préinstallé, mais si vous voulez quelque chose d'un peu plus grand public et de plus familier, ouvrez le menu Omarchy (`Super + Space`) et regardez les options sous _Install > Editor_ : VSCode, Grok Build (anciennement Cursor), Zed, Sublime Text, Helix, Vim et Emacs.

Si vous ne trouvez pas ce que vous cherchez, vérifiez sous _Install > Package_ s'il existe un paquet Arch pour cela, et sinon, essayez _Install > AUR_ pour consulter l'AUR, le Arch User Repository de paquets créés par la communauté. Voir [autres paquets](17-other-packages.md).

L'éditeur `vi` original est aussi disponible dès l'installation. Exécutez `vi filename` pour modifier un fichier dans le terminal.

L'harmonisation du thème est proposée pour `VSCode`, `Grok Build`, `VSCodium` et `Helix`.

Vous pouvez définir l'éditeur par défaut pour tout le système sous _Setup > Defaults > Editor_.

## Environnement

Omarchy permet de configurer toute une série d'environnements de développement via la section _Install > Development_ du menu Omarchy (`Super + Space`). Vous y trouverez bien sûr _Ruby on Rails_, mais aussi les trois principaux environnements d'exécution pour JavaScript (Node.js, Bun, Deno), ainsi que des frameworks PHP populaires comme Laravel et Symfony. Oh, et il y a aussi Go, Rust, Python, Java, Elixir (avec Phoenix), .NET, OCaml, Zig, Clojure et Scala. C'est une sélection très large !

La majorité de ces environnements sont gérés par [Mise](https://mise.jdx.dev/). C'est un outil qui vous permet d'installer et d'exécuter plusieurs versions d'un langage de programmation sur la même machine. C'est comme rbenv ou rvm pour Ruby ou virtualenv pour Python, mais il fonctionne pour plein d'environnements différents.

Pour installer, disons, Ruby vous-même, vous exécuteriez `mise use -g ruby`, ce qui installera Ruby et le définira aussi comme valeur globale par défaut. Ou, si votre projet contient un fichier `.ruby-version`, vous pouvez simplement exécuter `mise i` à la racine de ce projet.

Mise ne gère que les environnements d'exécution que vous configurez depuis _Install > Development_ ou avec `mise use` vous-même ; Omarchy n'installe rien par son intermédiaire de son propre chef. `omarchy update` les met à jour avec le reste d'Omarchy, et l'alias `mup` ne met à jour que les outils gérés par Mise.

## Outils CLI préinstallés

`uv`, Node.js et `playwright-cli` (pour que les agents pilotent un navigateur, à l'aide du Chrome installé) sont installés sous forme de paquets, et `omarchy update` les maintient à jour avec le reste du système. [Hunk](https://github.com/modem-dev/hunk) et les CLI de GitHub, Basecamp, Cloudflare et HEY sont à un choix sous _Install > CLI_, et les [agents de codage](32-ai.md) sous _Install > AI > CLI_.

## Docker

[Docker](https://www.docker.com/) n'a guère besoin d'être présenté. Il vous permet d'exécuter des conteneurs isolés, et Omarchy installe tout le nécessaire pour bien le faire fonctionner, y compris Docker lui-même et [Docker Compose](https://docs.docker.com/compose/).

En ligne de commande, vous exécutez Docker avec `sudo` : `sudo docker ps`, `sudo docker compose up`. Les outils graphiques qui communiquent avec Docker, comme la [VM Windows](24-windows-vm.md), demandent une autorisation quand ils en ont besoin.

C'est parce que par défaut, votre utilisateur ne fait *pas* partie du groupe `docker`. Ce groupe donne en pratique un accès root sans mot de passe : tout ce qui en fait partie peut exécuter `docker run -v /:/host` et prendre le contrôle de la machine, donc un simple script ou une dépendance vérolée s'exécutant sous votre compte ne serait sinon qu'à une commande de root.

Si vous voulez la commodité d'exécuter Docker sans `sudo` et que vous comprenez le compromis, activez-la depuis _Setup > Security > Sudoless Docker_ (ou exécutez `omarchy security sudoless docker`), ce qui vous ajoute au groupe `docker` après un avertissement. Ensuite, `docker` tout court et l'alias `d` fonctionnent sans `sudo`.

Vous pouvez configurer les bases de données courantes pour le développement local dans Docker à l'aide de _Install > Development > Docker DB_ dans le menu Omarchy.

## GitHub CLI

[GitHub CLI](https://cli.github.com/) est `gh`, pour travailler avec les dépôts, les issues et les pull requests depuis le terminal. _Setup > Git_ l'installe lorsque vous choisissez de vous connecter à GitHub à cet endroit : il ouvre la page de création d'un nouveau token de GitHub avec le nom de votre ordinateur et les bons scopes déjà remplis, donc vous n'avez qu'à générer le token et à le coller en retour. Ou installez-le séparément depuis _Install > CLI > GitHub_. Ensuite, `gh repo clone org/repo` clone un dépôt ; exécutez `gh --help` pour explorer ses commandes.

[Lazygit](29-tuis.md#lazygit) est préinstallé pour travailler avec Git lui-même.
