# Outils de développement

## Éditeurs alternatifs

Omarchy est livré avec Plain comme éditeur par défaut sur les nouvelles installations et [Neovim](https://neovim.io/) préinstallé, mais si vous voulez quelque chose d'un peu plus grand public et familier, vous pouvez lancer le menu Omarchy (`Super + Space`) et voir les options sous _Installer > Éditeur_. Nous y proposons VSCode, Grok Build (anciennement Cursor), Zed, Sublime Text, Helix, Vim et Emacs. Si vous ne trouvez pas ce que vous cherchez, jetez un œil à _Installer > Paquet_, et voyez si ce n'est pas dans un paquet Arch (et sinon, essayez _Installer > AUR_ pour vérifier dans l'AUR).

L'éditeur `vi` d'origine est également disponible dès l'installation. Lancez `vi filename` pour modifier un fichier dans le terminal.

L'adaptation au thème est proposée pour `VSCode`, `Grok Build`, `VSCodium` et `Helix`.

Vous pouvez définir l'éditeur par défaut pour tout le système sous `Configuration > Valeurs par défaut > Éditeur`.

## Environnement

Omarchy prend en charge la mise en place de toute une série d'environnements de développement via la section _Installer > Développement_ du menu Omarchy (`Super + Space`). Vous y trouverez bien sûr _Ruby on Rails_, mais aussi les trois principaux environnements d'exécution pour JavaScript (Node.js, Bun, Deno), ainsi que des frameworks PHP populaires comme Laravel et Symfony. Oh, et il y a aussi Go, Rust, Python, Java, Elixir (avec Phoenix), .NET, OCaml, Zig, Clojure et Scala. C'est une sélection très large !

La majorité de ces environnements sont gérés par [Mise](https://mise.jdx.dev/). C'est un outil qui vous permet d'installer et d'exécuter plusieurs versions d'un langage de programmation sur la même machine. C'est comme rbenv ou rvm pour Ruby ou virtualenv pour Python, mais il fonctionne pour tout un tas d'environnements différents.

Pour installer, disons, Ruby, vous lanceriez `mise use -g ruby`, ce qui installera Ruby et le définira comme valeur par défaut globale. Ou, si votre projet contient un fichier .ruby-version, vous pouvez simplement lancer `mise i` à la racine de ce projet.

## Outils CLI préinstallés

`uv`, Node.js et `playwright-cli` (pour que les agents pilotent un navigateur, en utilisant le Chrome installé) sont installés sous forme de paquets, et `omarchy update` les maintient à jour avec le reste du système. [Hunk](https://github.com/modem-dev/hunk) et les CLI de GitHub, Basecamp, Cloudflare et HEY sont à un choix sous _Installer > CLI_, et les [agents de codage](17-ai.md) sous _Installer > AI > CLI_.

mise ne gère que les environnements d'exécution que vous configurez depuis _Installer > Développement_ ; Omarchy n'installe rien par son intermédiaire de lui-même. Lancez `omarchy update` pour les mettre à jour avec le reste d'Omarchy ; l'alias `mup` met à jour uniquement les outils gérés par mise. Pour ajouter un autre outil à votre propre configuration, utilisez `mise use -g <tool>`.

## Docker

[Docker](https://www.docker.com/) n'a guère besoin d'être présenté. Il vous permet d'exécuter des conteneurs isolés, et Omarchy installe tout ce qu'il faut pour le faire fonctionner correctement, y compris Docker lui-même et [Docker Compose](https://docs.docker.com/compose/).

Par défaut, votre utilisateur ne fait *pas* partie du groupe `docker`. Ce groupe équivaut en pratique à un accès root sans mot de passe — tout ce qui en fait partie peut lancer `docker run -v /:/host` et prendre le contrôle de la machine — donc un seul script ou une seule dépendance malveillante s'exécutant sous votre compte serait sinon à une commande de l'accès root. Sur la ligne de commande, vous lancez donc Docker avec `sudo` (`sudo docker ps`, `sudo docker compose up`), et les outils graphiques qui communiquent avec le démon — la VM Windows — demandent une autorisation quand ils en ont besoin. Si vous voulez retrouver la commodité d'une configuration sans groupe et que vous comprenez le compromis, activez-la depuis **Configuration > Sécurité > Docker sans sudo** (ou lancez `omarchy-setup-security-sudoless-docker`), ce qui vous ajoute au groupe `docker` après un avertissement ; ensuite, `docker` en clair et l'alias `d` fonctionnent à nouveau sans `sudo`.

Vous pouvez configurer les bases de données courantes pour le développement local dans Docker à l'aide de _Installer > Développement > Docker DB_ dans le menu Omarchy.

## GitHub CLI

[GitHub CLI](https://cli.github.com/) est `gh`, pour travailler avec les dépôts, les tickets et les pull requests depuis le terminal. _Configuration > Git_ l'installe lorsque vous choisissez de vous connecter à GitHub à cet endroit : il ouvre la nouvelle page de jeton de GitHub avec le nom de votre ordinateur et les bons scopes déjà remplis, donc vous n'avez qu'à générer le jeton et le coller en retour. Ou installez-le séparément depuis _Installer > CLI > GitHub_. Ensuite, `gh repo clone org/repo` clone un dépôt ; lancez `gh --help` pour explorer ses commandes.

[Lazygit](https://github.com/jesseduffield/lazygit) est préinstallé pour travailler avec Git lui-même.
