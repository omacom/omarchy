# Créer votre propre thème

Vous pouvez ajouter vos propres thèmes dans `~/.config/omarchy/themes`. Copiez simplement l'un des thèmes existants pour vous en servir de base (regardez dans `/usr/share/omarchy/themes`), puis ajustez-le à votre guise. Tant que votre thème se trouve dans ce dossier, il apparaîtra dans le menu de sélection des thèmes.

Le fichier principal à ajuster est `colors.toml`. Il définit le jeu de couleurs qui sert ensuite à générer les configurations pour le terminal (Foot/Alacritty/Ghostty/Kitty), btop, Chrome et les autres navigateurs Chromium, Hyprland, Neovim, Helix, VSCode, Obsidian, les applications Qt, le rétroéclairage du clavier, la méthode de saisie, le sélecteur de partage d'écran, les icônes des applications, plusieurs outils d'IA (Claude, Pi, Hermes, T3 Code, Herdr), et l'ensemble du shell Omarchy (barre supérieure, menu, notifications, OSD et écran de verrouillage).

Vous pouvez aussi utiliser l'application Aether incluse pour créer un nouveau thème à l'aide d'une belle interface graphique qui vous permet de jouer avec les couleurs et de rechercher des arrière-plans. Lancez-la simplement depuis la grille d'applications avec `Super + Alt + Space`.

### Ce qu'un thème installé peut contenir

Un thème que vous écrivez vous-même dans `~/.config/omarchy/themes` peut contenir tout ce que vous voulez — c'est votre machine et votre fichier, et Omarchy applique l'ensemble.

Un thème que vous installez depuis le dépôt d'une autre personne avec `omarchy theme install` conserve tout ce qui relève de la couleur, et perd la poignée de fichiers qui exécuteraient du code sur votre machine : tout fichier `.lua`, les configurations de terminal (`alacritty.toml`, `foot.ini`, `ghostty.conf`, `kitty.conf`), et `vscode.json`. Le fichier `hyprland.lua` d'un thème est du Lua que votre compositeur exécute à la connexion, une configuration de terminal nomme le programme que votre terminal lance, et `vscode.json` nomme une extension VSCode à installer. Installer le thème de quelqu'un doit changer l'apparence de votre bureau, jamais ce qu'il exécute.

Tout le reste fonctionne toujours exactement comme l'auteur du thème l'a écrit — `btop.theme`, `chromium.theme`, `helix.toml`, `shell.toml`, les arrière-plans et les aperçus sont tous conservés. Seul ce qui a été retiré est régénéré à partir de `colors.toml` sur votre machine.

Omarchy distingue les deux selon que le thème contient ou non son propre dépôt git, ce que `omarchy theme install` laisse derrière lui lorsqu'il clone. Ainsi, un thème que vous avez écrit reste le vôtre, et un thème récupéré sur internet reste cantonné aux couleurs.

### Mode clair

Si vous créez un thème en mode clair, définissez `mode = "light"` en haut de votre `colors.toml`. Il sera alors automatiquement associé au mode clair pour toutes les applications. (L'ancienne méthode consistant à déposer un fichier vide nommé `light.mode` à la racine de votre thème fonctionne toujours aussi.)

### Écrans de démarrage et de connexion

L'écran qui demande le mot de passe du disque au démarrage, et l'écran de connexion, affichent le logo Omarchy dans la couleur `accent` de votre thème sur son `background`, avec le champ de mot de passe dans son `foreground` et `red` pour un mot de passe incorrect. Il n'y a rien de supplémentaire à fournir pour eux : Omarchy n'utilise plus les fichiers `unlock.png` ou `preview-unlock.png` d'un thème. Sur les Mac Apple Silicon, l'écran de mot de passe du disque conserve l'apparence par défaut d'Omarchy, quel que soit le thème.

### Appliquer un thème aux applications non prises en charge par Omarchy

Si vous utilisez une application qui ne figure pas dans cette liste, vous pouvez apprendre à Omarchy à lui appliquer un thème vous-même à l'aide d'un modèle. Déposez un fichier dans `~/.config/omarchy/themed/` nommé d'après la configuration qu'il génère, plus une extension `.tpl`, et écrivez la configuration avec `{{ background }}`, `{{ foreground }}`, `{{ accent }}`, `{{ red }}`, `{{ color0 }}` jusqu'à `{{ color15 }}`, et le reste de la palette sous forme de placeholders. À chaque changement de thème, le fichier est régénéré avec les couleurs de ce thème.

Un fichier `alacritty.toml.tpl.sample` entièrement commenté se trouve dans ce dossier pour vous servir d'exemple — il énumère toutes les variables que vous pouvez utiliser, ainsi que les modificateurs `_strip` et `_rgb` pour les applications qui veulent leurs couleurs sans le `#` ou en RGB décimal. Vos modèles ont la priorité sur ceux d'Omarchy, vous pouvez donc aussi les utiliser pour remplacer la façon dont un thème est appliqué à une application intégrée.

### Distribuer votre thème

Si vous voulez distribuer votre thème pour que d'autres puissent l'utiliser, vous devez le placer sur un serveur git public, comme GitHub. Les utilisateurs pourront ensuite l'installer via _Install > Style > Theme_ dans le menu Omarchy à l'aide de cette URL. Il est recommandé de suivre la convention de nommage `omarchy-[themename]-theme`, car le thème s'affichera correctement simplement comme `[themename]` dans le menu de sélection des thèmes après l'installation.

Ce `[themename]` restant devient le nom du répertoire du thème, il doit donc être un nom qu'Omarchy peut manipuler en toute sécurité : il doit commencer par une lettre, un chiffre ou un underscore, et le reste peut contenir des lettres, des chiffres, `.`, `_`, `+` et `-`. Les majuscules sont converties en minuscules pour vous, mais tout le reste — un espace, un guillemet, un caractère non anglais — est refusé lors de l'installation plutôt que transformé en nom de répertoire. Ainsi, `omarchy-tokyo-night-theme`, `omarchy-flexoki_light-theme` et `omarchy-c++-theme` s'installent tous sans problème.

N'oubliez pas qu'une fois installé depuis un dépôt, tout fichier `.lua`, toute configuration de terminal ou tout `vscode.json` qu'il contient est retiré, alors ne construisez pas le thème autour de ces éléments.

Vous pouvez faire ajouter votre thème à [la page des thèmes supplémentaires](https://omarchy.org/themes/) en envoyant une pull request au [dépôt omarchy-site](https://github.com/omacom-io/omarchy-site).
