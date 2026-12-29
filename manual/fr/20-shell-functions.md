# Fonctions shell

Omarchy est livré avec un ensemble de fonctions shell pour simplifier les tâches courantes et encapsuler des appels de paramètres alambiqués.

## Compression

- `compress [file/dir]` : Créer une archive tar.gz à partir du fichier/répertoire.
- `decompress [file.tar.gz]` : Extraire un fichier tar.gz.

## Disques

- `iso2sd [image.iso]` : Créer un disque démarrable sur une carte SD à l'aide du fichier iso référencé et en choisissant le disque de manière interactive.
- `format-drive [device] [name]` : Formater un disque entier avec une seule partition exFAT (qui fonctionne aussi sur Windows et macOS). Exécutez-la sans arguments pour voir les disques disponibles. Attention !

## Dispositions de développement

Des dispositions de développement multi-panneaux instantanées pour tmux :

- `tdl [ai]` : Créer une Tmux Dev Layout avec votre éditeur, un agent IA et un terminal. Utilisez les alias d'agents, comme `tdl c` pour opencode ou `tdl cx` pour Claude Code, ou passez un second agent pour exécuter les deux, comme `tdl c cx`. Définissez un éditeur de terminal comme Neovim sous _Setup > Defaults > Editor_ pour l'obtenir dans le panneau de gauche ; Plain s'ouvre dans sa propre fenêtre.
- `tds` : Créer un Tmux Dev Square avec Neovim, la surveillance des diffs (via `hunk diff --watch`), un terminal et opencode. Installez d'abord Hunk depuis _Install > CLI_ et OpenCode depuis _Install > AI > CLI_.
- `tdlm [ai]` : Créer une fenêtre `tdl` pour chaque sous-répertoire du répertoire courant.
- `tsl [count] [command]` : Créer un essaim de panneaux disposés en grille, exécutant tous la même commande (parfait pour les agents IA).

Les mêmes dispositions sont disponibles pour Herdr sous les noms `hdl`, `hds`, `hdlm` et `hsl`.

## Worktrees Git

- `ga [branch]` : Créer un nouveau worktree et une nouvelle branche à côté du dépôt actuel et y accéder directement.
- `gd` : Supprimer le worktree actuel et sa branche (demande d'abord une confirmation).

## Surveillance Rsync

- `rsw [source] [destination]` : Démarrer un watcher en arrière-plan qui synchronise avec rsync la source vers la destination dès que quelque chose change. La destination peut être un hôte distant, comme `rsw ~/Work/app nyc-dev:Work/app`.
- `lsw` : Lister tous les watchers actifs.
- `dsw` : Arrêter tous les watchers actifs.

## Redirection de ports SSH

Idéal pour faire du développement web avec les privilèges de contexte sécurisé de localhost contre une machine distante.

- `fip` : Rediriger un ou plusieurs ports d'un hôte distant vers localhost via SSH.
- `dip` : Déconnecter un ou plusieurs ports redirigés.
- `lip` : Lister toutes les redirections de ports SSH actives.

Disons que vous démarrez un serveur de développement sur le port `3000` sur une machine accessible sous le nom `nyc-dev`, vous pouvez alors exécuter `fip nyc-dev 3000` pour rediriger ce port, de sorte que `localhost:3000` atteigne réellement `nyc-dev:3000`, mais sans avoir besoin de certificats SSL pour établir le contexte sécurisé nécessaire pour tester les web sockets ou ce genre de choses.

## Reconnexion SSH

`ssh` lui-même est enveloppé dans une fonction qui nettoie le terminal si une connexion meurt alors qu'un tmux, Herdr ou éditeur distant s'en est emparé, puis se reconnecte automatiquement lorsqu'une session interactive tombe (Ctrl-C arrête la boucle de nouvelle tentative).
