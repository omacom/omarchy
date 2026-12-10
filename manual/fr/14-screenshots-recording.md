# Captures d'écran et enregistrement

Tout ce que vous pouvez capturer à l'écran dépend de la touche `Print Screen`. Une touche seule prend une image, et les modificateurs prennent un enregistrement, une couleur ou le texte à l'intérieur d'une région. Si votre clavier n'a pas du tout de touche `Print Screen`, `Super + Ctrl + Alt + C` prend la même capture d'écran, et `Super + Ctrl + C` ouvre l'ensemble sous forme de menu.

| Hotkey | Function |
| ------ | -------- |
| `Print Screen` | Capture d'écran |
| `Super + Ctrl + Alt + C` | Capture d'écran |
| `Alt + Print Screen` | Enregistrement d'écran (ou arrêter celui en cours) |
| `Super + Shift + Ctrl + Alt + C` | Enregistrement d'écran sans audio, sans passer par le menu (appuyez à nouveau pour arrêter) |
| `Super + Print Screen` | Pipette à couleurs |
| `Super + Ctrl + Print Screen` | Extraire le texte d'une région |
| `Super + Ctrl + C` | Menu de capture |
| `Super + Ctrl + .` | Transcoder une image ou une vidéo |

## Captures d'écran

Appuyez sur `Print Screen` (ou `Super + Ctrl + Alt + C`) et Omasnap, l'outil de capture d'écran d'Omarchy, capture le moniteur actif avant l'apparition de sa superposition, pour que rien ne bouge sous votre visée pendant que vous ciblez. Faites glisser pour délimiter une région libre, cliquez sur une fenêtre pour la capturer, ou cliquez sur un espace vide pour capturer tout le moniteur. Appuyez sur `S` avant de dessiner pour capturer une région défilante. Vous avez changé d'avis ? Appuyez à nouveau sur la même touche pour fermer Omasnap.

Après avoir sélectionné une zone, Omasnap enregistre la capture, la copie dans le presse-papiers et affiche une notification avec sa miniature, comme le fait un enregistrement d'écran sauvegardé. Choisissez Ouvrir pour afficher la capture enregistrée dans votre visionneuse d'images, ou Modifier pour l'annoter.

L'éditeur d'annotations peut dessiner des flèches, des lignes, des formes, des surlignages, des marqueurs numérotés, du texte et des masquages sécurisés. Il peut aussi recadrer ou découper une partie de l'image, en extraire le texte et ajouter un arrière-plan. Dans l'éditeur, appuyez sur `Return` pour copier et enregistrer le PNG terminé, sur `Ctrl + C` pour le copier sans l'enregistrer, ou sur `Ctrl + S` pour l'enregistrer sans le copier.

Les captures d'écran enregistrées atterrissent par défaut dans `~/Pictures/Screenshots`, avec un nom tel que `screenshot-2026-08-13_14-22-05-firefox.png`. Définissez la variable d'environnement `OMASNAP_SCREENSHOT_DIR` pour utiliser un autre répertoire. Consultez [la FAQ](51-faq.md) pour savoir où placer les variables d'environnement. Omasnap crée le répertoire lorsqu'il enregistre la première capture. Définissez `[output] autosave = false` dans `~/.config/omasnap/omasnap.conf` pour désactiver l'enregistrement automatique ; les captures sont alors seulement copiées, et affichées dans un aperçu pendant 7 secondes que vous pouvez maintenir à l'écran avec son bouton d'épinglage ou `Ctrl + P`.

Depuis le terminal, `omarchy screenshot` ouvre la même superposition, et vous pouvez choisir son mode de démarrage : `omarchy capture screenshot region`, `windows`, `fullscreen`, ou `scroll`. Un second argument `copy` ou `save` envoie la capture directement vers cette destination. Pour modifier avant la sortie, utilisez `omarchy screenshot --editor=overlay` pour un éditeur plein écran ou `omarchy screenshot --editor=window` pour une fenêtre séparée.

### Piloter le sélecteur au clavier

Pendant que la sélection est affichée, vous n'avez pas du tout besoin d'utiliser la souris :

| Key | Function |
| --- | -------- |
| `S` | Activer/désactiver le mode région défilante |
| `Super + Arrow keys` | Se déplacer entre les fenêtres en mode Fenêtre |
| `Return` | Capturer la fenêtre mise en évidence |
| `Ctrl + A` | Capturer tout le moniteur actif |
| `R` | Restaurer la dernière région dessinée dans cette session |
| `Esc` | Fermer Omasnap |

Ces raccourcis n'existent que pendant qu'Omasnap est ouvert, ils ne peuvent donc entrer en conflit avec quoi que ce soit dans votre propre configuration.

## Enregistrement d'écran

`Alt + Print Screen` ouvre _Trigger > Capture > Enregistrement d'écran_, qui vous demande ce que vous voulez sur la bande-son : aucun audio, l'audio du bureau, le bureau plus le microphone, ou le bureau plus le microphone plus la webcam. Cette dernière option ne s'affiche que si vous avez réellement une caméra branchée. Choisissez-en un et le sélecteur d'enregistrement d'Omarchy vous permet de faire glisser pour délimiter une région ou de cliquer sur une fenêtre ou un moniteur. Pour sauter le menu et enregistrer immédiatement sans audio, appuyez sur `Super + Shift + Ctrl + Alt + C`.

Le résultat est un MP4 dans `~/Videos`, nommé `screenrecording-2026-08-13_14-22-05.mp4`. Définissez `OMARCHY_SCREENRECORD_DIR` pour changer cela, mais notez que contrairement au répertoire des captures d'écran, celui-ci doit déjà exister, sinon l'enregistrement refuse de démarrer.

L'enregistrement repose sur gpu-screen-recorder, qui encode sur le GPU à 60fps et repasse sur le CPU s'il le faut. Tout ce qui dépasse la 4K est enregistré en 4K, pour que le fichier se lise partout. Sur les GPU qu'il ne prend pas en charge, comme ceux d'Apple Silicon, Omarchy enregistre à la place avec wf-recorder.

Pendant que vous enregistrez, un petit indicateur apparaît dans la barre supérieure. Cliquez dessus pour arrêter. Vous pouvez aussi arrêter en appuyant à nouveau sur `Alt + Print Screen`, ou avec l'entrée _Arrêter l'enregistrement d'écran_ sous _Trigger > Capture > Enregistrement d'écran_, qui n'apparaît que pendant qu'un enregistrement est réellement en cours.

L'arrêt fait un peu de ménage avant de vous remettre le fichier : la première image est rognée, et s'il y a de l'audio, son volume est uniformisé (à -14 LUFS) et le claquement tout au début est coupé. Ensuite, une notification apparaît avec une miniature de l'enregistrement. Choisissez _Ouvrir_ pour lire le fichier dans Omaview, ou _Couper_ pour le rogner dans Omacut.

### L'incrustation webcam

Quand vous enregistrez avec une webcam, la caméra apparaît sous forme de fenêtre portrait épinglée et recadrée dans le coin inférieur droit de ce que vous enregistrez. Si elle se trouve au-dessus de quelque chose dont vous avez besoin, redimensionnez-la à la volée :

| Hotkey | Function |
| ------ | -------- |
| `Super + Alt + [` | Réduire l'incrustation webcam |
| `Super + Alt + ]` | Agrandir l'incrustation webcam |

Il existe trois tailles (petite, moyenne et grande) et les raccourcis permettent de passer de l'une à l'autre. Moyenne est la valeur par défaut. Elles sont proportionnelles à l'enregistrement, donc la caméra occupe la même part du cadre que vous enregistriez un moniteur 1080p ou un moniteur 6K. Et si vous avez enregistré une région plutôt qu'un écran entier, l'incrustation s'ancre au coin de cette région plutôt qu'à celui du moniteur, pour rester à l'intérieur de la capture.

Vous pouvez aussi l'appeler directement avec `omarchy capture webcam resize small`, ou `reset` pour revenir à la taille moyenne.

## Partager votre écran dans un appel

Quand vous appuyez sur le bouton de partage dans un appel vidéo, que ce soit dans Google Meet, Zoom, Teams ou Slack dans le navigateur ou en tant qu'application web, Omarchy ouvre son propre sélecteur et demande ce que l'autre partie doit voir. Il suit votre thème et affiche un aperçu de chaque choix.

1. Lancez le partage depuis l'appel, de la même façon que sur n'importe quel autre système.
2. Choisissez quoi partager : l'un de vos écrans (c'est l'onglet sur lequel le sélecteur s'ouvre), une seule fenêtre, ou une région que vous délimitez en faisant glisser.
3. Cliquez sur l'aperçu. Un seul clic suffit.

Arrêtez le partage depuis l'appel lui-même.

Le même sélecteur s'affiche pour toute autre application qui demande à capturer votre écran.

## Texte, codes QR et couleurs

`Super + Ctrl + Print Screen` sélectionne une région et place le texte qu'elle contient dans le presse-papiers. C'est couvert dans [l'extraction de texte](15-text-extraction-dictation.md#text-extraction).

_Trigger > Capture > Code QR_ fait le même tour pour les codes QR. Sélectionnez la région contenant le code, et la valeur décodée va dans le presse-papiers. Il ne recherche que les codes QR, pas les autres codes-barres.

La valeur décodée va dans le presse-papiers et nulle part ailleurs. Elle n'est pas affichée, elle n'est pas dans la notification, et elle ne reste pas dans [l'historique du presse-papiers](11-unified-clipboard-history.md#clipboard-history). Les codes QR transportent couramment des secrets, comme le code de configuration de l'authentification à deux facteurs, et vous ne voulez pas de cela dans un journal. Le collage fonctionne toujours très bien.

`Super + Print Screen` (ou _Trigger > Capture > Couleur_) transforme le curseur en pipette. Cliquez sur n'importe quoi à l'écran et la couleur atterrit dans le presse-papiers. Appuyez à nouveau sur le raccourci pour annuler sans rien prélever.

## Transcoder avant de partager

Un enregistrement d'écran 4K ou un HEIC brut provenant de votre téléphone est souvent trop gros pour être simplement envoyé. `Super + Ctrl + .` (ou _Trigger > Transcoder_) règle cela. Il vous propose un sélecteur de fichier à recherche floue sur `~/Pictures` et `~/Videos`, puis vous demande un format et une taille.

Les images passent en jpg ou png en qualité haute, moyenne ou basse, qui limitent la largeur à 3160, 2160 et 1080 pixels. Les vidéos passent en mp4 ou en gif animé en 4k, 1080p ou 720p. Le fichier converti est écrit à côté de l'original avec la résolution dans le nom (`demo-1080p.mp4`), et le chemin est copié dans le presse-papiers sous forme d'URI de fichier, pour que vous puissiez le coller directement dans une application qui accepte les dépôts de fichiers.

Cela fonctionne aussi depuis le terminal, si vous savez déjà ce que vous voulez : `omarchy transcode ~/Videos/demo.mov mp4 1080p`. Il y a aussi `omarchy transcode ascii`, qui transforme une image en art ASCII. Celui-là sert surtout pour le [branding](42-branding.md).

## L'envoyer quelque part

Une fois que vous avez le fichier, `Super + Ctrl + S` ouvre le menu Partager et l'envoie à un autre appareil de votre réseau via LocalSend. Consultez [LocalSend](20-guis.md#localsend) pour cela.
