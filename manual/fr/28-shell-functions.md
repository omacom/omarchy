# Fonctions shell

Omarchy est fourni avec un ensemble de fonctions shell : de courtes commandes que vous tapez dans le terminal, qui simplifient les tâches courantes et encapsulent des appels aux paramètres alambiqués.

## Compression

- `compress [file/dir]` : Créer une archive tar.gz à partir du fichier/répertoire.
- `decompress [file.tar.gz]` : Décompresser un fichier tar.gz.

## Disques

- `iso2sd [image.iso]` : Créer un disque amorçable sur une carte SD à l’aide du fichier iso référencé et en choisissant le disque de manière interactive.
- `format-drive [device] [name]` : Formater un disque entier avec une seule partition exFAT (qui fonctionne aussi sur Windows et macOS). Lancez-la sans arguments pour voir les disques disponibles. Attention !

## Dispositions de développement

Des dispositions de développement multipanneaux instantanées pour Tmux. Consultez [Fonctions de disposition Tmux](25-terminal.md#tmux-layout-functions) pour voir à quoi chacune ressemble.

- `tdl [ai]` : Créer une Tmux Dev Layout avec votre éditeur, un agent IA et un terminal. Utilisez les alias d’agents, comme `tdl c` pour opencode ou `tdl cx` pour Claude Code, ou passez un second agent pour exécuter les deux, comme `tdl c cx`. Définissez un éditeur de terminal comme Neovim sous _Setup > Defaults > Editor_ pour l’obtenir dans le panneau de gauche ; Plain s’ouvre dans sa propre fenêtre.
- `tds` : Créer un Tmux Dev Square avec Neovim, la surveillance des diffs (via `hunk diff --watch`), un terminal et opencode. Installez d’abord Hunk depuis _Install > CLI_ et OpenCode depuis _Install > AI > CLI_.
- `tdlm [ai]` : Créer une fenêtre `tdl` pour chaque sous-répertoire du répertoire courant.
- `tsl [count] [command]` : Créer un essaim de panneaux disposés en grille, exécutant tous la même commande (idéal pour les agents IA).

Les mêmes dispositions sont disponibles pour [Herdr](29-tuis.md#herdr) sous les noms `hdl`, `hds`, `hdlm` et `hsl`.

## Worktrees Git

Un worktree est une seconde copie du même dépôt dans son propre répertoire, ce qui vous permet de travailler sur deux branches à la fois.

- `ga [branch]` : Créer un nouveau worktree et une nouvelle branche à côté du dépôt courant, puis y accéder directement.
- `gd` : Supprimer le worktree courant et sa branche (demande d’abord confirmation).

## Surveillance Rsync

- `rsw [source] [destination]` : Démarrer un watcher en arrière-plan qui synchronise avec rsync la source vers la destination dès que quelque chose change. La destination peut être un hôte distant, comme `rsw ~/Work/app nyc-dev:Work/app`.
- `lsw` : Lister tous les watchers actifs.
- `dsw` : Arrêter tous les watchers actifs.

## Redirection de ports SSH

Idéal pour faire du développement web avec les privilèges de contexte sécurisé de localhost sur une machine distante.

- `fip` : Rediriger un ou plusieurs ports d’un hôte distant vers localhost via SSH.
- `dip` : Déconnecter un ou plusieurs ports redirigés.
- `lip` : Lister toutes les redirections de ports SSH actives.

Supposons que vous démarriez un serveur de développement sur le port `3000` sur une machine accessible sous le nom `nyc-dev` : vous pouvez alors exécuter `fip nyc-dev 3000` pour rediriger ce port, de sorte que `localhost:3000` atteigne réellement `nyc-dev:3000`, mais sans avoir besoin de certificats SSL pour établir le contexte sécurisé nécessaire pour tester les web sockets ou ce genre de choses.

## Reconnexion SSH

`ssh` lui-même est encapsulé dans une fonction qui nettoie le terminal si une connexion meurt alors qu’un Tmux, Herdr ou éditeur distant s’en est emparé, puis se reconnecte automatiquement lorsqu’une session interactive tombe (`Ctrl + C` arrête la boucle de nouvelles tentatives).
