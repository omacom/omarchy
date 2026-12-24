# Créer votre propre thème

Un thème est un dossier dans `~/.config/omarchy/themes`. Son cœur est un fichier de couleurs, `colors.toml`, qu'Omarchy transforme en configurations assorties pour chaque application qu'il habille. Tant que votre thème se trouve dans ce dossier, il apparaît dans le menu de sélection des thèmes.

Il y a trois façons d'en créer un :

- **Avec un agent.** Choisissez _Make something cool > Theme_ dans le panneau des agents, ouvrez Theme Studio depuis le lanceur d'applications, ou exécutez `omarchy studio theme`, et décrivez un style, une ambiance ou un lieu. Theme Studio dessine le thème sous forme de bureau pendant que votre agent travaille dessus. Cliquez sur le bureau pour voir le fond d'écran sans les fenêtres, modifiez vous-même n'importe quelle couleur ou n'importe quel fond d'écran, et appuyez sur _Apply theme_ quand le résultat vous plaît.
- **À la main.** Copiez l'un des thèmes existants comme base (regardez dans `/usr/share/omarchy/themes`), puis ajustez-le à votre guise.
- **Avec Aether.** L'application Aether incluse vous permet de créer un nouveau thème à l'aide d'une belle interface graphique pour jouer avec les couleurs et rechercher des arrière-plans. Lancez-la depuis la grille des applications avec `Super + Alt + Space`.

### Ce que colors.toml habille

Le principal fichier que vous avez à ajuster est `colors.toml`. Il définit le jeu de couleurs utilisé pour générer les configurations pour :

- L'ensemble de l'interface d'Omarchy (barre supérieure, menu, notifications, OSD et écran de verrouillage) et Hyprland
- Le terminal (Foot/Alacritty/Ghostty/Kitty) et btop
- Chrome et les autres navigateurs Chromium
- Neovim, Helix, VSCode et Obsidian
- Les applications Qt, les icônes des applications, la méthode de saisie et le sélecteur de partage d'écran
- Le rétroéclairage du clavier
- Plusieurs outils d'IA (Claude, Pi, Hermes, T3 Code, Herdr)

### Mode clair

Si vous créez un thème en mode clair, définissez `mode = "light"` en haut de votre `colors.toml`. Il sera alors automatiquement associé au mode clair pour toutes les applications. (Déposer un fichier vide nommé `light.mode` à la racine de votre thème fonctionne aussi.)

### Écrans de démarrage et de connexion

L'écran qui demande le mot de passe du disque au démarrage, et l'écran de connexion, dessinent le logo Omarchy dans la couleur `accent` de votre thème sur son `background`, avec le champ du mot de passe dans son `foreground` et `red` pour un mot de passe incorrect. Il n'y a rien de plus à fournir pour eux, et les fichiers `unlock.png` ou `preview-unlock.png` d'un thème ne sont pas utilisés. Sur les Mac Apple Silicon, l'écran du mot de passe du disque conserve l'aspect par défaut d'Omarchy, quel que soit le thème.

### Habiller les applications qu'Omarchy ne couvre pas

Si vous utilisez une application qui ne figure pas dans la liste ci-dessus, vous pouvez apprendre vous-même à Omarchy à l'habiller à l'aide d'un modèle. Déposez un fichier dans `~/.config/omarchy/themed/` nommé d'après la configuration qu'il génère, plus une extension `.tpl`, et écrivez la configuration avec `{{ background }}`, `{{ foreground }}`, `{{ accent }}`, `{{ red }}`, `{{ color0 }}` jusqu'à `{{ color15 }}`, et le reste de la palette comme espaces réservés. Chaque fois que vous changez de thème, le fichier est régénéré avec les couleurs de ce thème.

Il y a un fichier `alacritty.toml.tpl.sample` entièrement commenté dans ce dossier, à partir duquel vous pouvez partir. Il répertorie chaque variable que vous pouvez utiliser, ainsi que les modificateurs `_strip` et `_rgb` pour les applications qui veulent leurs couleurs sans le `#` ou en RGB décimal. Vos modèles ont priorité sur ceux d'Omarchy, donc vous pouvez aussi utiliser cela pour remplacer la façon dont une application intégrée est habillée.

### Distribuer votre thème

Pour partager votre thème, placez-le sur un serveur git public, comme GitHub. Les gens pourront ensuite l'installer à l'aide de _Install > Style > Theme_ dans le menu Omarchy (`Super + Space`) avec cette URL.

Nommez le dépôt `omarchy-[themename]-theme`, et le thème s'affichera correctement sous la forme `[themename]` dans le menu de sélection des thèmes après l'installation. Ce `[themename]` devient le nom du répertoire du thème, il y a donc des règles pour lui :

- Il doit commencer par une lettre, un chiffre ou un trait de soulignement.
- Le reste peut contenir des lettres, des chiffres, `.`, `_`, `+` et `-`.
- Les majuscules sont converties en minuscules pour vous.
- Tout le reste, comme un espace, un guillemet ou un caractère non anglais, est refusé au moment de l'installation.

Donc `omarchy-tokyo-night-theme`, `omarchy-flexoki_light-theme` et `omarchy-c++-theme` s'installent tous sans problème.

Vous pouvez faire ajouter votre thème à [la page des thèmes supplémentaires](https://omarchy.org/themes/) en envoyant une pull request au [dépôt omarchy-site](https://github.com/omacom-io/omarchy-site).

### Ce qu'un thème installé peut contenir

Installer le thème de quelqu'un devrait changer l'aspect de votre bureau, jamais ce qu'il exécute. Omarchy traite donc les deux types de thèmes différemment :

- **Un thème que vous écrivez vous-même** dans `~/.config/omarchy/themes` peut contenir tout ce que vous voulez. C'est votre machine et votre fichier, et Omarchy applique tout.
- **Un thème installé depuis le dépôt de quelqu'un d'autre** avec `omarchy theme install` conserve tout ce qui relève de la couleur, et perd la poignée de fichiers qui exécuteraient du code sur votre machine.

Ce qui est supprimé d'un thème installé, et pourquoi :

| Fichier | Pourquoi il est supprimé |
| --- | --- |
| N'importe quel fichier `.lua` | Le fichier `hyprland.lua` d'un thème est du Lua que votre compositeur exécute à la connexion |
| Les configurations du terminal (`alacritty.toml`, `foot.ini`, `ghostty.conf`, `kitty.conf`) | Une configuration de terminal nomme le programme que votre terminal lance |
| `vscode.json` | Il nomme une extension VSCode à installer |

Tout le reste fonctionne toujours exactement comme l'auteur du thème l'a écrit : `btop.theme`, `chromium.theme`, `helix.toml`, `shell.toml`, les arrière-plans et les aperçus sont tous conservés. Seul ce qui a été supprimé est régénéré à partir de `colors.toml` sur votre machine. Donc si vous distribuez un thème, ne le construisez pas autour de ces fichiers.

Omarchy distingue les deux types selon que le thème possède ou non son propre dépôt git en son sein, ce qui est ce que `omarchy theme install` laisse derrière lui lorsqu'il clone.
