# Raccourcis clavier

C'est la référence de tous les raccourcis clavier configurés par Omarchy. Pas besoin de l'apprendre par cœur : `Super + K` affiche tous les principaux raccourcis à l'écran (`Super + Alt + K` pour ceux de Tmux et `Super + Ctrl + K` pour ceux de Herdr). Si vous débutez, lisez d'abord [fenêtres et espaces de travail](08-navigation.md).

Super correspond à la touche Windows sur un clavier PC et à Command sur un clavier Mac.

## Comment les raccourcis sont organisés

Chaque raccourci se trouve sur un plan, défini par ses modificateurs, et chaque plan a une seule fonction. C'est ce qui évite que les raccourcis se mélangent, et ça vous permet en général de deviner où se trouve quelque chose.

| Plan | Ce qui s'y trouve | Exemples |
| --- | --- | --- |
| `Super + key` | Le système : fenêtres, espaces de travail, dispositions et menus principaux | `Super + Space` menu Omarchy, `Super + W` fermer la fenêtre, `Super + F` plein écran |
| `Super + Shift + key` | Applications | `Super + Shift + B` navigateur, `Super + Shift + E` e-mail, `Super + Shift + N` éditeur |
| `Super + Ctrl + key` | Panneaux et menus système | `Super + Ctrl + A` audio, `Super + Ctrl + N` réseau, `Super + Ctrl + C` menu de capture |
| `Super + Ctrl + Alt + key` | Actions rapides et avis | `Super + Ctrl + Alt + T` afficher l'heure, `Super + Ctrl + Alt + B` batterie, `Super + Ctrl + Alt + C` capture d'écran |

Ajouter `Alt` à un raccourci vous donne une variante de la même chose, jamais quelque chose sans rapport :

- `Super + Shift + B` ouvre le navigateur ; `Super + Shift + Alt + B` ouvre une fenêtre privée
- `Super + Shift + E` ouvre l'e-mail ; `Super + Shift + Alt + E` en commence un nouveau
- `Super + F` passe en plein écran ; `Super + Alt + F` passe en pleine largeur
- `Super + Ctrl + C` ouvre le menu de capture ; `Super + Ctrl + Alt + C` saute le menu et fait une capture d'écran

Quand vous ajoutez un raccourci :

1. Choisissez le plan selon ce qu'il fait, puis choisissez la touche.
2. Ne déplacez pas un raccourci existant pour faire de la place. Trouvez une touche libre sur le bon plan.
3. Utilisez `Alt` uniquement pour une variante du raccourci sans `Alt`.

Quelques raccourcis enfreignent ces règles parce que c'est pratique. `Shift` avec une flèche ou `Tab` déplace ou inverse au lieu d'ouvrir une application, et `Print`, les touches multimédias, `Alt + Tab` et `Ctrl + Alt + Del` fonctionnent comme partout ailleurs. Ce sont des exceptions, pas des modèles à recopier.

Si un réglage par défaut ne vous convient pas (par exemple si vous voulez `Super + Shift + S` pour les captures d'écran comme sous Windows), reconfigurez-le dans _Setup > Keyboard > Keybindings_ du menu Omarchy.

## Navigation

Voir [fenêtres et espaces de travail](08-navigation.md) pour parcourir tout ça.

### Menus et aide

| Raccourci | Fonction |
| --- | --- |
| `Super + Space` | Menu Omarchy (applications et tout le reste) |
| `Super + Alt + Space` | Grille des applications |
| `Super + D` | Commencer ou arrêter de parler avec Omi (dites "stop" pour terminer) |
| `Super + Escape` | Menu système (suspendre, redémarrer, etc.) |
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
| `Super + T` | Basculer la fenêtre entre pavage/flottant |
| `Super + J` | Basculer la position de la fenêtre (horizontale/verticale) |
| `Super + O` | Faire passer la fenêtre détachée en sticky'n'floating |
| `Super + F` | Passer en plein écran |
| `Super + Alt + F` | Passer en pleine largeur |
| `Super + Ctrl + F` | Passer en plein écran à l'intérieur de la fenêtre |
| `Super + Arrow` | Déplacer le focus vers la fenêtre dans la direction de la flèche, en passant sur l'écran de ce côté au bord de l'écran |
| `Super + Shift + Arrow` | Échanger la fenêtre avec une autre dans la direction de la flèche, y compris une fenêtre sur l'écran de ce côté |
| `Super + Left Mouse` | Faire glisser la fenêtre |
| `Super + Right Mouse` | Redimensionner la fenêtre |
| `Alt + Tab` | Parcourir vers l'avant les fenêtres de l'espace de travail actif |
| `Alt + Shift + Tab` | Parcourir vers l'arrière les fenêtres de l'espace de travail actif |

### Dispositions

| Raccourci | Fonction |
| --- | --- |
| `Super + L` | Parcourir les dispositions dwindle, floating et scrolling |
| `Super + Alt + L` | Parcourir les dispositions dans l'ordre inverse |

### Espaces de travail

| Raccourci | Fonction |
| --- | --- |
| `Super + 1…9/0` | Aller à l'espace de travail indiqué (0 correspond à 10) sur l'écran qui a le focus |
| `Super + Tab` | Aller à l'espace de travail suivant sur l'écran qui a le focus |
| `Super + Shift + Tab` | Aller à l'espace de travail précédent sur l'écran qui a le focus |
| `Super + Ctrl + Tab` | Aller à l'espace de travail antérieur sur l'écran qui a le focus |
| `Super + Shift + 1…9/0` | Déplacer la fenêtre vers l'espace de travail sur l'écran qui a le focus |
| `Super + Shift + Alt + 1…9/0` | Déplacer la fenêtre vers l'espace de travail sur l'écran qui a le focus sans la suivre |
| `Super + Scroll Wheel` | Faire défiler les espaces de travail sur l'écran qui a le focus |
| `Super + S` | Afficher/masquer le scratchpad plein écran |
| `Super + Alt + S` | Déplacer la fenêtre vers le scratchpad plein écran |
| `Super + U` | Afficher ou masquer l'espace de travail des agents, où les agents travaillent sans vous gêner |
| `Super + the key above Tab` (accent grave sur les dispositions US) | Afficher/masquer la console Quake |
| `Super + Shift + the key above Tab` (accent grave sur les dispositions US) | Déplacer la fenêtre vers la console Quake |

Sur un pavé tactile, les balayages à trois et quatre doigts changent d'espace de travail, déplacent les fenêtres et ouvrent le menu et la console Quake ; voir [clavier, souris et pavé tactile](35-keyboard-mouse-trackpad.md) pour les gestes.

### Écrans et zoom

| Raccourci | Fonction |
| --- | --- |
| `Super + Shift + Ctrl + Arrows` | Déplacer la fenêtre vers l'écran dans cette direction |
| `Super + Shift + Alt + Arrows` | Déplacer l'espace de travail vers l'écran dans cette direction |
| `Ctrl + Alt + Tab`| Faire passer le focus à l'écran suivant |
| `Ctrl + Alt + Shift + Tab`| Faire passer le focus à l'écran précédent |
| `Super + /` | Passer à l'option suivante de mise à l'échelle de l'écran |
| `Super + Alt + /` | Passer à l'option précédente de mise à l'échelle de l'écran |
| `Super + Ctrl + Z` | Zoomer sur l'écran (répétez pour zoomer davantage) |
| `Super + Ctrl + Alt + Z` | Dézoomer complètement de l'écran |

### Redimensionnement des fenêtres

| Raccourci | Fonction |
| --- | --- |
| `Super + Minus` | Élargir la fenêtre vers la gauche |
| `Super + Equal` | Réduire la fenêtre vers la gauche |
| `Super + Shift + Minus` | Réduire la fenêtre vers le haut |
| `Super + Shift + Equal` | Élargir la fenêtre vers le bas |
| `Super + Alt + Minus/Equal` | Même redimensionnement par plus petits pas |
| `Super + Ctrl + Minus/Equal` | Même redimensionnement par plus grands pas |
| `Super + Alt + Home` | Enregistrer la largeur de la fenêtre |
| `Super + Home` | Restaurer la largeur de fenêtre enregistrée |

Le redimensionnement utilise les deux touches à droite de 0, quel que soit ce que votre clavier y affiche : `-` et `=` sur les claviers US, `+` et `´` sur les claviers danois et suédois, `+` et `\` sur les norvégiens, `ß` et `´` sur les allemands, `'` et `¡` sur les espagnols, et `-` et `^` sur les japonais (JIS). `Super + K` les affiche telles que votre clavier les imprime. Sur JIS, `Super + ^` correspond à `Super + Equal`, tandis que `Super + Shift + -` (qui tape `=`) correspond à `Super + Shift + Minus`. La mise à l'échelle de l'écran et le gestionnaire de mots de passe utilisent `/` ; sur les dispositions où `/` ne s'obtient qu'avec Shift, comme la plupart des dispositions européennes, ils utilisent à la place la touche à gauche de Shift droit (`-` sur les dispositions danoise et allemande).

### Groupes de fenêtres

| Raccourci | Fonction |
| --- | --- |
| `Super + G` | Activer/désactiver le regroupement de fenêtres |
| `Super + Alt + G` | Sortir la fenêtre du groupe |
| `Super + Alt + Tab` | Parcourir les fenêtres du groupe |
| `Super + Alt + Shift + Tab` | Parcourir les fenêtres du groupe vers l'arrière |
| `Super + Alt + Scroll Wheel` | Parcourir les fenêtres du groupe |
| `Super + Alt + 1/2/3/4/5` | Aller à une fenêtre précise du groupe |
| `Super + Alt + Arrow` | Déplacer la fenêtre dans un groupe dans la direction de la flèche, y compris un groupe sur l'écran de ce côté |
| `Super + Ctrl + Left/Right` | Naviguer entre les fenêtres d'un groupe en pavage |

## Contrôles système

| Raccourci                  | Fonction              |
| ----------------------- | --------------------- |
| `Super + Ctrl + A`           | Panneau audio    |
| `Super + Ctrl + B`           | Panneau Bluetooth    |
| `Super + Ctrl + N`           | Panneau Wi-Fi/réseau    |
| `Super + Ctrl + D`           | Panneau d'affichage    |
| `Super + Ctrl + P`           | Panneau d'alimentation    |
| `Super + Ctrl + X`           | Panneau des agents    |
| `Super + Ctrl + Alt + D`           | Panneau calendrier    |
| `Super + Ctrl + Alt + E`           | Panneau horloge mondiale    |
| `Super + Ctrl + 1-9`           | Afficher/masquer un panneau de la barre selon sa position    |
| `Super + Ctrl + S` | Menu de partage (via LocalSend) |
| `Super + Ctrl + C` | Menu de capture (capture d'écran, enregistrement, pipette à couleurs) |
| `Super + Ctrl + O` | Menu des bascules |
| `Super + Ctrl + H` | Menu matériel |
| `Super + Ctrl + E` | Sélecteur d'emoji |
| `Super + Ctrl + .` | Transcoder un média |
| `Super + Shift + Ctrl + A` | Lancer votre agent par défaut |
| `Power` key | Menu système |
| `Super + Shift + Copilot` key | Menu Omarchy |

## Réglages

| Raccourci                  | Fonction              |
| ----------------------- | --------------------- |
| `Shift + Brightness Up` | Luminosité maximale de l'écran |
| `Shift + Brightness Down` | Luminosité minimale de l'écran |
| `Alt + Brightness Up/Down` | Réglages précis de la luminosité par pas de 1 % |
| `Alt + Volume Up/Down` | Réglages précis du volume par pas de 1 % |
| `Keyboard Brightness Up/Down` | Rétroéclairage du clavier plus fort/plus faible |
| `Keyboard Backlight` | Parcourir les niveaux de rétroéclairage du clavier |
| `Ctrl + Brightness Up/Down` | Rétroéclairage du clavier plus fort/plus faible, sur les claviers sans touches dédiées |
| `Mic Mute` | Couper le microphone |
| `Shift + Mute` | Changer de sortie audio |
| `Touchpad Toggle` | Activer ou désactiver le pavé tactile |
| `Display` key | Parcourir les dispositions d'espace de travail |
| `Alt + Play` | Morceau suivant |
| `Alt + Shift + Play` | Morceau précédent |

## Lancement d'applications

| Raccourci                  | Fonction              |
| ----------------------- | --------------------- |
| `Super + Return`           | Terminal    |
| `Super + Alt + Return` | Terminal Tmux |
| `Super + Ctrl + Return` | Herdr (gestionnaire d'agents) |
| `Super + Shift + Return` or `Super + Shift + B`  | Navigateur    |
| `Super + Shift + Alt + B`           | Navigateur (privé/incognito)    |
| `Super + Shift + F`           | Gestionnaire de fichiers    |
| `Super + Shift + Alt + F`           | Gestionnaire de fichiers dans le cwd du terminal    |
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

Modifiez ou ajoutez des raccourcis dans _Setup > Keyboard > Keybindings_.

Sur l'édition Chine, les raccourcis des services qui ne fonctionnent pas en Chine continentale mènent à leurs équivalents locaux : `Super + Shift + A` ouvre DeepSeek, `Super + Shift + Alt + A` Qwen, `Super + Shift + Y` Bilibili, `Super + Shift + S` Amap, et `Super + Shift + X` Weibo. Les raccourcis Spotify, Signal, HEY, WhatsApp, Google Messages et Google Photos y restent non assignés.

## Presse-papiers universel

| Raccourci                  | Fonction              |
| ----------------------- | --------------------- |
| `Super + A`           | Tout sélectionner dans les applications qui prennent en charge `Ctrl + A`    |
| `Super + C`           | Copier    |
| `Super + X`           | Couper (pas dans le terminal)    |
| `Super + V`           | Coller    |
| `Super + Ctrl + V`           | Gestionnaire de presse-papiers    |

Ceux-ci fonctionnent partout, y compris dans le terminal. Voir [presse-papiers](11-unified-clipboard-history.md).

## Capture

| Raccourci              | Fonction                       |
| ------------------- | ------------------------------ |
| `Print Screen`            | Capture d'écran                      |
| `Super + Ctrl + Alt + C`            | Capture d'écran (la même capture, pour les claviers sans touche Print Screen) |
| `Super + Ctrl + C` | Menu de capture |
| `Alt + Print Screen`            | Enregistrement d'écran                     |
| `Super + Shift + Ctrl + Alt + C` | Enregistrement d'écran sans audio, sans passer par le menu (appuyez à nouveau pour arrêter) |
| `Super + Print Screen` | Pipette à couleurs |
| `Super + Ctrl + Print Screen` | Extraction de texte vers le presse-papiers |
| `Super + Alt + [` | Réduire l'incrustation webcam pendant l'enregistrement |
| `Super + Alt + ]` | Agrandir l'incrustation webcam pendant l'enregistrement |
| `Alt + Shift + L` | Copier l'URL actuelle depuis la webapp ou le navigateur |
| `Alt + Shift + D` | Télécharger la vidéo de la page actuelle dans `~/Videos` |
| `Alt + Space` | Démarrer/arrêter la dictée (nécessite _Setup > Dictation > Engine_) |
| `Right Alt` | Maintenir pour dicter (nécessite _Setup > Dictation > Engine_) |

Pour les enregistrements d'écran, le raccourci demande d'abord quel audio vous voulez, puis démarre l'enregistrement. Appuyez à nouveau pour arrêter. Voir [captures d'écran et enregistrement](14-screenshots-recording.md) pour les détails.

Toutes les options de capture sont aussi accessibles dans _Trigger > Capture_ du menu Omarchy (`Super + Space`).

## Notifications

| Raccourci                  | Fonction              |
| ----------------------- | --------------------- |
| `Super + ,` | Agir sur la dernière notification : l'ouvrir ou appuyer sur son seul bouton, choisir parmi ses options, ou la fermer quand elle n'en a aucune  |
| `Super + Shift + ,` | Fermer toutes les notifications |
| `Super + Ctrl + ,` | Contrôler les notifications au clavier  |
| `Super + Alt + ,` | Fermer la dernière notification  |
| `Super + Shift + Alt + ,` | Ouvrir l'historique des notifications  |
| `Super + Ctrl + Alt + ,` | Activer/désactiver le mode silencieux des notifications  |

## Style

| Raccourci                  | Fonction              |
| ----------------------- | --------------------- |
| `Super + Ctrl + T` | Choisir un nouveau thème (aussi `Super + Ctrl + Shift + Space`) |
| `Super + Ctrl + W` | Choisir l'arrière-plan du thème (aussi `Super + Ctrl + Space`) |
| `Super + Backspace` | Activer/désactiver la transparence d'une fenêtre |
| `Super + Ctrl + Backspace` | Activer/désactiver le format carré pour une seule fenêtre |

Ajoutez vos propres images d'arrière-plan avec _Appearance > Background > Install_ dans le menu Omarchy.

Toutes les options de style sont aussi accessibles dans _Appearance_ du menu Omarchy (`Super + Space`).

## Bascules

| Raccourci                  | Fonction              |
| ----------------------- | --------------------- |
| `Super + Ctrl + I` | Activer/désactiver le verrouillage en cas d'inactivité |
| `Super + Ctrl + Delete` | Allumer/éteindre l'écran de l'ordinateur portable |
| `Super + Ctrl + Alt + Delete` | Activer/désactiver la recopie de l'écran de l'ordinateur portable |
| `Super + Shift + Space` | Afficher/masquer la barre supérieure  |
| `Shift + Play` | Passer à la source multimédia suivante |
| `Super + Shift + Backspace` | Activer/désactiver les espaces entre les fenêtres |
| `Super + Ctrl + Alt + F` | Activer/désactiver le bureau plein écran (barre supérieure + espaces entre les fenêtres) |

## Rappels

| Raccourci                  | Fonction              |
| ----------------------- | --------------------- |
| `Super + Ctrl + R` | Définir un rappel  |
| `Super + Ctrl + Alt + R` | Voir tous les rappels  |
| `Super + Ctrl + Shift + R` | Effacer tous les rappels  |

## Avis

| Raccourci                  | Fonction              |
| ----------------------- | --------------------- |
| `Super + Ctrl + Alt + T` | Afficher l'heure en notification  |
| `Super + Ctrl + Alt + B` | Afficher la batterie en notification  |
| `Super + Ctrl + Alt + W` | Afficher/masquer la météo en notification  |

## Tmux

La plupart des raccourcis Tmux commencent par la touche préfixe : appuyez dessus, relâchez, puis appuyez sur la touche suivante. Le préfixe est `Ctrl + Space` (`Ctrl + B` fonctionne aussi). Vous pouvez modifier ces raccourcis dans `~/.config/tmux/tmux.conf`. Voir [terminal](25-terminal.md#tmux) pour savoir ce qu'est Tmux.

### Volets

| Raccourci                  | Fonction              |
| ----------------------- | --------------------- |
| `Prefix + v` | Diviser le volet à côté (vertical) |
| `Prefix + h` | Diviser le volet en dessous (horizontal) |
| `Prefix + x` | Fermer le volet |
| `Prefix + z` | Activer/désactiver le zoom du volet (plein écran) |
| `Alt + Return` | Diviser le volet en dessous (sans préfixe) |
| `Alt + Shift + Return` | Diviser le volet à côté (sans préfixe) |
| `Alt + Escape` | Fermer le volet (sans préfixe) |
| `Ctrl + Alt + Arrows` | Naviguer entre les volets |
| `Ctrl + Alt + Shift + Arrows` | Redimensionner les volets |

### Fenêtres

| Raccourci                  | Fonction              |
| ----------------------- | --------------------- |
| `Prefix + c` | Nouvelle fenêtre |
| `Prefix + k` | Fermer la fenêtre |
| `Prefix + r` | Renommer la fenêtre |
| `Alt + 1-9` | Aller à une fenêtre précise |
| `Alt + Arrow Left/Right` | Naviguer entre les fenêtres |
| `Alt + Shift + Arrow Left/Right` | Déplacer la fenêtre vers la gauche/la droite |

### Sessions

| Raccourci                  | Fonction              |
| ----------------------- | --------------------- |
| `Prefix + C` | Nouvelle session |
| `Prefix + K` | Fermer la session |
| `Prefix + R` | Renommer la session |
| `Prefix + N` | Session suivante |
| `Prefix + P` | Session précédente |
| `Alt + Arrow Up/Down` | Naviguer entre les sessions |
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

Ces fonctions doivent être exécutées dans une session Tmux. Voir [fonctions de disposition Tmux](25-terminal.md#tmux-layout-functions) pour voir à quoi chacune ressemble.

| Commande | Fonction |
| ------- | -------- |
| `tdl <ai> [<second_ai>]` | Créer une disposition de développement avec éditeur, IA et terminal |
| `tdlm <ai> [<second_ai>]` | Créer une disposition de développement par sous-répertoire |
| `tds` | Créer un carré de développement avec éditeur, surveillance de diff, terminal et opencode |
| `tsl <count> <command>` | Créer une disposition en essaim à plusieurs volets |

## Terminal Ghostty

Ghostty est l'un des [terminaux](25-terminal.md) que vous pouvez installer via _Install > Terminal_ dans le menu Omarchy.

| Raccourci                  | Fonction              |
| ----------------------- | --------------------- |
| `Ctrl + Shift + E` | Nouvelle division en dessous |
| `Ctrl + Shift + O` | Nouvelle division à côté |
| `Ctrl + Alt + Arrows` | Naviguer entre les divisions |
| `Super + Ctrl + Shift + Arrows` | Redimensionner la division de 10 lignes |
| `Super + Ctrl + Shift + Alt + Arrows` | Redimensionner la division de 100 lignes |
| `Ctrl + Shift + T` | Nouvel onglet  |
| `Ctrl + Shift + Arrows` | Naviguer entre les onglets |
| `Alt + Numbers` | Aller à un onglet précis |
| `Shift + Pg Up/Down` | Faire défiler l'historique |
| `Ctrl + Left mouse` | Ouvrir le lien dans le navigateur |

## Gestionnaire de fichiers

| Raccourci              | Fonction                       |
| ------------------- | ------------------------------ |
| `Ctrl + L`            | Aller à un chemin                     |
| `Space`               | Aperçu du fichier (les flèches naviguent) |
| `Alt + Up`       | Remonter dans le dossier parent        |

## Neovim (avec lazyvim)

### Navigation

| Raccourci                   | Fonction                        |
| ------------------------ | ------------------------------- |
| `Space`                    | Afficher les options de commande            |
| `Space Space`              | Ouvrir un fichier via la recherche floue      |
| `Space E`                  | Afficher/masquer la barre latérale                  |
| `Space G G`                | Afficher les contrôles git               |
| `Space S G`                | Rechercher dans le contenu des fichiers             |
| `Ctrl + W W`               | Passer de la barre latérale à l'éditeur |
| `Ctrl + Left/right arrow`  | Modifier la taille de la barre latérale          |
| `Shift + H`                      | Aller à l'onglet de fichier de gauche             |
| `Shift + L`                      | Aller à l'onglet de fichier de droite            |
| `Space B D`                | Fermer l'onglet de fichier                  |

### Dans la barre latérale

| Raccourci                   | Fonction                        |
| ------------------------ | ------------------------------- |
| `A`                        | Ajouter un nouveau fichier dans le répertoire parent      |
| `Shift + A`                | Ajouter un nouveau sous-répertoire dans le répertoire parent    |
| `D`                        | Supprimer le fichier/répertoire surligné     |
| `M`                        | Déplacer le fichier/répertoire surligné       |
| `R`                        | Renommer le fichier/répertoire surligné     |
| `?`                        | Afficher l'aide pour toutes les commandes      |

[Voir tous les raccourcis Neovim configurés par LazyVim](https://www.lazyvim.org/keymaps).

## Emojis rapides

Vous pouvez utiliser `Super + Ctrl + E` pour afficher un sélecteur d'emoji complet qui tape votre choix directement dans l'application où vous êtes, ou utiliser ces options d'accès rapide. Appuyez sur `Shift + CapsLock`, relâchez, puis tapez les deux touches suivantes.

| Raccourci       | EM | Indice       |
| ------------ | -- | ---------- |
| `Shift + CapsLock M S` | 😄 | sourire      |
| `Shift + CapsLock M C` | 😂 | pleurs        |
| `Shift + CapsLock M L` | 😍 | amour       |
| `Shift + CapsLock M V` | ✌️ | victoire    |
| `Shift + CapsLock M H` | ❤️ | cœur      |
| `Shift + CapsLock M Y` | 👍 | oui        |
| `Shift + CapsLock M N` | 👎 | non         |
| `Shift + CapsLock M F` | 🖕 | fuck       |
| `Shift + CapsLock M W` | 🤞 | souhait       |
| `Shift + CapsLock M R` | 🤘 | rock       |
| `Shift + CapsLock M K` | 😘 | baiser       |
| `Shift + CapsLock M E` | 🙄 | yeux levés    |
| `Shift + CapsLock M I` | 😉 | clin d'œil       |
| `Shift + CapsLock M P` | 🙏 | prière |
| `Shift + CapsLock M D` | 🤤 | bave      |
| `Shift + CapsLock M M` | 💰 | argent      |
| `Shift + CapsLock M X` | 🎉 | xellebrate |
| `Shift + CapsLock M 1` | 💯 | 100%       |
| `Shift + CapsLock M T` | 🥂 | trinquer      |
| `Shift + CapsLock M O` |👌 | ok |
| `Shift + CapsLock M G` |👋 | salutation |
| `Shift + CapsLock M A` |💪 | bras |
| `Shift + CapsLock M B` |🤯 | explosion |

## Complétions rapides

| Raccourci       | Complétion       |
| ------------ |  ---------- |
| `Shift + CapsLock Space Space` | — (tiret cadratin)   |
| `Shift + CapsLock Space N` | Votre nom (tel que saisi lors de la configuration)  |
| `Shift + CapsLock Space E` | Votre e-mail (tel que saisi lors de la configuration)  |

Vous pouvez en ajouter d'autres en modifiant `~/.XCompose`, puis en exécutant `omarchy restart xcompose` dans le terminal pour que les modifications soient prises en compte.
