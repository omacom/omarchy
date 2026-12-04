# Avis

Les notifications arrivent dans le coin supérieur droit de l'écran actif. Tu peux aussi accéder rapidement à la date et à l'heure, à l'état de la batterie et à la météo actuelle à l'aide des avis par raccourci clavier.

## Notifications

Les notifications d'une même application ou d'un même site s'empilent en un paquet, donc un canal Slack bavard ne pousse pas l'échec de ton build hors de l'écran. Survole un paquet pour le déployer en éventail ; rien de nouveau ne glisse sous ton pointeur pendant que tu lis. Clique sur une carte pour aller là d'où elle vient, fais un clic droit, un clic milieu, ou appuie sur le ✕ pour l'écarter.

Les cartes proposent ce qu'elles transportent : _Copier le code_ pour les codes de vérification (tenus à l'écart de l'[historique du presse-papiers](08-unified-clipboard-history.md) et effacés après une minute), plus tous les boutons fournis par l'application. Les liens dans le texte d'une notification s'ouvrent au clic.

`Super + ,` écarte la notification la plus récente, ou ouvre ce vers quoi elle pointe quand elle le propose, `Super + Alt + ,` écarte seulement la dernière, `Super + Shift + ,` les écarte toutes, et `Super + Shift + Alt + ,` ouvre l'historique. Pour les utiliser sans la souris, appuie sur `Super + Ctrl + ,`. La notification la plus récente est sélectionnée et ses boutons sont numérotés : appuie sur un chiffre pour en utiliser un, `Enter` pour cliquer sur la notification, `↑` et `↓` pour passer d'une notification à l'autre, `Delete` pour en écarter une, et `Esc` pour rendre le clavier. Elle le rend aussi d'elle-même après quelques secondes d'inactivité.

Mettre les notifications en silence les retient, sauf les confirmations d'Omarchy lui-même, les alertes d'urgence et les codes de vérification, que tu as demandés il y a un instant. Remets les dernières à l'écran, qu'elles aient été retenues ou non, avec `Super + Shift + Alt + ,`. L'historique est conservé pendant un jour.

## Avis par raccourci clavier

### Date et heure

`Super + Ctrl + Alt + T`

 ![notice-datetime](images/notice-datetime.webp)

### Météo

`Super + Ctrl + Alt + W`

 ![notice-weather](images/notice-weather.webp)

L'emplacement est détecté à partir de ton adresse IP, ce qui est généralement assez proche, mais pas toujours. Tu peux le préciser avec `omarchy weather location --set Malibu`, ou être exact à ce sujet en ajoutant des coordonnées : `omarchy weather location --set Malibu 34.0259,-118.7798`. Exécute `omarchy weather location` seul pour voir où il pense que tu te trouves, et `--clear` pour revenir à la détection automatique.

Les unités suivent le pays du lieu épinglé quand un lieu est enregistré, et choisir une suggestion de recherche enregistre son pays pour toi. Depuis la CLI, passe un code à deux lettres : `omarchy weather location --set Melbourne -37.8136,144.9631 --country AU` conserve Melbourne en °C sur une session `en_US` même quand wttr.in est indisponible. Sans pays enregistré, les unités suivent le pays signalé par wttr.in, puis les paramètres régionaux de la session.

### Batterie

`Super + Ctrl + Alt + B`

 ![notice-battery](images/notice-battery.webp)
