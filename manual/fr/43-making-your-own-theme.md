# Créer votre propre thème

Un thème est un dossier dans `~/.config/omarchy/themes`. Son cœur est un fichier de couleurs, `colors.toml`, qu'Omarchy transforme en configurations assorties pour chaque application qu'il met en thème. Tant que votre thème se trouve dans ce dossier, il est inclus dans le menu de sélection des thèmes.

Il existe trois façons d'en créer un :

- **Avec un agent.** Choisissez _Vibe Studios > Theme_ dans le panneau des agents, ouvrez Theme Studio depuis le lanceur d'applications, ou exécutez `omarchy studio theme`, et décrivez un style, une ambiance ou un lieu. Theme Studio dessine le thème sous forme de bureau pendant que votre agent travaille dessus. Cliquez sur le bureau pour voir le menu et les panneaux, et cliquez à nouveau pour ne voir que le fond d'écran, modifiez vous-même n'importe quelle couleur ou n'importe quel fond d'écran, et appuyez sur _Apply theme_ quand il vous plaît. Cochez _A full theme_ pour obtenir un thème avec tout ce qu'un thème peut contenir : clair et sombre, coins des fenêtres, espacements et bordures, animations, terminaux transparents, menus, curseurs et logos. _In this theme_ montre ce qu'un thème possède et ajoute ce qui lui manque, donc un thème simple peut grandir plus tard.
- **À la main.** Copiez l'un des thèmes existants comme base (regardez dans `/usr/share/omarchy/themes`), puis ajustez-le selon vos envies.
- **Avec Aether.** L'application Aether incluse vous permet de créer un nouveau thème à l'aide d'une belle GUI pour jouer avec les couleurs et chercher des arrière-plans. Lancez-la depuis la grille des applications avec `Super + Alt + Space`.

### Ce que colors.toml met en thème

Le fichier principal que vous devez modifier est `colors.toml`. Il définit le jeu de couleurs utilisé pour générer les configurations pour :

- L'ensemble du shell Omarchy (barre supérieure, menu, notifications, OSD et écran de verrouillage) et Hyprland
- Le terminal (Foot/Alacritty/Ghostty/Kitty) et btop
- Chrome et les autres navigateurs Chromium
- Neovim, Helix, VSCode et Obsidian
- Les applications Qt, les icônes d'applications, la méthode de saisie et le sélecteur de partage d'écran
- Le rétroéclairage du clavier
- Plusieurs outils d'IA (Claude, Pi, Hermes, T3 Code, Herdr)

### Mode clair

Si vous créez un thème en mode clair, définissez `mode = "light"` en haut de votre `colors.toml`. Il sera alors automatiquement associé au mode clair pour toutes les applications. (Déposer un fichier vide nommé `light.mode` à la racine de votre thème fonctionne aussi.)

### Écrans de démarrage et de connexion

L'écran qui demande le mot de passe du disque au démarrage, et l'écran de connexion, dessinent le logo Omarchy dans la couleur `accent` de votre thème sur son `background`, avec le champ du mot de passe dans son `foreground` et `red` pour un mot de passe incorrect. Il n'y a rien de plus à fournir pour eux, mais un thème peut le faire : un `splash/unlock.png` prend la place du logo, et un `splash/shutdown.png` celle de l'icône de l'écran d'extinction. Les petites images jusqu'à 320 par 200 pixels sont traitées comme du pixel art et agrandies par étapes entières ; les images plus grandes s'affichent en douceur à pleine résolution (jusqu'à 1920 par 1200 pour le déverrouillage et 960 par 540 pour l'extinction). Pour en faire bouger une, ajoutez ses images suivantes à côté d'elle sous les noms `unlock-2.png`, `unlock-3.png` et ainsi de suite (ou `shutdown-2.png`), jusqu'à 16 de la même taille : l'image de déverrouillage est jouée pendant que le disque se déverrouille, et l'image d'extinction jusqu'à ce que la machine soit éteinte. Un `unlock.png` ou un `preview-unlock.png` à côté de `colors.toml` n'est pas utilisé. Sur les Mac Apple Silicon, l'écran du mot de passe du disque conserve l'apparence par défaut d'Omarchy, quel que soit le thème.

### Son de démarrage

Un thème peut vous accueillir avec un son quand vous vous connectez. Ajoutez un `startup.mp3`, `startup.ogg` ou `startup.wav` d'environ deux secondes à la racine de votre thème ; tout ce qui dépasse deux secondes et demie est coupé. Les sons de démarrage sont désactivés jusqu'à ce que vous les activiez sous _Appearance > Sounds > Startup_, qui joue aussi le son du thème actuel pour que vous puissiez l'entendre. Pour l'entendre à nouveau, exécutez `omarchy theme startup sound play`.

### Icônes, curseurs, économiseur d'écran et polices

Un thème peut aller au-delà des couleurs et apporter les siens pour chacun de ces éléments. Ils s'affichent tant que votre thème est actif, et ce que les gens avaient choisi eux-mêmes revient avec le thème suivant :

- `icons/` contient les icônes d'applications, disposées comme [un jeu d'icônes](39-themes.md). Pour utiliser un jeu qu'Omarchy possède déjà, nommez-le plutôt dans `theme.toml` : `name = "Cutout"` sous `[icons]`. Avec les deux, vos icônes passent par-dessus ce jeu.
- `cursors/` contient les curseurs de souris, disposés comme un jeu de curseurs.
- `screensaver/` contient un `screensaver.mp4` qui tourne en boucle, ou un shader `screensaver.frag` que la carte graphique doit dessiner.
- `fonts/` contient les polices pour la barre, les menus et les notifications. `family`, le nom de la police, et `file`, son fichier dans le dossier, permettent d'en choisir une : sous `[font]` dans `shell.toml` pour un thème avec un `colors.toml`, ou sous `[shell.font]` pour un thème avec un `theme.toml`, qui contient l'ensemble du thème et prend la place de `colors.toml`. Le terminal conserve la police que les gens ont choisie, sauf si un `theme.toml` possède un `font` sous `[terminal]`.

### Mettre en thème les applications qu'Omarchy ne couvre pas

Si vous utilisez une application qui ne figure pas dans la liste ci-dessus, vous pouvez apprendre vous-même à Omarchy à la mettre en thème à l'aide d'un modèle. Déposez un fichier dans `~/.config/omarchy/themed/` nommé d'après la configuration qu'il génère plus une extension `.tpl`, et écrivez la configuration avec `{{ background }}`, `{{ foreground }}`, `{{ accent }}`, `{{ red }}`, `{{ color0 }}` jusqu'à `{{ color15 }}`, et le reste de la palette comme espaces réservés. À chaque fois que vous changez de thème, le fichier est régénéré avec les couleurs de ce thème.

Il y a dans ce dossier un `alacritty.toml.tpl.sample` entièrement commenté à partir duquel vous pouvez copier. Il liste chaque variable que vous pouvez utiliser, plus les modificateurs `_strip` et `_rgb` pour les applications qui veulent leurs couleurs sans le `#` ou en RGB décimal. Vos modèles ont la priorité sur ceux d'Omarchy, donc vous pouvez aussi utiliser cela pour remplacer la façon dont une application intégrée est mise en thème.

### Distribuer votre thème

Pour partager votre thème, placez-le sur un serveur git public, comme GitHub. Les gens peuvent ensuite l'installer à l'aide de _Appearance > Theme > Install_ dans le menu Omarchy (`Super + Space`) avec cette URL.

Nommez le dépôt `omarchy-[themename]-theme`, et le thème s'affiche correctement sous la forme `[themename]` seulement dans le menu de sélection des thèmes après l'installation. Ce `[themename]` devient le nom du répertoire du thème, donc il existe des règles pour lui :

- Il doit commencer par une lettre, un chiffre ou un trait de soulignement.
- Le reste peut contenir des lettres, des chiffres, `.`, `_`, `+` et `-`.
- Les majuscules sont mises en minuscules pour vous.
- Tout le reste, comme un espace, un guillemet ou un caractère non anglais, est refusé au moment de l'installation.

Donc `omarchy-tokyo-night-theme`, `omarchy-flexoki_light-theme` et `omarchy-c++-theme` s'installent tous très bien.

Vous pouvez faire ajouter votre thème à [la page des thèmes supplémentaires](https://omarchy.org/themes/) en envoyant une pull request au [dépôt omarchy-site](https://github.com/omacom-io/omarchy-site).

### Ce qu'un thème installé peut contenir

Installer le thème de quelqu'un d'autre devrait changer l'apparence de votre bureau, jamais ce qu'il exécute. Omarchy traite donc les deux types de thèmes différemment :

- **Un thème que vous écrivez vous-même** dans `~/.config/omarchy/themes` peut contenir tout ce que vous voulez. C'est votre machine et votre fichier, et Omarchy applique tout.
- **Un thème installé depuis le dépôt de quelqu'un d'autre** avec `omarchy theme install` conserve tout ce qui relève de la couleur, et perd la poignée de fichiers qui exécuteraient du code sur votre machine.

Ce qui est supprimé d'un thème installé, et pourquoi :

| Fichier | Pourquoi il est supprimé |
| --- | --- |
| Tout fichier `.lua` | Le `hyprland.lua` d'un thème est du Lua que votre compositeur exécute à la connexion |
| Les configurations de terminal (`alacritty.toml`, `foot.ini`, `ghostty.conf`, `kitty.conf`) | Une configuration de terminal nomme le programme que votre terminal lance |
| `vscode.json` | Il nomme une extension VSCode à installer |

Sauf si le thème possède un `theme.toml`, tout le reste fonctionne toujours exactement comme l'auteur du thème l'a écrit : `btop.theme`, `chromium.theme`, `helix.toml`, `shell.toml`, les arrière-plans, les aperçus, et toutes les icônes, tous les curseurs, l'économiseur d'écran et les polices sont conservés. Seul ce qui a été supprimé est régénéré à partir de `colors.toml` sur votre machine. Donc si vous distribuez un thème, ne le construisez pas autour de ces fichiers. Mettez plutôt les mêmes apparences dans un `theme.toml`, et elles fonctionneront pour tous ceux qui l'installent.

Omarchy distingue les deux types selon que le thème possède ou non son propre dépôt git en son sein, ce que `omarchy theme install` laisse derrière lui quand il clone.

## Un seul fichier pour tout le thème

Un `theme.toml` peut tout contenir : les couleurs, le degré de transparence des terminaux, la disposition des fenêtres, les espacements, les coins, les ombres, les animations, les barres de titre et les cadres d'images, la barre, le menu et les panneaux, les curseurs de souris, et le logo dans About. Il peut aussi organiser la barre, le dock et les icônes sur le bureau, et les vôtres reviennent quand vous passez à un autre thème. Ensuite, seules les images se trouvent à côté de lui, et les anciens fichiers sont ignorés. Il peut aussi contenir une version claire et une version sombre du thème :

```toml
[theme]
mode = "dark"

[hyprland]
rounding = 12

[terminal]
opacity = 0.92

[dark.colors]
background = "#1a1b26"
foreground = "#a9b1d6"
accent = "#7aa2f7"
# and the rest of the palette

[light.colors]
background = "#e1e2e7"
foreground = "#3760bf"
accent = "#2e7de9"
# and the rest of the palette
```

Basculez entre elles avec `omarchy theme mode light` et `omarchy theme mode dark`. [Chaque réglage est listé ici](https://github.com/omacom/omarchy/blob/quattro/docs/theming.md#themetoml).
