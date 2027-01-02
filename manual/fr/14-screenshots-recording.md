# Captures d'écran et enregistrement

Tout ce que vous pouvez capturer à l'écran dépend de la touche `Print Screen`. La touche seule prend une photo, et les modificateurs prennent un enregistrement, une couleur ou le texte à l'intérieur d'une région. Si votre clavier n'a pas du tout de touche `Print Screen`, `Super + Ctrl + Alt + C` prend la même capture d'écran, et `Super + Ctrl + C` ouvre l'ensemble sous forme de menu.

| Raccourci clavier | Fonction |
| ------ | -------- |
| `Print Screen` | Capture d'écran |
| `Super + Ctrl + Alt + C` | Capture d'écran |
| `Alt + Print Screen` | Enregistrement d'écran (ou arrêter celui qui est en cours) |
| `Super + Shift + Ctrl + Alt + C` | Enregistrement d'écran sans audio, en sautant le menu (appuyez à nouveau pour arrêter) |
| `Super + Print Screen` | Pipette à couleurs |
| `Super + Ctrl + Print Screen` | Extraire le texte d'une région |
| `Super + Ctrl + C` | Menu de capture |
| `Super + Ctrl + .` | Transcoder une image ou une vidéo |

## Captures d'écran

Appuyez sur `Print Screen` (ou `Super + Ctrl + Alt + C`) et Omasnap, l'outil de capture d'écran d'Omarchy, capture le moniteur qui a le focus avant que sa superposition n'apparaisse, donc rien ne bouge sous vous pendant que vous visez. Faites glisser pour délimiter une région libre, cliquez sur une fenêtre pour la capturer, ou cliquez sur un espace vide pour capturer tout le moniteur. Appuyez sur `S` avant de dessiner pour capturer une région défilante. Vous avez changé d'avis ? Appuyez à nouveau sur la même touche pour fermer Omasnap.

Après avoir sélectionné une zone, Omasnap enregistre la capture, la copie dans le presse-papiers et affiche une notification avec sa miniature, comme le fait un enregistrement d'écran enregistré. Choisissez Ouvrir pour voir l'image enregistrée dans votre visionneuse d'images, ou Modifier pour l'annoter.

L'éditeur d'annotations peut dessiner des flèches, des lignes, des formes, des surlignages, des marqueurs numérotés, du texte et des masquages sécurisés. Il peut aussi rogner ou découper une partie de l'image, extraire son texte et ajouter un arrière-plan. Dans l'éditeur, appuyez sur `Return` pour copier et enregistrer le PNG final, sur `Ctrl + C` pour le copier sans l'enregistrer, ou sur `Ctrl + S` pour l'enregistrer sans le copier.

Les captures d'écran enregistrées atterrissent par défaut dans `~/Pictures/Screenshots`, avec un nom tel que `screenshot-2026-08-13_14-22-05-firefox.png`. Définissez la variable d'environnement `OMASNAP_SCREENSHOT_DIR` pour utiliser un autre répertoire. Consultez [la FAQ](51-faq.md) pour savoir où mettre les variables d'environnement. Omasnap crée le répertoire lorsqu'il enregistre la première capture. Définissez `[output] autosave = false` dans `~/.config/omasnap/omasnap.conf` pour désactiver l'enregistrement automatique ; les captures sont alors seulement copiées, et affichées dans un aperçu pendant 7 secondes que vous pouvez garder à l'écran avec son bouton d'épingle ou `Ctrl + P`.

Depuis le terminal, `omarchy screenshot` ouvre la même superposition, et vous pouvez choisir son mode de départ : `omarchy capture screenshot region`, `windows`, `fullscreen`, ou `scroll`. Un deuxième argument `copy` ou `save` envoie la capture directement vers cette destination. Pour modifier avant la sortie, utilisez `omarchy screenshot --editor=overlay` pour un éditeur plein écran ou `omarchy screenshot --editor=window` pour une fenêtre séparée.

### Piloter le sélecteur au clavier

Pendant que la sélection est affichée, vous n'avez pas du tout à utiliser la souris :

| Touche | Fonction |
| --- | -------- |
| `S` | Activer/désactiver le mode région défilante |
| `Super + Arrow keys` | Se déplacer entre les fenêtres en mode Fenêtre |
| `Return` | Capturer la fenêtre mise en surbrillance |
| `Ctrl + A` | Capturer tout le moniteur qui a le focus |
| `R` | Restaurer la dernière région dessinée dans cette session |
| `Esc` | Fermer Omasnap |

Ces liaisons n'existent que pendant qu'Omasnap est ouvert, donc elles ne peuvent pas entrer en conflit avec quoi que ce soit dans votre propre configuration.

## Enregistrement d'écran

`Alt + Print Screen` ouvre _Trigger > Capture > Screenrecord_, qui demande ce que vous voulez sur la bande-son : aucun audio, l'audio du bureau, le bureau plus le microphone, ou le bureau plus le microphone plus la webcam. Cette dernière option n'apparaît que si vous avez réellement une caméra branchée. Choisissez une option et le sélecteur d'enregistrement d'Omarchy vous permet de faire glisser pour délimiter une région ou de cliquer sur une fenêtre ou un moniteur. Pour sauter le menu et enregistrer sans audio immédiatement, appuyez sur `Super + Shift + Ctrl + Alt + C`.

Le résultat est un MP4 dans `~/Videos`, nommé `screenrecording-2026-08-13_14-22-05.mp4`. Définissez `OMARCHY_SCREENRECORD_DIR` pour changer cela, mais notez que, contrairement au répertoire des captures d'écran, celui-ci doit déjà exister, sinon l'enregistrement refuse de démarrer.

L'enregistrement repose sur gpu-screen-recorder, qui encode sur le GPU à 60fps et bascule sur le CPU s'il le faut. Tout ce qui dépasse la 4K est enregistré en 4K, donc le fichier se lit partout. Sur les GPU qu'il ne prend pas en charge, comme ceux d'Apple Silicon, Omarchy enregistre à la place avec wf-recorder.

Pendant que vous enregistrez, un petit indicateur apparaît dans la barre supérieure. Cliquez dessus pour arrêter. Vous pouvez aussi arrêter avec `Alt + Print Screen` à nouveau, ou avec l'entrée _Stop Screenrecording_ sous _Trigger > Capture > Screenrecord_, qui n'apparaît que pendant qu'un enregistrement est réellement en cours.

L'arrêt fait un peu de ménage avant de vous remettre le fichier : la première image est rognée, et s'il y a de l'audio, son volume est uniformisé (à -14 LUFS) et le pop tout au début est coupé. Ensuite, une notification apparaît avec une miniature tirée de l'enregistrement. Choisissez _Open_ pour lire le fichier dans Omaview, ou _Cut_ pour le rogner dans Omacut.

### Raccourcis visibles

Vous faites un screencast ? Activez _Trigger > Toggle > Visible Hotkeys On_ (ou lancez `omarchy toggle visible-hotkeys`), et chaque raccourci que vous appuyez s'affiche à l'écran sous forme d'une rangée de touches. Seules les combinaisons avec `Super`, `Ctrl` ou `Alt` sont affichées, jamais ce que vous tapez, donc un mot de passe ne se retrouvera pas dans l'enregistrement. _Visible Hotkeys Off_ au même endroit le désactive à nouveau.

### La superposition de la webcam

Quand vous enregistrez avec une webcam, la caméra apparaît comme une fenêtre portrait épinglée et rognée dans le coin inférieur droit de ce que vous enregistrez. Si elle se trouve par-dessus quelque chose dont vous avez besoin, redimensionnez-la à la volée :

| Raccourci clavier | Fonction |
| ------ | -------- |
| `Super + Alt + [` | Réduire la superposition de la webcam |
| `Super + Alt + ]` | Agrandir la superposition de la webcam |

Il existe trois tailles (petite, moyenne et grande) et les raccourcis passent de l'une à l'autre. Moyenne est la taille par défaut. Elles sont proportionnelles à l'enregistrement, donc la caméra occupe la même part du cadre que vous enregistriez un moniteur 1080p ou un moniteur 6K. Et si vous avez enregistré une région plutôt qu'un écran entier, la superposition s'ancre au coin de cette région plutôt qu'à celui du moniteur, donc elle reste à l'intérieur du champ.

Vous pouvez aussi l'appeler directement avec `omarchy capture webcam resize small`, ou `reset` pour revenir à moyenne.

## Partager votre écran dans un appel

Quand vous appuyez sur le bouton de partage dans un appel vidéo, que ce soit dans Google Meet, Zoom, Teams ou Slack dans le navigateur ou en tant qu'application web, Omarchy ouvre son propre sélecteur et demande ce que l'autre côté doit voir. Il suit votre thème et affiche un aperçu de chaque choix.

1. Commencez le partage depuis l'appel, de la même manière que vous le feriez sur n'importe quel autre système.
2. Choisissez quoi partager : l'un de vos écrans (c'est l'onglet sur lequel le sélecteur s'ouvre), une seule fenêtre, ou une région que vous délimitez en faisant glisser.
3. Cliquez sur l'aperçu. Un seul clic suffit.

Arrêtez le partage depuis l'appel lui-même.

Le même sélecteur s'affiche pour toute autre application qui demande à capturer votre écran.

## Texte, codes QR et couleurs

`Super + Ctrl + Print Screen` sélectionne une région et met le texte qu'elle contient dans le presse-papiers. C'est couvert dans [extraction de texte](15-text-extraction-dictation.md#text-extraction).

_Trigger > Capture > QR Code_ fait le même tour pour les codes QR. Sélectionnez la région contenant le code, et la valeur décodée va dans le presse-papiers. Il ne cherche que les codes QR, pas les autres codes-barres.

La valeur décodée va dans le presse-papiers et nulle part ailleurs. Elle n'est pas affichée, elle n'est pas dans la notification, et elle ne reste pas dans [l'historique du presse-papiers](11-unified-clipboard-history.md#clipboard-history). Les codes QR transportent couramment des secrets, comme le code de configuration de l'authentification à deux facteurs, et vous ne voulez pas de cela dans un journal. Le collage fonctionne toujours très bien.

`Super + Print Screen` (ou _Trigger > Capture > Color_) transforme le curseur en pipette. Cliquez sur n'importe quoi à l'écran et la couleur atterrit dans le presse-papiers. Appuyez à nouveau sur le raccourci pour revenir en arrière sans rien prélever.

## Transcoder avant de partager

Un enregistrement d'écran 4K ou un HEIC brut venant de votre téléphone est souvent trop gros pour être simplement envoyé. `Super + Ctrl + .` (ou _Trigger > Transcode_) règle cela. Il vous propose un sélecteur de fichiers à recherche floue sur `~/Pictures` et `~/Videos`, puis demande un format et une taille.

Les images vont en jpg ou png en haute, moyenne ou basse, ce qui limite la largeur à 3160, 2160 et 1080 pixels. Les vidéos vont en mp4 ou en gif animé en 4k, 1080p ou 720p. Le fichier converti est écrit à côté de l'original avec la résolution dans le nom (`demo-1080p.mp4`), et le chemin est copié dans le presse-papiers sous forme d'URI de fichier, donc vous pouvez le coller directement dans une application qui accepte les dépôts de fichiers.

Cela fonctionne aussi depuis le terminal, si vous savez déjà ce que vous voulez : `omarchy transcode ~/Videos/demo.mov mp4 1080p`. Il y a aussi `omarchy transcode ascii`, qui transforme une image en art ASCII. Celui-là est surtout pour [l'image de marque](42-branding.md).

### Agrandissement et transcription

Deux commandes supplémentaires utilisent des [modèles locaux](32-ai.md#local-models), donc rien ne quitte votre machine :

- `omarchy media upscale photo.png --5k` agrandit une image, et l'enregistre à côté de l'original. Configurez d'abord le modèle avec `omarchy models use best upscale`.
- `omarchy media transcribe meeting.m4a` affiche ce qui est dit dans un enregistrement ou une vidéo, et `omarchy media transcribe talk.mp4 -o talk.srt` crée des sous-titres. Configurez d'abord le modèle avec `omarchy models use best voice`.

## L'envoyer quelque part

Une fois que vous avez le fichier, `Super + Ctrl + S` ouvre le menu Share et l'envoie à un autre appareil de votre réseau via LocalSend. Consultez [LocalSend](20-guis.md#localsend) pour cela.
