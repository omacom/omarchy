# Extraction de texte et dictée

Deux façons d'obtenir du texte sans le taper : l'extraire de n'importe quoi à l'écran, ou le dicter.

### Extraction de texte

Appuyez sur `Super + Ctrl + Print Screen` pour sélectionner une zone à l'écran et en extraire le texte. Tesseract, un moteur open source d'OCR (reconnaissance de texte), convertit ensuite rapidement cette sélection en texte et la place dans le presse-papiers. Il ne reste plus qu'à appuyer sur `Super + V` pour coller. C'est aussi disponible sous _Déclencheur > Capture_ dans le menu Omarchy, avec le reste des [outils de capture](14-screenshots-recording.md).

C'est très pratique pour récupérer des adresses dans les pieds de page d'images ou des numéros de téléphone intégrés aux titres de sites web.

![Une notification confirmant que le texte de la sélection a été copié dans le presse-papiers](images/text-extraction.webp)

### Dictée

Maintenez `Right Alt` enfoncée et parlez : le texte dicté apparaît dans le champ de saisie actif quand vous relâchez. Ou appuyez sur `Alt + Space` pour commencer à dicter, et à nouveau pour arrêter.

Trois backends de dictée (les programmes qui s'occupent de la transcription) sont pris en charge, et les mêmes raccourcis fonctionnent avec chacun d'eux. Choisissez-en un via _Configuration > Par défaut > Dictée_ dans le menu Omarchy. Sélectionner un backend l'installe si nécessaire et en fait le backend par défaut pour la dictée.

| Backend | Fonctionnement | Réglages |
| --- | --- | --- |
| [Superwhisper](https://superwhisper.com/) | Le backend par défaut sur les installations fraîches, avec un traitement dans le cloud sans téléchargement de modèle hors ligne | Sa propre fenêtre de réglages, où vous choisissez le traitement dans le cloud ou en local. Il est maintenu à jour par `omarchy update` |
| [Voxtype](https://voxtype.io/) | Tourne sur votre machine. Charge un modèle anglais de base qui occupe 150MB | Changez le modèle avec `voxtype setup model`, et les autres réglages dans `~/.config/voxtype/config.toml` |
| [Hex](https://anoma.ly/hex/) | Tourne sur votre machine. Télécharge son modèle de parole pendant l'installation et tourne comme le service utilisateur `hex.service` | Ouvrez sa fenêtre depuis l'icône de la zone de notification dans la barre supérieure ou en lançant `hex` pour changer le modèle et les autres réglages |

Lancez `omarchy default dictation` pour voir lequel est sélectionné.

Quelques choses à savoir sur les touches :

- `Right Alt` démarre aussi la dictée quand elle est utilisée avec un autre modificateur, donc utilisez `Left Alt` pour les raccourcis qui nécessitent Alt.
- Sur les dispositions de clavier où `Right Alt` est AltGr, y compris quand une telle disposition est l'une de celles vers lesquelles vous basculez, maintenez-la seule un instant pour dicter. AltGr appuyée avec une autre touche tape toujours son caractère.
- Sélectionner Superwhisper désactive son propre raccourci de maintien et définit son propre basculement sur `Ctrl + Alt + Space`, pour le garder séparé des touches d'enregistrement d'Omarchy. Superwhisper exige au moins un raccourci d'enregistrement propre, et son raccourci d'annulation reste disponible. Aucune configuration de Superwhisper n'est nécessaire dans `~/.config/hypr/`.
- Si vous avez configuré la dictée avant qu'`Alt + Space` ne devienne le raccourci par défaut, vous avez peut-être encore `F9` pour le push-to-talk ou `Super + Ctrl + X` pour basculer la dictée. Le panneau des agents utilise aussi `Super + Ctrl + X`. Pour libérer ces touches pour les applications et le panneau, supprimez tous les anciens raccourcis de dictée sous _Configuration > Clavier > Raccourcis clavier_.

Pour vos propres raccourcis et scripts, utilisez `omarchy dictation start`, `omarchy dictation stop` et `omarchy dictation toggle`. Le backend sélectionné s'occupe de l'enregistrement et de la transcription.

### Ajouter un autre backend

Des backends supplémentaires peuvent s'intégrer sans modifier Omarchy :

- Fournissez un exécutable nommé `omarchy-dictation-<backend>` sur `PATH` qui accepte `start`, `stop` et `toggle` et répond rapidement, avec un statut non nul en cas d'échec. `stop` doit réussir quand le fournisseur est inactif ou indisponible.
- Fournissez `omarchy-install-dictation-<backend>` pour l'installation ; `omarchy default dictation <backend>` le lance. Il configure le fournisseur et appelle `omarchy-dictation-use <backend>` après une installation réussie, ce qui arrête le backend précédent et enregistre la sélection.
- Les noms de backend utilisent des lettres minuscules, des chiffres et des tirets.
- Ajoutez une entrée au menu Par défaut via une extension du menu Omarchy pour appeler ce sélecteur.
- L'intégration optionnelle au bureau peut vivre dans `${XDG_CONFIG_HOME:-$HOME/.config}/<backend>/shortcuts.lua`.
