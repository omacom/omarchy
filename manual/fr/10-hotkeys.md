# Raccourcis clavier

Voici la référence de tous les raccourcis clavier configurés par Omarchy. Pas besoin de l'apprendre par cœur : `Super + K` affiche tous les principaux raccourcis à l'écran (`Super + Alt + K` pour ceux de Tmux et `Super + Ctrl + K` pour ceux de Herdr). Si vous débutez, lisez d'abord [fenêtres et espaces de travail](08-navigation.md).

Super correspond à la touche Windows sur un clavier PC et à Command sur un clavier Mac.

## Organisation des raccourcis clavier

Chaque raccourci clavier se situe sur un plan, défini par ses modificateurs, et chaque plan a une seule fonction. C'est ce qui évite que les raccourcis se mélangent, et ça signifie que vous pouvez en général deviner où se trouve quelque chose.

| Plan | Ce qui s'y trouve | Exemples |
| --- | --- | --- |
| `Super + key` | Le système : fenêtres, espaces de travail, dispositions et menus principaux | `Super + Space` menu Omarchy, `Super + W` fermer la fenêtre, `Super + F` plein écran |
| `Super + Shift + key` | Applications | `Super + Shift + B` navigateur, `Super + Shift + E` e-mail, `Super + Shift + N` éditeur |
| `Super + Ctrl + key` | Panneaux et menus système | `Super + Ctrl + A` audio, `Super + Ctrl + N` réseau, `Super + Ctrl + C` menu de capture |
| `Super + Ctrl + Alt + key` | Actions rapides et informations | `Super + Ctrl + Alt + T` afficher l'heure, `Super + Ctrl + Alt + B` batterie, `Super + Ctrl + Alt + C` capture d'écran |

Ajouter `Alt` à un raccourci vous donne une variante de la même chose, jamais quelque chose sans rapport :

- `Super + Shift + B` ouvre le navigateur ; `Super + Shift + Alt + B` ouvre une fenêtre privée
- `Super + Shift + E` ouvre l'e-mail ; `Super + Shift + Alt + E` en commence un nouveau
- `Super + F` passe en plein écran ; `Super + Alt + F` passe en pleine largeur
- `Super + Ctrl + C` ouvre le menu de capture ; `Super + Ctrl + Alt + C` saute le menu et prend une capture d'écran

Quand vous ajoutez un raccourci :

1. Choisissez le plan selon ce qu'il fait, puis choisissez la touche.
2. Ne déplacez pas un raccourci existant pour faire de la place. Trouvez une touche libre sur le bon plan.
3. N'utilisez `Alt` que pour une variante du raccourci sans `Alt`.

Quelques raccourcis enfreignent ces règles parce que c'est pratique. `Shift` avec une flèche ou `Tab` déplace ou inverse au lieu d'ouvrir une application, et `Print`, les touches multimédias, `Alt + Tab` et `Ctrl + Alt + Del` fonctionnent comme partout ailleurs. Ce sont des exceptions, pas des modèles à recopier.

Si un réglage par défaut ne vous convient pas (par exemple si vous voulez `Super + Shift + S` pour les captures d'écran comme sur Windows), réassignez-le sous _Setup > Keyboard > Keybindings_ dans le menu Omarchy.

## Navigation

Voir [fenêtres et espaces de travail](08-navigation.md) pour un tour d'horizon de ces raccourcis.

### Menus et aide

| Raccourci | Fonction |
| --- | --- |
| `Super + Space` | Menu Omarchy (applications et tout le reste) |
| `Super + Alt + Space` | Grille des applications |
| `Super + D` | Commencer ou arrêter de parler avec Omavoice (dites « stop » pour terminer) |
| `Super + Escape` | Menu système (suspension, redémarrage, etc.) |
| `Super + Ctrl + L` | Verrouiller l'ordinateur |
| `Super + K` | Afficher tous les raccourcis |
| `Super + Alt + K` | Afficher les raccourcis tmux |
| `Super + Ctrl + K` | Afficher les raccourcis herdr |
| `Super + I` | Changer de langue de saisie (avec plusieurs dispositions ou méthodes de saisie) |
| `Super + Shift + I` | Revenir à la langue de saisie précédente |

### Fenêtres et focus

| Raccourci | Fonction |
| --- | --- |
| `Super + W` or `Super + Q` | Fermer la fenêtre |
| `Ctrl + Alt + Del` | Fermer toutes les fenêtres |
| `Super + M` | Réduire la fenêtre dans le dock |
| `Super + T` | Basculer la fenêtre entre mosaïque et flottant |
| `Super + J` | Basculer la position de la fenêtre (horizontale/verticale) |
| `Super + O` | Basculer la fenêtre en mode flottant épinglé |
| `Super + F` | Passer en plein écran |
| `Super + Alt + F` | Passer en pleine largeur |
| `Super + Ctrl + F` | Passer en plein écran à l'intérieur de la fenêtre |
| `Super + Arrow` | Déplacer le focus vers la fenêtre dans la direction de la flèche, en passant à l'écran de ce côté au bord de l'écran |
| `Super + Shift + Arrow` | Échanger la fenêtre avec une autre dans la direction de la flèche, y compris une fenêtre sur l'écran de ce côté |
| `Super + Left Mouse` | Faire glisser la fenêtre |
| `Super + Right Mouse` | Redimensionner la fenêtre |
| `Alt + Tab` | Passer à la fenêtre suivante sur l'espace de travail actif |
| `Alt + Shift + Tab` | Passer à la fenêtre précédente sur l'espace de travail actif |

### Dispositions

| Raccourci | Fonction |
| --- | --- |
| `Super + L` | Faire défiler les dispositions dwindle, floating et scrolling |
| `Super + Alt + L` | Faire défiler les dispositions en sens inverse |

### Espaces de travail

| Raccourci | Fonction |
| --- | --- |
| `Super + 1…9/0` | Aller à l'espace de travail indiqué (0 correspond à 10) sur l'écran actif |
| `Super + Tab` | Aller à l'espace de travail suivant sur l'écran actif |
| `Super + Shift + Tab` | Aller à l'espace de travail précédent sur l'écran actif |
| `Super + Ctrl + Tab` | Aller à l'ancien espace de travail sur l'écran actif |
| `Super + Shift + 1…9/0` | Déplacer la fenêtre vers l'espace de travail sur l'écran actif |
| `Super + Shift + Alt + 1…9/0` | Déplacer la fenêtre vers l'espace de travail sur l'écran actif sans la suivre |
| `Super + Scroll Wheel` | Faire défiler les espaces de travail sur l'écran actif |
| `Super + S` | Activer/désactiver le scratchpad complet |
| `Super + Alt + S` | Déplacer la fenêtre vers le scratchpad complet |
| `Super + U` | Afficher ou masquer l'espace de travail des agents, où les agents travaillent sans vous gêner |
| `Super + the key above Tab` (grave on US layouts) | Basculer la console Quake |
| `Super + Shift + the key above Tab` (grave on US layouts) | Déplacer la fenêtre vers la console Quake |

Sur un pavé tactile, les balayages à trois et quatre doigts changent d'espace de travail, déplacent les fenêtres et ouvrent le menu et la console Quake ; voir [clavier, souris et pavé tactile](35-keyboard-mouse-trackpad.md) pour les gestes.

### Écrans et zoom

| Raccourci | Fonction |
| --- | --- |
| `Super + Shift + Ctrl + Arrows` | Déplacer la fenêtre vers l'écran dans cette direction |
| `Super + Shift + Alt + Arrows` | Déplacer l'espace de travail vers l'écran dans cette direction |
| `Ctrl + Alt + Tab`| Faire défiler le focus vers l'écran suivant |
| `Ctrl + Alt + Shift + Tab`| Faire défiler le focus vers l'écran précédent |
| `Super + /` | Avancer dans les options de mise à l'échelle de l'écran |
| `Super + Alt + /` | Reculer dans les options de mise à l'échelle de l'écran |
| `Super + Ctrl + Z` | Zoomer sur l'écran (répétez pour zoomer davantage) |
| `Super + Ctrl + Alt + Z` | Dézoomer complètement de l'écran |

### Redimensionnement des fenêtres

| Raccourci | Fonction |
| --- | --- |
| `Super + Minus` | Agrandir la fenêtre vers la gauche |
| `Super + Equal` | Réduire la fenêtre vers la gauche |
| `Super + Shift + Minus` | Réduire la fenêtre vers le haut |
| `Super + Shift + Equal` | Agrandir la fenêtre vers le bas |
| `Super + Alt + Minus/Equal` | Même redimensionnement par plus petits pas |
| `Super + Ctrl + Minus/Equal` | Même redimensionnement par plus grands pas |
| `Super + Alt + Home` | Enregistrer la largeur de la fenêtre |
| `Super + Home` | Restaurer la largeur de fenêtre enregistrée |

Le redimensionnement utilise les deux touches à droite de 0, quel que soit ce que votre clavier y imprime : `-` et `=` sur les claviers américains, `+` et `´` sur les claviers danois et suédois, `+` et `\` sur les claviers norvégiens, `ß` et `´` sur les claviers allemands, `'` et `¡` sur les claviers espagnols, et `-` et `^` sur les claviers japonais (JIS). `Super + K` les affiche telles que votre clavier les imprime. Sur JIS, `Super + ^` correspond à `Super + Equal`, tandis que `Super + Shift + -` (qui tape `=`) correspond à `Super + Shift + Minus`. La mise à l'échelle de l'écran et le gestionnaire de mots de passe utilisent `/` ; sur les dispositions qui ne tapent `/` qu'avec Shift, comme la plupart des dispositions européennes, ils utilisent à la place la touche à gauche de Shift droit (`-` sur les claviers danois et allemands).

### Groupes de fenêtres

| Raccourci | Fonction |
| --- | --- |
| `Super + G` | Activer/désactiver le regroupement de fenêtres |
| `Super + Alt + G` | Sortir la fenêtre du groupe |
| `Super + Alt + Tab` | Passer d'une fenêtre à l'autre dans le groupe |
| `Super + Alt + Shift + Tab` | Passer d'une fenêtre à l'autre dans le groupe en sens inverse |
| `Super + Alt + Scroll Wheel` | Passer d'une fenêtre à l'autre dans le groupe |
| `Super + Alt + 1/2/3/4/5` | Aller à la fenêtre indiquée dans le groupe |
| `Super + Alt + Arrow` | Déplacer la fenêtre dans un groupe dans la direction de la flèche, y compris une fenêtre sur l'écran de ce côté |
| `Super + Ctrl + Left/Right` | Se déplacer entre les fenêtres à l'intérieur d'un groupe en mosaïque |

## Contrôles système

| Raccourci                  | Fonction              |
| ----------------------- | --------------------- |
| `Super + Ctrl + A`           | Panneau audio    |
| `Super + Ctrl + B`           | Panneau Bluetooth    |
| `Super + Ctrl + N`           | Panneau Wifi/réseau    |
| `Super + Ctrl + D`           | Panneau d'affichage    |
| `Super + Ctrl + P`           | Panneau d'alimentation    |
| `Super + Ctrl + X`           | Panneau des agents    |
| `Super + Ctrl + Alt + D`           | Panneau du calendrier    |
| `Super + Ctrl + Alt + E`           | Panneau de l'horloge mondiale    |
| `Super + Ctrl + 1-9`           | Basculer le panneau de la barre selon sa position    |
| `Super + Ctrl + S` | Menu de partage (via LocalSend) |
| `Super + Ctrl + C` | Menu de capture (capture d'écran, enregistrement, pipette à couleurs) |
| `Super + Ctrl + O` | Menu des bascules |
| `Super + Ctrl + H` | Menu matériel |
| `Super + Ctrl + E` | Sélecteur d'emoji |
| `Super + Ctrl + .` | Transcoder un média |
| `Super + Shift + Ctrl + A` | Démarrer votre agent par défaut |
| `Power` key | Menu système |
| `Super + Shift + Copilot` key | Menu Omarchy |

## Réglages

| Raccourci                  | Fonction              |
| ----------------------- | --------------------- |
| `Shift + Brightness Up` | Luminosité d'écran maximale |
| `Shift + Brightness Down` | Luminosité d'écran minimale |
| `Alt + Brightness Up/Down` | Réglages précis de la luminosité par pas de 1 % |
| `Alt + Volume Up/Down` | Réglages précis du volume par pas de 1 % |
| `Keyboard Brightness Up/Down` | Rétroéclairage du clavier plus fort/plus faible |
| `Keyboard Backlight` | Faire défiler les niveaux de rétroéclairage du clavier |
| `Ctrl + Brightness Up/Down` | Rétroéclairage du clavier plus fort/plus faible, sur les claviers sans touches dédiées |
| `Mic Mute` | Couper le microphone |
| `Shift + Mute` | Changer de sortie audio |
| `Touchpad Toggle` | Activer ou désactiver le pavé tactile |
| `Display` key | Faire défiler la disposition de l'espace de travail |
| `Alt + Play` | Piste suivante |
| `Alt + Shift + Play` | Piste précédente |

## Lancement des applications

| Raccourci                  | Fonction              |
| ----------------------- | --------------------- |
| `Super + Return`           | Terminal    |
| `Super + Alt + Return` | Terminal Tmux |
| `Super + Ctrl + Return` | Herdr (gestionnaire d'agents) |
| `Super + Shift + Return` or `Super + Shift + B`  | Navigateur    |
| `Super + Shift + Alt + B`           | Navigateur (privé/incognito)    |
| `Super + Shift + F`           | Gestionnaire de fichiers    |
| `Super + Shift + Alt + F`           | Gestionnaire de fichiers dans le dossier courant du terminal    |
| `Super + Shift + M`           | Musique (Spotify)    |
| `Super + Shift + Alt + M`           | Musique (cliamp)    |
| `Super + Shift + /`           | Gestionnaire de mots de passe (1password)    |
| `Super + Shift + Q` or `Calculator` key  | Calculatrice (Omacalc)    |
| `Super + Shift + D`           | Docker (lazydocker, une fois installé)    |
| `Super + Shift + T`           | Activité (btop)    |
| `Super + Shift + N`           | Éditeur (Plain, ou celui que vous avez choisi par défaut)  |
| `Super + Shift + C`           | Calendrier ([HEY](https://hey.com/))  |
| `Super + Shift + E`           | E-mail ([HEY](https://hey.com/))  |
| `Super + Shift + Alt + E`           | Nouvel e-mail ([HEY](https://hey.com/))  |
| `Super + Shift + A`           | IA (ChatGPT)  |
| `Super + Shift + Alt + A`           | IA (Grok)  |
| `Super + Shift + G`           | Messagerie (Signal)  |
| `Super + Shift + P`           | Google Photos  |
| `Super + Shift + S`           | Google Maps  |
| `Super + Shift + Alt + G`           | Messagerie (WhatsApp)  |
| `Super + Shift + Ctrl + G`           | Messagerie (Google)  |
| `Super + Shift + O`           | Obsidian  |
| `Super + Shift + W`           | Écriture (Omawrite)  |
| `Super + Shift + X`           | X |
| `Super + Shift + Alt + X`           | X (nouvelle publication) |
| `Super + Shift + Y`           | YouTube |

Modifiez ou ajoutez des raccourcis sous _Setup > Keyboard > Keybindings_.

Sur l'édition Chine, les raccourcis pour les services qui ne fonctionnent pas en Chine continentale mènent à leurs équivalents locaux : `Super + Shift + A` ouvre DeepSeek, `Super + Shift + Alt + A` Qwen, `Super + Shift + Y` Bilibili, `Super + Shift + S` Amap et `Super + Shift + X` Weibo. Les raccourcis Spotify, Signal, HEY, WhatsApp, Google Messages et Google Photos y sont laissés sans assignation.

## Presse-papiers universel

| Raccourci                  | Fonction              |
| ----------------------- | --------------------- |
| `Super + A`           | Tout sélectionner dans les applications qui prennent en charge `Ctrl + A`    |
| `Super + C`           | Copier    |
| `Super + X`           | Couper (pas dans le terminal)    |
| `Super + V`           | Coller    |
| `Super + Ctrl + V`           | Gestionnaire du presse-papiers    |

Ils fonctionnent partout, y compris dans le terminal. Voir [presse-papiers](11-unified-clipboard-history.md).

## Capture

| Raccourci              | Fonction                       |
| ------------------- | ------------------------------ |
| `Print Screen`            | Capture d'écran                      |
| `Super + Ctrl + Alt + C`            | Capture d'écran (la même capture, pour les claviers sans touche Print Screen) |
| `Super + Ctrl + C` | Menu de capture |
| `Alt + Print Screen`            | Enregistrement d'écran                     |
| `Super + Shift + Ctrl + Alt + C` | Enregistrement d'écran sans audio, en sautant le menu (appuyez à nouveau pour arrêter) |
| `Super + Print Screen` | Pipette à couleurs |
| `Super + Ctrl + Print Screen` | Extraction de texte vers le presse-papiers |
| `Super + Alt + [` | Réduire la superposition de la webcam pendant l'enregistrement |
| `Super + Alt + ]` | Agrandir la superposition de la webcam pendant l'enregistrement |
| `Alt + Shift + L` | Copier l'URL actuelle depuis l'application web ou le navigateur |
| `Alt + Shift + D` | Télécharger la vidéo de la page actuelle dans `~/Videos` |
| `Alt + Space` | Commencer/arrêter la dictée (nécessite _Setup > Defaults > Dictation_) |
| `Right Alt` | Maintenir pour dicter (nécessite _Setup > Defaults > Dictation_) |

Avec les enregistrements d'écran, le raccourci demande d'abord quel audio vous voulez, puis lance l'enregistrement. Appuyez à nouveau pour arrêter. Voir [captures d'écran et enregistrement](14-screenshots-recording.md) pour les détails.

Toutes les options de capture sont aussi accessibles sous _Trigger > Capture_ dans le menu Omarchy (`Super + Space`).

## Notifications

| Raccourci                  | Fonction              |
| ----------------------- | --------------------- |
| `Super + ,` | Agir sur la dernière notification : l'ouvrir ou appuyer sur son unique bouton, choisir parmi ses choix, ou l'ignorer lorsqu'elle n'en a aucun  |
| `Super + Shift + ,` | Ignorer toutes les notifications |
| `Super + Ctrl + ,` | Contrôler les notifications au clavier  |
| `Super + Alt + ,` | Ignorer la dernière notification  |
| `Super + Shift + Alt + ,` | Ouvrir l'historique des notifications  |
| `Super + Ctrl + Alt + ,` | Activer/désactiver la mise en sourdine des notifications  |

## Style

| Raccourci                  | Fonction              |
| ----------------------- | --------------------- |
| `Super + Ctrl + T` | Choisir un nouveau thème (aussi `Super + Ctrl + Shift + Space`) |
| `Super + Ctrl + W` | Choisir l'arrière-plan du thème (aussi `Super + Ctrl + Space`) |
| `Super + Backspace` | Activer/désactiver la transparence d'une fenêtre |
| `Super + Ctrl + Backspace` | Activer/désactiver le format carré pour une seule fenêtre |

Ajoutez vos propres images d'arrière-plan avec _Appearance > Background > Install_ dans le menu Omarchy.

Toutes les options de style sont aussi accessibles sous _Appearance_ dans le menu Omarchy (`Super + Space`).

## Bascules

| Raccourci                  | Fonction              |
| ----------------------- | --------------------- |
| `Super + Ctrl + I` | Activer/désactiver le verrouillage en cas d'inactivité |
| `Super + Ctrl + Delete` | Activer/désactiver l'écran de l'ordinateur portable |
| `Super + Ctrl + Alt + Delete` | Activer/désactiver la duplication de l'écran de l'ordinateur portable |
| `Super + Shift + Space` | Activer/désactiver la barre supérieure  |
| `Shift + Play` | Passer à la source multimédia suivante |
| `Super + Shift + Backspace` | Activer/désactiver les espaces entre les fenêtres |
| `Super + Ctrl + Alt + F` | Activer/désactiver le bureau en plein écran (barre supérieure + espaces entre les fenêtres) |

## Rappels

| Raccourci                  | Fonction              |
| ----------------------- | --------------------- |
| `Super + Ctrl + R` | Définir un rappel  |
| `Super + Ctrl + Alt + R` | Voir tous les rappels  |
| `Super + Ctrl + Shift + R` | Effacer tous les rappels  |

## Informations

| Raccourci                  | Fonction              |
| ----------------------- | --------------------- |
| `Super + Ctrl + Alt + T` | Afficher l'heure sous forme de notification  |
| `Super + Ctrl + Alt + B` | Afficher la batterie sous forme de notification  |
| `Super + Ctrl + Alt + W` | Activer/désactiver la météo sous forme de notification  |

## Tmux

La plupart des raccourcis Tmux commencent par la touche préfixe : appuyez dessus, relâchez, puis appuyez sur la touche suivante. Le préfixe est `Ctrl + Space` (`Ctrl + B` fonctionne aussi). Vous pouvez modifier ces raccourcis dans `~/.config/tmux/tmux.conf`. Voir [terminal](25-terminal.md#tmux) pour savoir ce qu'est Tmux.

### Volets

| Raccourci                  | Fonction              |
| ----------------------- | --------------------- |
| `Prefix + v` | Diviser le volet à côté (vertical) |
| `Prefix + h` | Diviser le volet en dessous (horizontal) |
| `Prefix + x` | Tuer le volet |
| `Prefix + z` | Activer/désactiver le zoom du volet (plein écran) |
| `Alt + Return` | Diviser le volet en dessous (sans préfixe) |
| `Alt + Shift + Return` | Diviser le volet à côté (sans préfixe) |
| `Alt + Escape` | Tuer le volet (sans préfixe) |
| `Ctrl + Alt + Arrows` | Se déplacer entre les volets |
| `Ctrl + Alt + Shift + Arrows` | Redimensionner les volets |

### Fenêtres

| Raccourci                  | Fonction              |
| ----------------------- | --------------------- |
| `Prefix + c` | Nouvelle fenêtre |
| `Prefix + k` | Tuer la fenêtre |
| `Prefix + r` | Renommer la fenêtre |
| `Alt + 1-9` | Aller à la fenêtre indiquée |
| `Alt + Arrow Left/Right` | Se déplacer entre les fenêtres |
| `Alt + Shift + Arrow Left/Right` | Déplacer la fenêtre vers la gauche/droite |

### Sessions

| Raccourci                  | Fonction              |
| ----------------------- | --------------------- |
| `Prefix + C` | Nouvelle session |
| `Prefix + K` | Tuer la session |
| `Prefix + R` | Renommer la session |
| `Prefix + N` | Session suivante |
| `Prefix + P` | Session précédente |
| `Alt + Arrow Up/Down` | Se déplacer entre les sessions |
| `Prefix + s` | Lister les sessions |
| `Prefix + d` | Se détacher de la session |

### Mode copie (style vi)

| Raccourci                  | Fonction              |
| ----------------------- | --------------------- |
| `Prefix + [` | Entrer en mode copie |
| `v` | Commencer la sélection (en mode copie) |
| `y` | Copier la sélection (en mode copie) |

### Général

| Raccourci                  | Fonction              |
| ----------------------- | --------------------- |
| `Prefix + q` | Recharger la configuration |
| `Prefix + ?` | Afficher les raccourcis Tmux |
| `Prefix + :` | Invite de commande |

### Fonctions de disposition Tmux

Ces fonctions doivent être exécutées à l'intérieur d'une session Tmux. Voir [Fonctions de disposition Tmux](25-terminal.md#tmux-layout-functions) pour voir à quoi ressemble chacune d'elles.

| Commande | Fonction |
| ------- | -------- |
| `tdl <ai> [<second_ai>]` | Créer une disposition de développement avec éditeur, IA et terminal |
| `tdlm <ai> [<second_ai>]` | Créer une disposition de développement par sous-dossier |
| `tds` | Créer un carré de développement avec éditeur, observateur de diff, terminal et opencode |
| `tsl <count> <command>` | Créer une disposition en essaim à plusieurs volets |

## Terminal Ghostty

Ghostty est l'un des [terminaux](25-terminal.md) que vous pouvez installer via _Install > Terminal_ dans le menu Omarchy.

| Raccourci                  | Fonction              |
| ----------------------- | --------------------- |
| `Ctrl + Shift + E` | Nouveau fractionnement en dessous |
| `Ctrl + Shift + O` | Nouveau fractionnement à côté |
| `Ctrl + Alt + Arrows` | Se déplacer entre les fractionnements |
| `Super + Ctrl + Shift + Arrows` | Redimensionner le fractionnement de 10 lignes |
| `Super + Ctrl + Shift + Alt + Arrows` | Redimensionner le fractionnement de 100 lignes |
| `Ctrl + Shift + T` | Nouvel onglet  |
| `Ctrl + Shift + Arrows` | Se déplacer entre les onglets |
| `Alt + Numbers` | Aller à l'onglet indiqué |
| `Shift + Pg Up/Down` | Faire défiler l'historique |
| `Ctrl + Left mouse` | Ouvrir le lien dans le navigateur |

## Gestionnaire de fichiers

| Raccourci              | Fonction                       |
| ------------------- | ------------------------------ |
| `Ctrl + L`            | Aller à un chemin                     |
| `Space`               | Prévisualiser le fichier (les flèches permettent de naviguer) |
| `Alt + Up`       | Remonter au dossier parent        |

## Neovim (w/ lazyvim)

### Navigation

| Raccourci                   | Fonction                        |
| ------------------------ | ------------------------------- |
| `Space`                    | Afficher les options de commande            |
| `Space Space`              | Ouvrir un fichier via la recherche floue      |
| `Space E`                  | Activer/désactiver la barre latérale                  |
| `Space G G`                | Afficher les contrôles git               |
| `Space S G`                | Rechercher dans le contenu des fichiers             |
| `Ctrl + W W`               | Passer de la barre latérale à l'éditeur et inversement |
| `Ctrl + Left/right arrow`  | Modifier la taille de la barre latérale          |
| `Shift + H`                      | Aller à l'onglet de fichier de gauche             |
| `Shift + L`                      | Aller à l'onglet de fichier de droite            |
| `Space B D`                | Fermer l'onglet de fichier                  |

### Dans la barre latérale

| Raccourci                   | Fonction                        |
| ------------------------ | ------------------------------- |
| `A`                        | Ajouter un nouveau fichier dans le dossier parent      |
| `Shift + A`                | Ajouter un nouveau sous-dossier dans le dossier parent    |
| `D`                        | Supprimer le fichier/dossier surligné     |
| `M`                        | Déplacer le fichier/dossier surligné       |
| `R`                        | Renommer le fichier/dossier surligné     |
| `?`                        | Afficher l'aide pour toutes les commandes      |

[Voir tous les raccourcis Neovim configurés par LazyVim](https://www.lazyvim.org/keymaps).

## Emojis rapides

Vous pouvez utiliser `Super + Ctrl + E` pour afficher un sélecteur d'emoji complet qui tape votre choix directement dans l'application où vous vous trouvez, ou vous pouvez utiliser ces options d'accès rapide. Appuyez sur `Shift + CapsLock`, relâchez, puis tapez les deux touches qui suivent.

| Raccourci       | EM | Indice       |
| ------------ | -- | ---------- |
| `Shift + CapsLock M S` | 😄 | sourire      |
| `Shift + CapsLock M C` | 😂 | pleurer        |
| `Shift + CapsLock M L` | 😍 | amour       |
| `Shift + CapsLock M V` | ✌️ | victoire    |
| `Shift + CapsLock M H` | ❤️ | cœur      |
| `Shift + CapsLock M Y` | 👍 | oui        |
| `Shift + CapsLock M N` | 👎 | non         |
| `Shift + CapsLock M F` | 🖕 | doigt d'honneur       |
| `Shift + CapsLock M W` | 🤞 | souhait       |
| `Shift + CapsLock M R` | 🤘 | rock       |
| `Shift + CapsLock M K` | 😘 | bisou       |
| `Shift + CapsLock M E` | 🙄 | yeux levés au ciel    |
| `Shift + CapsLock M I` | 😉 | clin d'œil       |
| `Shift + CapsLock M P` | 🙏 | prière |
| `Shift + CapsLock M D` | 🤤 | baver      |
| `Shift + CapsLock M M` | 💰 | argent      |
| `Shift + CapsLock M X` | 🎉 | fête |
| `Shift + CapsLock M 1` | 💯 | 100%       |
| `Shift + CapsLock M T` | 🥂 | trinquer      |
| `Shift + CapsLock M O` |👌 | ok |
| `Shift + CapsLock M G` |👋 | salutation |
| `Shift + CapsLock M A` |💪 | bras |
| `Shift + CapsLock M B` |🤯 | soufflé |

## Complétions rapides

| Raccourci       | Complétion       |
| ------------ |  ---------- |
| `Shift + CapsLock Space Space` | — (tiret cadratin)   |
| `Shift + CapsLock Space N` | Votre nom (tel que saisi lors de la configuration)  |
| `Shift + CapsLock Space E` | Votre e-mail (tel que saisi lors de la configuration)  |

Vous pouvez en ajouter d'autres en modifiant `~/.XCompose`, puis en exécutant `omarchy restart xcompose` dans le terminal pour que les changements soient pris en compte.
