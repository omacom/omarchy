# Extraction de texte et dictée

Deux façons d'obtenir du texte sans le taper : l'extraire de n'importe quoi à l'écran, ou le dicter.

### Extraction de texte

Appuie sur `Super + Ctrl + Print Screen` pour sélectionner une région de l'écran pour l'extraction de texte. Tesseract, un moteur OCR (reconnaissance de texte) open source, convertira ensuite rapidement cette sélection en texte et la placera dans le presse-papiers. Ensuite, tu appuies simplement sur `Super + V` pour coller. C'est aussi sous _Trigger > Capture_ dans le menu Omarchy, avec le reste des [outils de capture](14-screenshots-recording.md).

C'est très utile pour récupérer des adresses dans les pieds de page d'images ou des numéros de téléphone intégrés dans les titres de sites web.

![Une notification confirmant que le texte de la sélection a été copié dans le presse-papiers](images/text-extraction.webp)

### Dictée

Maintiens `Right Alt` enfoncé et parle, et le texte dicté apparaît dans la zone de saisie active. Ou appuie sur `Alt + Space` pour commencer à dicter et à nouveau pour arrêter.

Quatre backends de dictée (les programmes qui font la transcription) sont pris en charge, et les mêmes raccourcis fonctionnent avec chacun d'eux. Choisis-en un via _Setup > Defaults > Dictation_ dans le menu Omarchy. Sélectionner un backend l'installe si nécessaire et en fait le backend par défaut pour la dictée.

| Backend | Comment ça marche | Réglages |
| --- | --- | --- |
| [Superwhisper](https://superwhisper.com/) | Le backend par défaut sur les installations fraîches dans toutes les autres langues, avec un traitement cloud sans téléchargement de modèle hors ligne | Sa propre fenêtre de réglages, où tu choisis le traitement cloud ou local. Il est maintenu à jour par `omarchy update` |
| [Omarchy](https://github.com/omacom/omarchy-dictation) | Le backend par défaut sur les installations fraîches en arabe, chinois, néerlandais, anglais, français, allemand, grec, italien, japonais, coréen, polonais, portugais, espagnol et vietnamien, et il reconnaît tout seul laquelle de ces langues tu parles. Fonctionne entièrement sur ta machine, sans compte ni service en arrière-plan. Un téléchargement de 430MB, plus environ 440MB sur Intel Panther Lake, où il fonctionne sur le NPU. Supprime aussi les « euh » et les faux départs | Rien à configurer. Il tape à chaque pause pendant que tu parles. Pendant qu'il écoute, la musique et les vidéos se mettent en pause, une icône de microphone s'affiche dans la barre supérieure et une lueur suit ta voix le long du bas de la fenêtre |
| [Voxtype](https://voxtype.io/) | Fonctionne sur ta machine. Charge un modèle anglais de base qui occupe 150MB | Change le modèle avec `voxtype setup model`, et les autres réglages dans `~/.config/voxtype/config.toml` |
| [Hex](https://anoma.ly/hex/) | Fonctionne sur ta machine. Télécharge son modèle vocal pendant l'installation et fonctionne comme le service utilisateur `hex.service` | Ouvre sa fenêtre depuis l'icône de la zone de notification dans la barre supérieure ou en lançant `hex` pour changer le modèle et d'autres réglages |

Lance `omarchy default dictation` pour voir lequel est sélectionné.

Quelques choses à savoir sur les touches :

- `Right Alt` démarre aussi la dictée lorsqu'il est utilisé avec un autre modificateur, donc utilise `Left Alt` pour les raccourcis qui nécessitent Alt.
- Sur les dispositions de clavier où `Right Alt` est AltGr, y compris lorsqu'une telle disposition est celle vers laquelle tu bascules, maintiens-le enfoncé seul un moment pour dicter. AltGr enfoncé avec une autre touche tape toujours son caractère.
- Sélectionner Superwhisper désactive son propre raccourci de maintien et définit son propre raccourci de bascule sur `Ctrl + Alt + Space`, pour le garder séparé des touches d'enregistrement d'Omarchy. Superwhisper nécessite au moins un raccourci d'enregistrement propre, et son raccourci d'annulation reste disponible. Aucune configuration de Superwhisper n'est nécessaire dans `~/.config/hypr/`.
- Si tu as configuré la dictée avant que `Alt + Space` ne devienne la valeur par défaut, tu as peut-être encore `F9` pour le push-to-talk ou `Super + Ctrl + X` pour basculer la dictée. Le panneau des agents utilise aussi `Super + Ctrl + X`. Pour libérer ces touches pour les applications et le panneau, supprime tout raccourci de dictée hérité sous _Setup > Keyboard > Keybindings_.

Pour tes propres raccourcis et scripts, utilise `omarchy dictation start`, `omarchy dictation stop` et `omarchy dictation toggle`. Le backend sélectionné s'occupe de l'enregistrement et de la transcription.

### Ajouter un autre backend

D'autres backends peuvent s'intégrer sans modifier Omarchy :

- Fournis un exécutable nommé `omarchy-dictation-<backend>` sur `PATH` qui accepte `start`, `stop` et `toggle` et retourne rapidement, avec un statut non nul en cas d'échec. `stop` doit réussir quand le provider est inactif ou indisponible.
- Fournis `omarchy-install-dictation-<backend>` pour l'installation ; `omarchy default dictation <backend>` le lance. Il configure le provider et appelle `omarchy-dictation-use <backend>` après une installation réussie, ce qui arrête le backend précédent et enregistre la sélection.
- Les noms de backend utilisent des lettres minuscules, des chiffres et des traits d'union.
- Ajoute une entrée au menu Defaults via une extension du menu Omarchy pour appeler ce sélecteur.
- L'intégration bureau optionnelle peut se trouver dans `${XDG_CONFIG_HOME:-$HOME/.config}/<backend>/shortcuts.lua`.
