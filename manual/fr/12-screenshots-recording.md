# Captures d'écran et enregistrement

Tout ce que vous pouvez capturer à l'écran est rattaché à la touche Print Screen. La touche seule prend une photo, et les modificateurs prennent un enregistrement, une couleur, ou le texte à l'intérieur d'une région. Si votre clavier n'a pas du tout de touche Print Screen, `Super + Ctrl + Alt + C` prend la même capture d'écran, et `Super + Ctrl + C` ouvre l'ensemble sous forme de menu.

| Touche de raccourci | Fonction |
| ------ | -------- |
| `Print Screen` | Capture d'écran |
| `Super + Ctrl + Alt + C` | Capture d'écran |
| `Alt + Print Screen` | Enregistrement d'écran (ou arrêter celui en cours) |
| `Super + Shift + Ctrl + Alt + C` | Enregistrement d'écran sans audio, sans passer par le menu (appuyez à nouveau pour arrêter) |
| `Super + Print Screen` | Sélecteur de couleur |
| `Super + Ctrl + Print Screen` | Extraire le texte d'une région |
| `Super + Ctrl + C` | Menu de capture |
| `Super + Ctrl + .` | Transcoder une image ou une vidéo |

## Captures d'écran

Appuyez sur `Print Screen` (ou `Super + Ctrl + Alt + C`) et Omasnap capture le moniteur actif avant que son overlay n'apparaisse, donc rien ne bouge sous vous pendant que vous visez. Tracez une région libre en faisant glisser, cliquez sur une fenêtre pour la capturer, ou cliquez sur un espace vide pour capturer tout le moniteur. Appuyez sur `S` avant de tracer pour capturer une région défilante. Vous avez changé d'avis ? Appuyez à nouveau sur la même touche pour fermer Omasnap.

Après avoir sélectionné une zone, Omasnap enregistre la capture, la copie dans le presse-papiers et affiche une notification avec sa miniature, comme le fait un enregistrement d'écran sauvegardé. Choisissez Open pour voir la capture enregistrée dans votre visionneuse d'images, ou Edit pour l'annoter.

L'éditeur d'annotations peut dessiner des flèches, des lignes, des formes, des surlignements, des marqueurs numérotés, du texte et des masquages sécurisés ; recadrer ou découper une partie de l'image ; extraire son texte par OCR ; et ajouter un arrière-plan. Dans l'éditeur, appuyez sur `Enter` pour copier et enregistrer le PNG final, `Ctrl + C` pour le copier sans l'enregistrer, ou `Ctrl + S` pour l'enregistrer sans le copier.

Les captures d'écran enregistrées arrivent dans `~/Pictures/Screenshots` par défaut, avec un nom tel que `screenshot-2026-08-13_14-22-05-firefox.png`. Définissez `OMASNAP_SCREENSHOT_DIR` pour utiliser un autre répertoire — voir [la FAQ](46-faq.md) pour savoir où placer les variables d'environnement de session. Omasnap crée le répertoire lorsqu'il enregistre la première capture. Définissez `[output] autosave = false` dans `~/.config/omasnap/omasnap.conf` pour désactiver l'enregistrement automatique ; les captures sont alors uniquement copiées, et affichées dans un aperçu pendant 7 secondes que vous pouvez garder à l'écran avec son bouton d'épingle ou `Ctrl + P`.

Depuis le terminal, `omarchy screenshot` ouvre le même overlay, et vous pouvez choisir son mode de départ : `omarchy capture screenshot region`, `windows`, `fullscreen`, ou `scroll`. Un deuxième argument de `copy` ou `save` envoie la capture directement vers cette destination. Pour modifier avant la sortie, utilisez `omarchy screenshot --editor=overlay` pour un éditeur plein écran ou `omarchy screenshot --editor=window` pour une fenêtre séparée.

### Piloter le sélecteur au clavier

Pendant que la sélection est affichée, vous n'avez pas du tout besoin d'utiliser la souris :

| Touche | Fonction |
| --- | -------- |
| `S` | Basculer le mode région défilante |
| `Super + Arrow keys` | Se déplacer parmi les fenêtres en mode Fenêtre |
| `Return` | Capturer la fenêtre mise en surbrillance |
| `Ctrl + A` | Capturer tout le moniteur actif |
| `R` | Restaurer la dernière région tracée dans cette session |
| `Esc` | Fermer Omasnap |

Ces raccourcis n'existent que pendant qu'Omasnap est ouvert, donc ils ne peuvent entrer en conflit avec rien dans votre propre configuration.

## Enregistrement d'écran

`Alt + Print Screen` ouvre _Trigger > Capture > Screenrecord_, qui demande ce que vous voulez sur la bande-son : aucun audio, audio du bureau, bureau plus microphone, ou bureau plus microphone plus webcam. Cette dernière option ne s'affiche que si vous avez réellement une caméra branchée. Choisissez-en une et le sélecteur d'enregistrement d'Omarchy vous permet de tracer une région ou de cliquer sur une fenêtre ou un moniteur. Pour sauter le menu et enregistrer sans audio immédiatement, appuyez sur `Super + Shift + Ctrl + Alt + C`.

L'enregistrement repose sur gpu-screen-recorder, qui encode sur le GPU à 60fps et repasse sur le CPU s'il le faut. Tout ce qui dépasse la 4K est enregistré en 4K, pour que le fichier se lise partout. Sur les GPU qu'il ne prend pas en charge, comme ceux d'Apple Silicon, Omarchy enregistre avec wf-recorder à la place. Le résultat est un MP4 dans `~/Videos`, nommé `screenrecording-2026-08-13_14-22-05.mp4`. Définissez `OMARCHY_SCREENRECORD_DIR` pour changer cela — mais notez que, contrairement au répertoire des captures d'écran, celui-ci doit déjà exister, sinon l'enregistrement refuse de démarrer.

Pendant l'enregistrement, un petit indicateur s'affiche dans la barre. Cliquez dessus pour arrêter. Vous pouvez aussi arrêter avec `Alt + Print Screen` à nouveau, ou avec l'entrée _Stop Screenrecording_ sous _Trigger > Capture > Screenrecord_, qui n'apparaît que pendant qu'un enregistrement est réellement en cours.

L'arrêt fait un peu de ménage avant de vous remettre le fichier : la première image est rognée, et s'il y a de l'audio, il est normalisé à -14 LUFS avec le pop de capture PipeWire tout au début coupé. Ensuite, une notification apparaît avec une miniature tirée de l'enregistrement. Choisissez _Open_ pour lire le fichier dans Omaview, ou _Cut_ pour le rogner dans Omacut.

### L'overlay de la webcam

Quand vous enregistrez avec une webcam, la caméra apparaît comme une fenêtre portrait épinglée et recadrée dans le coin inférieur droit de ce que vous enregistrez. Si elle est par-dessus quelque chose dont vous avez besoin, redimensionnez-la à la volée :

| Touche de raccourci | Fonction |
| ------ | -------- |
| `Super + Alt + [` | Réduire l'overlay de la webcam |
| `Super + Alt + ]` | Agrandir l'overlay de la webcam |

Il existe trois tailles — petite, moyenne et grande — et les raccourcis passent de l'une à l'autre. La moyenne est celle par défaut. Elles sont proportionnelles à l'enregistrement, donc la caméra occupe la même part de l'image que vous enregistriez un moniteur 1080p ou un moniteur 6K. Et si vous avez enregistré une région plutôt qu'un écran entier, l'overlay s'ancre au coin de cette région plutôt qu'à celui du moniteur, donc il reste dans le champ.

Vous pouvez aussi l'appeler directement avec `omarchy-capture-webcam-resize small`, ou `reset` pour revenir à la taille moyenne.

## Texte, codes QR et couleurs

`Super + Ctrl + Print Screen` sélectionne une région et en extrait le texte par OCR vers le presse-papiers. C'est couvert correctement dans [Extraction de texte et dictée](11-text-extraction-dictation.md).

_Trigger > Capture > QR Code_ fait la même astuce pour les codes QR. Sélectionnez la région contenant le code, et la valeur décodée va dans le presse-papiers. Il ne cherche que les codes QR — le contenu d'écran dense a tendance à être faussement détecté comme un code-barres sinon. Bon à savoir : la valeur décodée va dans le presse-papiers et nulle part ailleurs. Elle n'est pas affichée, elle n'est pas dans la notification, et elle est marquée comme sensible pour ne pas rester dans [l'historique du presse-papiers](08-unified-clipboard-history.md). Les codes QR transportent régulièrement des secrets — l'URI `otpauth://` derrière un code de configuration 2FA, par exemple — et vous ne voulez pas de ça dans un journal. Le collage fonctionne toujours très bien.

`Super + Print Screen` (ou _Trigger > Capture > Color_) transforme le curseur en pipette. Cliquez sur n'importe quoi à l'écran et la couleur arrive dans le presse-papiers. Appuyez à nouveau sur le raccourci pour revenir en arrière sans rien choisir.

## Transcoder avant de partager

Un enregistrement d'écran 4K ou un HEIC brut sorti de votre téléphone est souvent trop gros pour être simplement envoyé. `Super + Ctrl + .` (ou _Trigger > Transcode_) corrige ça. Il vous propose un sélecteur de fichiers flou sur `~/Pictures` et `~/Videos`, puis demande un format et une taille.

Les images passent en jpg ou png en high, medium ou low, qui plafonnent la largeur à 3160, 2160 et 1080 pixels. Les vidéos passent en mp4 ou en gif animé en 4k, 1080p ou 720p. Le fichier converti est écrit à côté de l'original avec la résolution dans le nom — `demo-1080p.mp4` — et le chemin est copié dans le presse-papiers sous forme d'URI de fichier, pour que vous puissiez le coller directement dans une application qui accepte les dépôts de fichiers.

Ça fonctionne aussi depuis le terminal, si vous savez déjà ce que vous voulez : `omarchy transcode ~/Videos/demo.mov mp4 1080p`. Il existe aussi `omarchy transcode ascii`, qui transforme une image en art ASCII — celui-là sert surtout pour [l'image de marque](41-branding.md).

## L'envoyer quelque part

Une fois le fichier en main, `Super + Ctrl + S` ouvre le menu Share et l'envoie à un autre appareil de votre réseau via LocalSend. Voir [Interfaces graphiques](22-guis.md) pour cela.
