# Extraction de texte et dictée

Deux façons d'obtenir du texte sans le taper : l'extraire de n'importe quoi à l'écran, ou le dicter à voix haute.

### Extraction de texte

Appuyez sur `Super + Ctrl + Print Screen` pour sélectionner une région de l'écran pour l'extraction de texte. Tesseract, un moteur OCR (reconnaissance de texte) open source, convertira ensuite rapidement cette sélection en texte et la placera dans le presse-papiers. Appuyez ensuite simplement sur `Super + V` pour coller. C'est aussi sous _Trigger > Capture_ dans le menu Omarchy, avec le reste des [outils de capture](14-screenshots-recording.md).

C'est très utile pour récupérer des adresses dans les pieds de page d'images ou des numéros de téléphone intégrés dans les titres de sites web.

![Une notification confirmant que le texte de la sélection a été copié dans le presse-papiers](images/text-extraction.webp)

### Dictée

Maintenez `Right Alt` enfoncée et parlez, et le texte dicté apparaît dans la zone de saisie active. Ou appuyez sur `Alt + Space` pour commencer à dicter et à nouveau pour arrêter.

Quatre backends de dictée (les programmes qui font la transcription) sont pris en charge, et les mêmes raccourcis clavier fonctionnent avec chacun d'eux. Choisissez-en un via _Setup > Dictation > Engine_ dans le menu Omarchy. Sélectionner un backend l'installe si nécessaire et en fait le backend par défaut pour la dictée.

| Backend | Comment ça fonctionne | Réglages |
| --- | --- | --- |
| [Superwhisper](https://superwhisper.com/) | Par défaut sur les nouvelles installations dans toutes les autres langues, avec un traitement dans le cloud sans téléchargement de modèle hors ligne | Sa propre fenêtre de réglages, où vous choisissez le traitement dans le cloud ou en local. Il est maintenu à jour par `omarchy update` |
| [Omarchy](https://github.com/omacom/omarchy-dictation) | Par défaut sur les nouvelles installations en allemand, anglais, arabe, chinois, coréen, espagnol, français, grec, italien, japonais, néerlandais, polonais, portugais et vietnamien, et il reconnaît tout seul laquelle de ces langues vous parlez. Fonctionne entièrement sur votre machine, sans compte ni service en arrière-plan. Un téléchargement de 430MB, plus environ 440MB sur Intel Panther Lake, où il fonctionne sur le NPU. Supprime aussi les « euh » et les faux départs | Rien à configurer. Il tape tout d'un coup lorsque vous arrêtez, ou au fur et à mesure que vous parlez avec _Setup > Dictation > Live_. Les noms présents dans la fenêtre dans laquelle vous dictez ressortent correctement, car il lit la fenêtre pendant que vous parlez, sans rien stocker ni envoyer. Listez les autres noms et termes qu'il comprend mal sous _Setup > Dictation > Words_, un par ligne. Pendant qu'il écoute, la musique et les vidéos se mettent en pause, une icône de microphone s'affiche dans la barre supérieure et un halo suit votre voix le long du bas de la fenêtre |
| [Voxtype](https://voxtype.io/) | Fonctionne sur votre machine. Charge un modèle anglais de base qui occupe 150MB | Changez le modèle avec `voxtype setup model`, et les autres réglages dans `~/.config/voxtype/config.toml` |
| [Hex](https://anoma.ly/hex/) | Fonctionne sur votre machine. Télécharge son modèle vocal pendant l'installation et fonctionne comme le service utilisateur `hex.service` | Ouvrez sa fenêtre depuis l'icône de la zone de notification dans la barre supérieure ou en exécutant `hex` pour changer le modèle et les autres réglages |

Exécutez `omarchy default dictation` pour voir lequel est sélectionné.

Quelques choses à savoir sur les touches :

- `Right Alt` démarre aussi la dictée lorsqu'elle est utilisée avec un autre modificateur, donc utilisez `Left Alt` pour les raccourcis clavier qui ont besoin d'Alt.
- Sur les dispositions de clavier où `Right Alt` est AltGr, y compris lorsqu'une telle disposition est l'une de celles vers lesquelles vous basculez, maintenez-la seule un instant pour dicter. AltGr appuyée avec une autre touche tape toujours son caractère.
- Sélectionner Superwhisper désactive son propre raccourci de maintien et définit son propre raccourci de bascule sur `Ctrl + Alt + Space`, ce qui le garde séparé des touches d'enregistrement d'Omarchy. Superwhisper exige au moins un raccourci d'enregistrement qui lui est propre, et son raccourci d'annulation reste disponible. Aucune configuration de Superwhisper n'est nécessaire dans `~/.config/hypr/`.
- Si vous avez configuré la dictée avant qu'`Alt + Space` ne devienne le raccourci par défaut, vous avez peut-être encore `F9` pour appuyer-pour-parler ou `Super + Ctrl + X` pour basculer la dictée. Le panneau des agents utilise aussi `Super + Ctrl + X`. Pour libérer ces touches pour les applications et le panneau, supprimez tous les anciens raccourcis de dictée sous _Setup > Keyboard > Keybindings_.

Pour vos propres raccourcis clavier et scripts, utilisez `omarchy dictation start`, `omarchy dictation stop` et `omarchy dictation toggle`. Le backend sélectionné s'occupe de l'enregistrement et de la transcription.

### Ajouter un autre backend

Des backends supplémentaires peuvent s'intégrer sans modifier Omarchy :

- Fournissez un exécutable nommé `omarchy-dictation-<backend>` sur le `PATH` qui accepte `start`, `stop` et `toggle` et répond rapidement, avec un statut non nul en cas d'échec. `stop` doit réussir lorsque le fournisseur est inactif ou indisponible.
- Fournissez `omarchy-install-dictation-<backend>` pour l'installation ; `omarchy default dictation <backend>` le lance. Il configure le fournisseur et appelle `omarchy-dictation-use <backend>` après une installation réussie, ce qui arrête le backend précédent et enregistre la sélection.
- Les noms de backend utilisent des lettres minuscules, des chiffres et des traits d'union.
- Ajoutez une entrée de menu sous `setup.dictation.engine` via une extension de menu Omarchy pour appeler ce sélecteur.
- L'intégration facultative au bureau peut se trouver dans `${XDG_CONFIG_HOME:-$HOME/.config}/<backend>/shortcuts.lua`.
