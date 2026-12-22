# Applications terminales

Une TUI (terminal user interface) est une application plein écran qui s’exécute à l’intérieur du terminal et se pilote au clavier. Omarchy s’appuie largement sur elles parce qu’elles sont rapides, qu’elles suivent votre thème et qu’elles fonctionnent de la même manière via SSH. Voici celles qui sont installées par défaut.

## Lazygit

[Lazygit](https://github.com/jesseduffield/lazygit) est une alternative délicieuse à une application comme GitHub Desktop, et elle s’exécute à l’intérieur du terminal.

Vous pouvez l’exécuter directement, en vous rendant dans n’importe quel répertoire géré par Git et en lançant `lazygit`. Ou vous pouvez l’exécuter à l’intérieur de [Neovim](30-neovim.md), où elle peut être lancée avec `Space G G`.

Vous passez d’un panneau à l’autre avec `Tab`. Dans le panneau Files, vous sélectionnez les fichiers à préparer avec `Space`, puis vous pouvez créer un nouveau commit avec `c`. Vous pouvez voir toutes les commandes disponibles avec `?`.

## Btop

[Btop](https://github.com/aristocratos/btop) est un magnifique gestionnaire de ressources qui affiche l’utilisation de la mémoire, du CPU, du disque et du réseau. Il répertorie aussi tous les processus actifs, et vous permet de les gérer.

Omarchy l’appelle Activity Monitor (le Gestionnaire des tâches, si vous venez de Windows), et vous le lancez depuis le lanceur d’applications ou en appuyant sur `Super + Shift + T`. Il s’ouvre sous forme de fenêtre flottante, que vous pouvez intégrer à la mosaïque avec `Super + T`.

## Herdr

[Herdr](https://herdr.dev) est un gestionnaire d’espaces de travail en terminal conçu pour exécuter des [agents](32-ai.md) de programmation. Il vous offre des espaces de travail, des onglets et des panneaux, et les maintient tous en cours d’exécution dans une session persistante dont vous pouvez vous détacher et à laquelle vous pouvez revenir plus tard, un peu comme [Tmux](25-terminal.md#tmux).

Vous le lancez (ou vous vous rattachez à votre session existante) depuis le lanceur d’applications ou avec `Super + Ctrl + Return`. Omarchy fournit une configuration Herdr qui reflète sa configuration Tmux, donc la touche de préfixe est ici aussi `Ctrl + Space`. Vous pouvez parcourir tous les raccourcis clavier avec `Super + Ctrl + K`.

## Fastfetch

[Fastfetch](https://github.com/fastfetch-cli/fastfetch) affiche des informations système, comme la version du noyau, le temps de fonctionnement, le thème, le CPU, la mémoire, et bien plus encore. C’est le successeur du populaire outil neofetch.

Omarchy l’a intégré sous _System > About_ dans le menu Omarchy (`Super + Space`).

## Cliamp

[Cliamp](https://www.cliamp.stream/) est un lecteur de musique rétro pour terminal inspiré de Winamp 2.x, livré avec des stations de radio intégrées pour des sons lo-fi. Lancez-le avec `Super + Shift + Alt + M`, ou depuis le menu Omarchy sous _Apps_. Appuyez sur `?` pour la liste complète des touches.

## Et pour le Wi-Fi et le Bluetooth ?

Vous ne trouverez pas de TUI pour le Wi-Fi et le Bluetooth. Ces tâches reviennent aux panneaux de [la barre supérieure](09-the-top-bar.md#the-panels). Cliquez sur l’icône Wi-Fi dans la barre supérieure (ou appuyez sur `Super + Ctrl + N`) pour voir les réseaux et vous connecter, et cliquez sur l’icône Bluetooth (ou appuyez sur `Super + Ctrl + B`) pour coupler et connecter des appareils. Voir [réseau](36-networking.md) pour en savoir plus.

## Ajouter les vôtres

N’importe quel programme pour terminal peut bénéficier du même traitement qu’une application complète. Allez dans _Install > TUI_ dans le menu Omarchy (`Super + Space`), donnez-lui un nom, une commande de lancement, un style de fenêtre et une icône, et il apparaîtra dans le lanceur d’applications comme n’importe quelle autre application. Vous pouvez le supprimer à nouveau sous _Remove > TUI_.
