# Créer votre propre thème

Un thème est un dossier dans `~/.config/omarchy/themes`. Son cœur est un fichier de couleurs, `colors.toml`, qu'Omarchy transforme en configurations assorties pour chaque application qu'il habille. Tant que votre thème se trouve dans ce dossier, il est inclus dans le menu de sélection des thèmes.

Il existe trois façons d'en créer un :

- **Avec un agent.** Choisissez _Vibe Studios > Thème_ dans le panneau des agents, ouvrez Theme Studio depuis le lanceur d'applications, ou exécutez `omarchy studio theme`, et décrivez un style, une ambiance ou un lieu. Theme Studio dessine le thème sous forme de bureau pendant que votre agent travaille dessus. Cliquez sur le bureau pour voir le menu et les panneaux, et cliquez à nouveau pour ne voir que le fond d'écran, modifiez vous-même n'importe quelle couleur ou n'importe quel fond d'écran, et appuyez sur _Appliquer le thème_ quand il vous plaît. Cochez _Un thème complet_ pour obtenir un thème avec tout ce qu'un thème peut contenir : clair et sombre, coins des fenêtres, espacements et bordures, animations, terminaux translucides, menus, curseurs et logos. _Dans ce thème_ montre ce qu'un thème possède et ajoute ce qui lui manque, pour qu'un thème simple puisse s'étoffer plus tard.
- **À la main.** Copiez l'un des thèmes existants comme base (regardez dans `/usr/share/omarchy/themes`), puis ajustez-le à votre guise.
- **Avec Aether.** L'application Aether incluse vous permet de créer un nouveau thème à l'aide d'une jolie GUI pour jouer avec les couleurs et chercher des arrière-plans. Lancez-la depuis la grille des applications avec `Super + Alt + Space`.

### Ce que `colors.toml` habille

Le fichier principal que vous devez modifier est `colors.toml`. Il définit le jeu de couleurs utilisé pour générer les configurations pour :

- L'ensemble du shell Omarchy (barre supérieure, menu, notifications, OSD et écran de verrouillage) et Hyprland
- Le terminal (Foot/Alacritty/Ghostty/Kitty) et btop
- Chrome et les autres navigateurs Chromium
- Neovim, Helix, VSCode et Obsidian
- Les applications Qt, les icônes des applications, la méthode de saisie et le sélecteur de partage d'écran
- Le rétroéclairage du clavier
- Plusieurs outils d'IA (Claude, Pi, Hermes, T3 Code, Herdr)

### Mode clair

Si vous créez un thème en mode clair, définissez `mode = "light"` en haut de votre `colors.toml`. Il sera alors automatiquement associé au mode clair pour toutes les applications. (Déposer un fichier vide nommé `light.mode` à la racine de votre thème fonctionne aussi.)

### Écrans de démarrage et de connexion

L'écran qui demande le mot de passe du disque au démarrage, et l'écran de connexion, dessinent le logo Omarchy dans la couleur `accent` de votre thème sur son `background`, avec le champ du mot de passe dans son `foreground` et `red` pour un mot de passe incorrect. Il n'y a rien de supplémentaire à fournir pour eux, mais un thème peut le faire : un `splash/unlock.png` prend la place du logo, et un `splash/shutdown.png` celle de l'icône de l'écran d'extinction. Dessinez-les en pixel art de 320 par 200 pixels et 16 couleurs au maximum. Les plus grands sont réduits à cette taille. Un `unlock.png` ou un `preview-unlock.png` à côté de `colors.toml` n'est pas utilisé. Sur les Mac Apple Silicon, l'écran du mot de passe du disque conserve l'apparence par défaut d'Omarchy, quel que soit le thème.

### Son de démarrage

Un thème peut vous accueillir avec un son lorsque vous vous connectez. Ajoutez un `startup.mp3`, `startup.ogg` ou `startup.wav` d'environ deux secondes à la racine de votre thème ; tout ce qui dépasse deux secondes et demie est coupé. Les sons de démarrage sont désactivés jusqu'à ce que vous les activiez sous _Apparence > Sons > Démarrage_, qui lit aussi le son du thème actuel pour que vous puissiez l'entendre. Pour l'entendre à nouveau, exécutez `omarchy theme startup sound play`.

### Icônes, curseurs, économiseur d'écran et polices

Un thème peut aller au-delà des couleurs et apporter ses propres éléments de chaque type. Ils s'affichent tant que votre thème est actif, et ce que les gens avaient choisi eux-mêmes revient avec le suivant :

- `icons/` contient les icônes d'applications, organisées comme [un jeu d'icônes](39-themes.md).
- `cursors/` contient les curseurs de souris, organisés comme un jeu de curseurs.
- `screensaver/` contient un `screensaver.mp4` qui tourne en boucle, ou un shader `screensaver.frag` que la carte graphique doit dessiner.
- `fonts/` contient les polices pour la barre, les menus et les notifications. `family`, le nom de la police, et `file`, son fichier dans le dossier, permettent d'en choisir une : sous `[font]` dans `shell.toml` pour un thème avec un `colors.toml`, ou sous `[shell.font]` pour un thème avec un `theme.toml`, qui contient tout le thème et prend la place de `colors.toml`. Le terminal conserve la police que les gens ont choisie, sauf si un `theme.toml` contient un `font` sous `[terminal]`.

### Habiller des applications qu'Omarchy ne couvre pas

Si vous utilisez une application qui ne figure pas dans la liste ci-dessus, vous pouvez apprendre vous-même à Omarchy à l'habiller à l'aide d'un modèle. Déposez un fichier dans `~/.config/omarchy/themed/` nommé d'après la configuration qu'il génère plus une extension `.tpl`, et écrivez la configuration avec `{{ background }}`, `{{ foreground }}`, `{{ accent }}`, `{{ red }}`, `{{ color0 }}` à `{{ color15 }}`, et le reste de la palette comme espaces réservés. À chaque changement de thème, le fichier est régénéré avec les couleurs de ce thème.

Il y a un `alacritty.toml.tpl.sample` entièrement commenté dans ce dossier, à copier. Il liste toutes les variables que vous pouvez utiliser, ainsi que les modificateurs `_strip` et `_rgb` pour les applications qui veulent leurs couleurs sans le `#` ou en RGB décimal. Vos modèles ont priorité sur ceux d'Omarchy, vous pouvez donc aussi vous en servir pour remplacer la façon dont une application intégrée est habillée.

### Distribuer votre thème

Pour partager votre thème, placez-le sur un serveur git public, comme GitHub. Les gens pourront alors l'installer à l'aide de _Apparence > Thème > Installer_ dans le menu Omarchy (`Super + Space`) avec cette URL.

Nommez le dépôt `omarchy-[themename]-theme`, et le thème s'affichera correctement sous le seul nom `[themename]` dans le menu de sélection des thèmes après l'installation. Ce `[themename]` devient le nom du répertoire du thème, il y a donc des règles pour lui :

- Il doit commencer par une lettre, un chiffre ou un trait de soulignement.
- Le reste peut contenir des lettres, des chiffres, `.`, `_`, `+` et `-`.
- Les majuscules sont converties en minuscules pour vous.
- Tout le reste, comme un espace, un guillemet ou un caractère non anglais, est refusé au moment de l'installation.

Donc `omarchy-tokyo-night-theme`, `omarchy-flexoki_light-theme` et `omarchy-c++-theme` s'installent tous sans problème.

Vous pouvez faire ajouter votre thème à [la page des thèmes supplémentaires](https://omarchy.org/themes/) en envoyant une pull request au [dépôt omarchy-site](https://github.com/omacom-io/omarchy-site).

### Ce qu'un thème installé peut contenir

Installer le thème de quelqu'un devrait changer l'apparence de votre bureau, jamais ce qu'il exécute. Omarchy traite donc les deux types de thèmes différemment :

- **Un thème que vous écrivez vous-même** dans `~/.config/omarchy/themes` peut contenir tout ce que vous voulez. C'est votre machine et votre fichier, et Omarchy applique tout.
- **Un thème installé depuis le dépôt de quelqu'un d'autre** avec `omarchy theme install` conserve tout ce qui relève de la couleur, et perd la poignée de fichiers qui exécuteraient du code sur votre machine.

Ce qui est écarté d'un thème installé, et pourquoi :

| Fichier | Pourquoi il est écarté |
| --- | --- |
| Tout fichier `.lua` | Le `hyprland.lua` d'un thème est du Lua que votre compositeur exécute à la connexion |
| Les configurations de terminal (`alacritty.toml`, `foot.ini`, `ghostty.conf`, `kitty.conf`) | Une configuration de terminal nomme le programme que votre terminal démarre |
| `vscode.json` | Il nomme une extension VSCode à installer |

Sauf si le thème possède un `theme.toml`, tout le reste fonctionne toujours exactement comme l'auteur du thème l'a écrit : `btop.theme`, `chromium.theme`, `helix.toml`, `shell.toml`, les arrière-plans, les aperçus, et toutes les icônes, tous les curseurs, l'économiseur d'écran et les polices sont conservés. Seul ce qui a été écarté est régénéré sur votre machine à partir de `colors.toml`. Donc si vous distribuez un thème, ne le construisez pas autour de ces fichiers. Mettez les mêmes apparences dans un `theme.toml` à la place, et elles fonctionneront pour tous ceux qui l'installent.

Omarchy distingue les deux types selon que le thème possède ou non son propre dépôt git en son sein, ce qui est ce que `omarchy theme install` laisse derrière lui quand il clone.

## Un seul fichier pour tout le thème

Un `theme.toml` peut tout contenir : les couleurs, le degré de transparence des terminaux, la disposition des fenêtres, les espacements, les coins, les ombres, les animations, les barres de titre et les cadres d'image, la barre, le menu et les panneaux, les curseurs de souris, et le logo dans À propos. Il peut aussi organiser la barre, le dock et les icônes sur le bureau, et les vôtres reviennent quand vous passez à un autre thème. Ensuite, seules les images se trouvent à côté de lui, et les anciens fichiers sont ignorés. Il peut aussi contenir une version claire et une version sombre du thème :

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

Passez de l'une à l'autre avec `omarchy theme mode light` et `omarchy theme mode dark`. [Tous les réglages sont listés ici](https://github.com/omacom/omarchy/blob/quattro/docs/theming.md#themetoml).
