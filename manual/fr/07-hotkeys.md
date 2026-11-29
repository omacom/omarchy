# Raccourcis clavier

Vous pouvez voir toutes les principales combinaisons de touches avec `Super + K` (les combinaisons Tmux avec `Super + Alt + K` et les combinaisons Herdr avec `Super + Ctrl + K`).

## Comment les raccourcis clavier sont organisés

Chaque raccourci clavier se trouve sur un plan, défini par ses modificateurs, et chaque plan a une seule fonction. C’est ce qui empêche les raccourcis de se confondre, et cela signifie que vous pouvez en général deviner où se trouve quelque chose.

| Plan | Ce qui s’y trouve | Exemples |
| --- | --- | --- |
| `Super + key` | Le système : fenêtres, espaces de travail, dispositions et menus principaux | `Super + Space` menu Omarchy, `Super + W` fermer la fenêtre, `Super + F` plein écran |
| `Super + Shift + key` | Applications | `Super + Shift + B` navigateur, `Super + Shift + E` e-mail, `Super + Shift + N` éditeur |
| `Super + Ctrl + key` | Panneaux et menus système | `Super + Ctrl + A` audio, `Super + Ctrl + N` réseau, `Super + Ctrl + C` menu de capture |
| `Super + Ctrl + Alt + key` | Actions rapides et avis | `Super + Ctrl + Alt + T` afficher l’heure, `Super + Ctrl + Alt + B` batterie, `Super + Ctrl + Alt + C` capture d’écran |

Ajouter `Alt` à un raccourci vous donne une variante de la même chose, jamais quelque chose sans rapport :

- `Super + Shift + B` ouvre le navigateur ; `Super + Shift + Alt + B` ouvre une fenêtre privée
- `Super + Shift + E` ouvre l’e-mail ; `Super + Shift + Alt + E` en commence un nouveau
- `Super + F` passe en plein écran ; `Super + Alt + F` passe en pleine largeur
- `Super + Ctrl + C` ouvre le menu de capture ; `Super + Ctrl + Alt + C` saute le menu et prend une capture d’écran

Lorsque vous ajoutez un raccourci :

1. Choisissez le plan selon ce qu’il fait, puis choisissez la touche.
2. Ne déplacez pas un raccourci existant pour faire de la place. Trouvez une touche libre sur le bon plan.
3. N’utilisez `Alt` que pour une variante du raccourci sans `Alt`.

Quelques raccourcis enfreignent ces règles parce que c’est pratique. `Shift` avec une flèche ou `Tab` déplace ou inverse au lieu d’ouvrir une application, et `Print`, les touches multimédias, `Alt + Tab` et `Ctrl + Alt + Del` fonctionnent comme partout ailleurs. Ce sont des exceptions, pas des modèles à copier.

Si un réglage par défaut ne vous convient pas (par exemple si vous voulez `Super + Shift + S` pour les captures d’écran comme sous Windows), réaffectez-le dans `~/.config/hypr/bindings.lua`.

## Navigation

| Raccourci | Fonction |
| ----------------------- | --------------------- |
| `Super + Space` | Menu Omarchy (applications et tout le reste) |
| `Super + Alt + Space` | Grille d’applications |
| `Super + Escape` | Menu système (mise en veille, redémarrage, etc.) |
| `Super + Ctrl + L` | Verrouiller l’ordinateur |
| `Super + W` or `Super + Q` | Fermer la fenêtre |
| `Ctrl + Alt + Del` | Fermer toutes les fenêtres |
| `Super + K` | Afficher tous les raccourcis clavier |
| `Super + Alt + K` | Afficher les raccourcis tmux |
| `Super + Ctrl + K` | Afficher les raccourcis herdr |
| `Super + M` | Réduire la fenêtre dans le dock |
| `Super + T` | Basculer la fenêtre entre mosaïque et flottante |
| `Super + J` | Basculer la position de la fenêtre (horizontale/verticale) |
| `Super + O` | Basculer la fenêtre détachée en mode épinglé et flottant |
| `Super + L` | Faire défiler les dispositions dwindle, flottante et scrolling |
| `Super + Alt + L` | Faire défiler les dispositions en sens inverse |
| `Super + P` | Basculer le style de fenêtre pseudo (naturel ou étiré) |
| `Super + F` | Passer en plein écran |
| `Super + Alt + F` | Passer en pleine largeur |
| `Super + Ctrl + F` | Passer en plein écran à l’intérieur de la fenêtre |
| `Super + 1…9/0` | Aller à un espace de travail précis (0 correspond à 10) sur le moniteur actif |
| `Super + Tab` | Aller à l’espace de travail suivant sur le moniteur actif |
| `Super + Shift + Tab` | Aller à l’espace de travail précédent sur le moniteur actif |
| `Super + Ctrl + Tab` | Aller à l’ancien espace de travail sur le moniteur actif |
| `Super + Shift + 1…9/0` | Déplacer la fenêtre vers un espace de travail sur le moniteur actif |
| `Super + Shift + Alt + 1…9/0` | Déplacer la fenêtre vers un espace de travail sur le moniteur actif sans la suivre |
| `Super + S` | Basculer le scratchpad complet |
| `Super + Alt + S` | Déplacer la fenêtre vers le scratchpad complet |
| `Super + the key above Tab` (grave on US layouts) | Basculer la console Quake |
| `Super + Shift + the key above Tab` (grave on US layouts) | Déplacer la fenêtre vers la console Quake |
| `Super + Shift + Ctrl + Arrows` | Déplacer la fenêtre vers le moniteur dans cette direction |
| `Super + Shift + Alt + Arrows` | Déplacer l’espace de travail vers le moniteur dans cette direction |
| `Super + Arrow` | Déplacer le focus vers la fenêtre dans la direction de la flèche, en passant au moniteur de ce côté au bord de l’écran |
| `Super + Shift + Arrow` | Échanger la fenêtre avec une autre dans la direction de la flèche, y compris une fenêtre sur le moniteur de ce côté |
| `Super + Minus` | Élargir la fenêtre vers la gauche |
| `Super + Equal` | Rétrécir la fenêtre vers la gauche |
| `Super + Shift + Minus` | Rétrécir la fenêtre vers le haut |
| `Super + Shift + Equal` | Élargir la fenêtre vers le bas |
| `Super + Alt + Minus/Equal` | Même redimensionnement par plus petits pas |
| `Super + Ctrl + Minus/Equal` | Même redimensionnement par plus grands pas |
| `Super + Alt + Home` | Enregistrer la largeur de la fenêtre |
| `Super + Home` | Restaurer la largeur de fenêtre enregistrée |
| `Super + Left Mouse` | Faire glisser la fenêtre |
| `Super + Right Mouse` | Redimensionner la fenêtre |
| `Super + Scroll Wheel` | Faire défiler les espaces de travail sur le moniteur actif |
| `Super + G` | Basculer le groupement de fenêtres |
| `Super + Alt + G` | Sortir la fenêtre du groupement |
| `Super + Alt + Tab` | Faire défiler les fenêtres du groupement |
| `Super + Alt + Shift + Tab` | Faire défiler les fenêtres du groupement en sens inverse |
| `Super + Alt + Scroll Wheel` | Faire défiler les fenêtres du groupement |
| `Super + Alt + 1/2/3/4/5` | Aller à une fenêtre précise du groupement |
| `Super + Alt + Arrow` | Déplacer la fenêtre dans le groupement dans la direction de la flèche, y compris une fenêtre sur le moniteur de ce côté |
| `Super + Ctrl + Left/Right` | Se déplacer entre les fenêtres à l’intérieur d’un groupe en mosaïque |
| `Super + Ctrl + Z` | Zoomer sur l’écran (répétez pour zoomer davantage) |
| `Super + Ctrl + Alt + Z` | Dézoomer complètement de l’écran |
| `Super + /` | Avancer dans les options de mise à l’échelle du moniteur |
| `Super + Alt + /` | Reculer dans les options de mise à l’échelle du moniteur |
| `Alt + Tab` | Faire défiler les fenêtres de l’espace de travail actif vers l’avant |
| `Alt + Shift + Tab` | Faire défiler les fenêtres de l’espace de travail actif vers l’arrière |
| `Ctrl + Alt + Tab` | Faire passer le focus d’un moniteur à l’autre vers l’avant |
| `Ctrl + Alt + Shift + Tab` | Faire passer le focus d’un moniteur à l’autre vers l’arrière |
| `Super + I` | Changer de langue de saisie (avec plusieurs dispositions ou méthodes de saisie) |
| `Super + Shift + I` | Revenir à la langue de saisie précédente |

Sur un pavé tactile, les balayages à trois et quatre doigts permettent de changer d’espace de travail, de déplacer des fenêtres et d’ouvrir le menu et la console Quake ; voir [clavier, souris et pavé tactile](34-keyboard-mouse-trackpad.md) pour les gestes.

Le redimensionnement utilise les deux touches à droite du 0, quelle que soit l’inscription sur votre clavier : `-` et `=` sur les claviers US, `+` et `´` sur les claviers danois et suédois, `+` et `\` sur les claviers norvégiens, `ß` et `´` sur les claviers allemands, `'` et `¡` sur les claviers espagnols, et `-` et `^` sur les claviers japonais (JIS). `Super + K` les affiche telles que votre clavier les imprime. Sur JIS, `Super + ^` correspond à `Super + Equal`, tandis que `Super + Shift + -` (qui tape `=`) correspond à `Super + Shift + Minus`. La mise à l’échelle du moniteur et le gestionnaire de mots de passe utilisent `/` ; sur les dispositions où `/` ne s’obtient qu’avec Shift, comme la plupart des dispositions européennes, ils utilisent à la place la touche à gauche de Shift droit (`-` sur les claviers danois et allemand).

## Contrôles système

| Raccourci | Fonction |
| ----------------------- | --------------------- |
| `Super + Ctrl + A` | Panneau audio |
| `Super + Ctrl + B` | Panneau Bluetooth |
| `Super + Ctrl + N` | Panneau Wi-Fi/réseau |
| `Super + Ctrl + D` | Panneau d’affichage |
| `Super + Ctrl + P` | Panneau d’alimentation |
| `Super + Ctrl + X` | Panneau des agents |
| `Super + Ctrl + Alt + D` | Panneau du calendrier |
| `Super + Ctrl + Alt + E` | Panneau de l’horloge mondiale |
| `Super + Ctrl + 1-9` | Basculer le panneau de la barre selon sa position |
| `Super + Ctrl + S` | Menu de partage (via LocalSend) |
| `Super + Ctrl + C` | Contrôles de capture (capture d’écran/enregistrement/sélecteur) |
| `Super + Ctrl + O` | Basculer le menu |
| `Super + Ctrl + H` | Menu matériel |
| `Super + Ctrl + E` | Sélecteur d’emoji |
| `Super + Ctrl + .` | Transcoder un média |
| `Super + Shift + Ctrl + A` | Lancer votre agent par défaut |
| `Power` key | Menu système |
| `Super + Shift + Copilot` key | Menu Omarchy |

## Réglages

| Raccourci | Fonction |
| ----------------------- | --------------------- |
| `Shift + Brightness Up` | Luminosité d’écran maximale |
| `Shift + Brightness Down` | Luminosité d’écran minimale |
| `Alt + Brightness Up/Down` | Réglages précis de la luminosité par pas de 1 % |
| `Alt + Volume Up/Down` | Réglages précis du volume par pas de 1 % |
| `Keyboard Brightness Up/Down` | Rétroéclairage du clavier plus fort/plus faible |
| `Keyboard Backlight` | Faire défiler les niveaux de rétroéclairage du clavier |
| `Ctrl + Brightness Up/Down` | Rétroéclairage du clavier plus fort/plus faible, sur les claviers sans touches dédiées |
| `Mic Mute` | Couper le microphone |
| `Shift + Mute` | Changer de sortie audio |
| `Touchpad Toggle` | Activer ou désactiver le pavé tactile |
| `Display` key | Faire défiler la disposition de l’espace de travail |
| `Alt + Play` | Piste suivante |
| `Alt + Shift + Play` | Piste précédente |

## Lancement d’applications

| Raccourci | Fonction |
| ----------------------- | --------------------- |
| `Super + Return` | Terminal |
| `Super + Alt + Return` | Terminal Tmux |
| `Super + Ctrl + Return` | Herdr (gestionnaire d’agents) |
| `Super + Shift + Return` or `Super + Shift + B` | Navigateur |
| `Super + Shift + Alt + B` | Navigateur (privé/incognito) |
| `Super + Shift + F` | Gestionnaire de fichiers |
| `Super + Shift + Alt + F` | Gestionnaire de fichiers dans le cwd du terminal |
| `Super + Shift + M` | Musique (Spotify) |
| `Super + Shift + Alt + M` | Musique (cliamp) |
| `Super + Shift + /` | Gestionnaire de mots de passe (1password) |
| `Super + Shift + Q` or `Calculator` key | Calculatrice (Omacalc) |
| `Super + Shift + D` | Docker (lazydocker, une fois installé) |
| `Super + Shift + T` | Activité (btop) |
| `Super + Shift + N` | Éditeur (Plain, ou celui que vous avez choisi par défaut) |
| `Super + Shift + C` | Calendrier ([HEY](https://hey.com/)) |
| `Super + Shift + E` | E-mail ([HEY](https://hey.com/)) |
| `Super + Shift + Alt + E` | Nouvel e-mail ([HEY](https://hey.com/)) |
| `Super + Shift + A` | IA (ChatGPT) |
| `Super + Shift + Alt + A` | IA (Grok) |
| `Super + Shift + G` | Messagerie (Signal) |
| `Super + Shift + P` | Google Photos |
| `Super + Shift + S` | Google Maps |
| `Super + Shift + Alt + G` | Messagerie (WhatsApp) |
| `Super + Shift + Ctrl + G` | Messagerie (Google) |
| `Super + Shift + O` | Obsidian |
| `Super + Shift + W` | Écriture (Omawrite) |
| `Super + Shift + X` | X |
| `Super + Shift + Alt + X` | X (nouvelle publication) |
| `Super + Shift + Y` | YouTube |

Modifiez ou ajoutez des combinaisons dans `~/.config/hypr/bindings.lua`.

## Presse-papiers universel

| Raccourci | Fonction |
| ----------------------- | --------------------- |
| `Super + A` | Tout sélectionner dans les applications qui prennent en charge `Ctrl + A` |
| `Super + C` | Copier |
| `Super + X` | Couper (pas dans le terminal) |
| `Super + V` | Coller |
| `Super + Ctrl + V` | Gestionnaire du presse-papiers |

En général sous Linux, il faut `Ctrl + Shift + C/V` pour copier-coller dans le terminal et `Ctrl + C/V` pour le faire partout ailleurs. Ces raccourcis de presse-papiers unifiés d’Omarchy fonctionnent partout.

## Capture

| Raccourci | Fonction |
| ------------------- | ------------------------------ |
| `Print Screen` | Capture d’écran |
| `Super + Ctrl + Alt + C` | Capture d’écran (la même capture, pour les claviers sans touche Print Screen) |
| `Super + Ctrl + C` | Menu de capture |
| `Alt + Print Screen` | Enregistrement d’écran |
| `Super + Shift + Ctrl + Alt + C` | Enregistrement d’écran sans audio, sans passer par le menu (appuyez à nouveau pour arrêter) |
| `Super + Print Screen` | Sélecteur de couleur |
| `Super + Ctrl + Print Screen` | Extraction de texte vers le presse-papiers |
| `Super + Alt + [` | Réduire la superposition de la webcam pendant l’enregistrement |
| `Super + Alt + ]` | Agrandir la superposition de la webcam pendant l’enregistrement |
| `Alt + Shift + L` | Copier l’URL actuelle depuis l’application web ou le navigateur |
| `Alt + Shift + D` | Télécharger la vidéo de la page actuelle dans `~/Videos` |
| `Alt + Space` | Démarrer/arrêter la dictée (nécessite _Setup > Defaults > Dictation_) |
| `Right Alt` | Maintenir pour dicter (nécessite _Setup > Defaults > Dictation_) |

Pour les enregistrements d’écran, le raccourci demande d’abord quel audio vous voulez, puis lance l’enregistrement. Appuyez à nouveau pour arrêter. Voir [captures d’écran et enregistrement](12-screenshots-recording.md) pour les détails.

Toutes les options de capture sont également accessibles sous _Trigger > Capture_ dans le menu Omarchy (`Super + Space`).

## Notifications

| Raccourci | Fonction |
| ----------------------- | --------------------- |
| `Super + ,` | Agir sur la dernière notification : l’ouvrir ou appuyer sur son unique bouton, choisir parmi ses options, ou la fermer quand elle n’en a aucun |
| `Super + Shift + ,` | Fermer toutes les notifications |
| `Super + Ctrl + ,` | Contrôler les notifications au clavier |
| `Super + Alt + ,` | Fermer la dernière notification |
| `Super + Shift + Alt + ,` | Ouvrir l’historique des notifications |
| `Super + Ctrl + Alt + ,` | Activer ou désactiver le silence des notifications |

## Style

| Raccourci | Fonction |
| ----------------------- | --------------------- |
| `Super + Ctrl + T` | Choisir un nouveau thème (également `Super + Ctrl + Shift + Space`) |
| `Super + Ctrl + W` | Choisir l’arrière-plan du thème (également `Super + Ctrl + Space`) |
| `Super + Backspace` | Basculer la transparence d’une fenêtre |
| `Super + Ctrl + Backspace` | Basculer l’aspect carré pour une fenêtre unique |

Les images d’arrière-plan supplémentaires se trouvent dans `~/.config/omarchy/backgrounds/<theme name>`. Également disponible via _Install > Style > Background_ dans le menu Omarchy.

Toutes les options de style sont également accessibles sous _Appearance_ dans le menu Omarchy (`Super + Space`).

## Bascules

| Raccourci | Fonction |
| ----------------------- | --------------------- |
| `Super + Ctrl + I` | Basculer le verrouillage en cas d’inactivité |
| `Super + Ctrl + Delete` | Allumer/éteindre l’écran de l’ordinateur portable |
| `Super + Ctrl + Alt + Delete` | Basculer la recopie de l’écran de l’ordinateur portable |
| `Super + Shift + Space` | Afficher/masquer la barre supérieure |
| `Shift + Mute` | Passer à la sortie audio suivante |
| `Shift + Play` | Passer à la source multimédia suivante |
| `Super + Shift + Backspace` | Afficher/masquer les écarts entre fenêtres |
| `Super + Ctrl + Alt + F` | Basculer le bureau plein écran (barre supérieure + écarts entre fenêtres) |

## Rappels

| Raccourci | Fonction |
| ----------------------- | --------------------- |
| `Super + Ctrl + R` | Définir un rappel |
| `Super + Ctrl + Alt + R` | Voir tous les rappels |
| `Super + Ctrl + Shift + R` | Effacer tous les rappels |

## Avis

| Raccourci | Fonction |
| ----------------------- | --------------------- |
| `Super + Ctrl + Alt + T` | Afficher l’heure en notification |
| `Super + Ctrl + Alt + B` | Afficher la batterie en notification |
| `Super + Ctrl + Alt + W` | Afficher/masquer la météo en notification |

## Tmux

La touche préfixe est `Ctrl + Space` (`Ctrl + B` fonctionne aussi). Vous pouvez modifier ces combinaisons dans `~/.config/tmux/tmux.conf`.

### Volets

| Raccourci | Fonction |
| ----------------------- | --------------------- |
| `Prefix + v` | Diviser le volet à côté (vertical) |
| `Prefix + h` | Diviser le volet en dessous (horizontal) |
| `Prefix + x` | Fermer le volet |
| `Prefix + z` | Basculer le zoom du volet (plein écran) |
| `Alt + Enter` | Diviser le volet en dessous (sans préfixe) |
| `Alt + Shift + Enter` | Diviser le volet à côté (sans préfixe) |
| `Alt + Escape` | Fermer le volet (sans préfixe) |
| `Ctrl + Alt + Arrows` | Se déplacer entre les volets |
| `Ctrl + Alt + Shift + Arrows` | Redimensionner les volets |

### Fenêtres

| Raccourci | Fonction |
| ----------------------- | --------------------- |
| `Prefix + c` | Nouvelle fenêtre |
| `Prefix + k` | Fermer la fenêtre |
| `Prefix + r` | Renommer la fenêtre |
| `Alt + 1-9` | Aller à une fenêtre précise |
| `Alt + Arrow Left/Right` | Se déplacer entre les fenêtres |
| `Alt + Shift + Arrow Left/Right` | Déplacer la fenêtre à gauche/droite |

### Sessions

| Raccourci | Fonction |
| ----------------------- | --------------------- |
| `Prefix + C` | Nouvelle session |
| `Prefix + K` | Fermer la session |
| `Prefix + R` | Renommer la session |
| `Prefix + N` | Session suivante |
| `Prefix + P` | Session précédente |
| `Alt + Arrow Up/Down` | Se déplacer entre les sessions |
| `Prefix + s` | Lister les sessions |
| `Prefix + d` | Se détacher de la session |

### Mode copie (style vi)

| Raccourci | Fonction |
| ----------------------- | --------------------- |
| `Prefix + [` | Entrer en mode copie |
| `v` | Commencer la sélection (en mode copie) |
| `y` | Copier la sélection (en mode copie) |

### Général

| Raccourci | Fonction |
| ----------------------- | --------------------- |
| `Prefix + q` | Recharger la configuration |
| `Prefix + ?` | Afficher les raccourcis Tmux |
| `Prefix + :` | Invite de commande |

### Fonctions de disposition Tmux

Ces fonctions doivent être exécutées à l’intérieur d’une session Tmux.

| Commande | Fonction |
| ------- | -------- |
| `tdl <ai> [<second_ai>]` | Créer une disposition de développement avec éditeur, IA et terminal |
| `tdlm <ai> [<second_ai>]` | Créer une disposition de développement par sous-répertoire |
| `tsl <count> <command>` | Créer une disposition en essaim multi-volets |

## Terminal Ghostty

Le terminal Ghostty s’installe en utilisant _Install > Terminal_ via le menu Omarchy.

| Raccourci | Fonction |
| ----------------------- | --------------------- |
| `Ctrl + Shift + E` | Nouvelle division en dessous |
| `Ctrl + Shift + O` | Nouvelle division à côté |
| `Ctrl + Alt + Arrows` | Se déplacer entre les divisions |
| `Super + Ctrl + Shift + Arrows` | Redimensionner la division de 10 lignes |
| `Super + Ctrl + Shift + Alt + Arrows` | Redimensionner la division de 100 lignes |
| `Ctrl + Shift + T` | Nouvel onglet |
| `Ctrl + Shift + Arrows` | Se déplacer entre les onglets |
| `Alt + Numbers` | Aller à un onglet précis |
| `Shift + Pg Up/Down` | Faire défiler l’historique |
| `Ctrl + Left mouse` | Ouvrir le lien dans le navigateur |

## Gestionnaire de fichiers

| Raccourci | Fonction |
| ------------------- | ------------------------------ |
| `Ctrl + L` | Aller au chemin |
| `Space` | Prévisualiser le fichier (les flèches naviguent) |
| `Alt + Up` | Remonter au dossier parent |

## Neovim (avec lazyvim)

### Navigation

| Raccourci | Fonction |
| ------------------------ | ------------------------------- |
| `Space` | Afficher les options de commande |
| `Space Space` | Ouvrir un fichier via la recherche floue |
| `Space E` | Afficher/masquer la barre latérale |
| `Space G G` | Afficher les contrôles Git |
| `Space S G` | Rechercher dans le contenu des fichiers |
| `Ctrl + W W` | Passer de la barre latérale à l’éditeur |
| `Ctrl + Left/right arrow` | Modifier la taille de la barre latérale |
| `Shift + H` | Aller à l’onglet de fichier de gauche |
| `Shift + L` | Aller à l’onglet de fichier de droite |
| `Space B D` | Fermer l’onglet de fichier |

### Dans la barre latérale

| Raccourci | Fonction |
| ------------------------ | ------------------------------- |
| `A` | Ajouter un nouveau fichier dans le dossier parent |
| `Shift + A` | Ajouter un nouveau sous-dossier dans le dossier parent |
| `D` | Supprimer le fichier/dossier surligné |
| `M` | Déplacer le fichier/dossier surligné |
| `R` | Renommer le fichier/dossier surligné |
| `?` | Afficher l’aide pour toutes les commandes |

[Voir tous les raccourcis Neovim configurés par LazyVim](https://www.lazyvim.org/keymaps).

## Emojis rapides

Vous pouvez utiliser `Super + Ctrl + E` pour afficher un sélecteur d’emoji complet qui placera la sélection dans le presse-papiers, ou vous pouvez utiliser ces options d’accès rapide.

| Raccourci | EM | Indice |
| ------------ | -- | ---------- |
| `Shift + CapsLock M S` | 😄 | smile |
| `Shift + CapsLock M C` | 😂 | cry |
| `Shift + CapsLock M L` | 😍 | love |
| `Shift + CapsLock M V` | ✌️ | victory |
| `Shift + CapsLock M H` | ❤️ | heart |
| `Shift + CapsLock M Y` | 👍 | yes |
| `Shift + CapsLock M N` | 👎 | no |
| `Shift + CapsLock M F` | 🖕 | fuck |
| `Shift + CapsLock M W` | 🤞 | wish |
| `Shift + CapsLock M R` | 🤘 | rock |
| `Shift + CapsLock M K` | 😘 | kiss |
| `Shift + CapsLock M E` | 🙄 | eyeroll |
| `Shift + CapsLock M I` | 😉 | wink |
| `Shift + CapsLock M P` | 🙏 | pray |
| `Shift + CapsLock M D` | 🤤 | drool |
| `Shift + CapsLock M M` | 💰 | money |
| `Shift + CapsLock M X` | 🎉 | xellebrate |
| `Shift + CapsLock M 1` | 💯 | 100% |
| `Shift + CapsLock M T` | 🥂 | toast |
| `Shift + CapsLock M O` |👌 | ok |
| `Shift + CapsLock M G` |👋 | greeting |
| `Shift + CapsLock M A` |💪 | arm |
| `Shift + CapsLock M B` |🤯 | blowing |

## Complétions rapides

| Raccourci | Complétion |
| ------------ |  ---------- |
| `Shift + CapsLock Space Space` | — (tiret cadratin) |
| `Shift + CapsLock Space N` | Votre nom (tel que saisi lors de la configuration) |
| `Shift + CapsLock Space E` | Votre e-mail (tel que saisi lors de la configuration) |

Vous pouvez en ajouter d’autres en modifiant `~/.XCompose`, puis en exécutant `omarchy restart xcompose` dans le terminal pour que les modifications soient prises en compte.
