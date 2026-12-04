# Avis

Les notifications apparaissent dans le coin supérieur droit de l'écran actif. Vous pouvez aussi accéder rapidement à la date et à l'heure, à l'état de la batterie et à la météo actuelle grâce aux avis par raccourci clavier.

## Notifications

Les notifications d'une même application ou d'un même site s'empilent en un paquet, pour qu'un canal Slack bavard ne pousse pas votre échec de build hors de l'écran. Survolez un paquet pour l'étaler en éventail ; rien de nouveau ne glisse sous votre pointeur pendant que vous lisez. Cliquez sur une carte pour aller à son origine, faites un clic droit, un clic du milieu, ou cliquez sur le ✕ pour l'écarter.

Les cartes proposent ce qu'elles transportent : _Copier le code_ pour les codes de vérification (tenus à l'écart de l'[historique du presse-papiers](08-unified-clipboard-history.md) et effacés au bout d'une minute), plus tous les boutons fournis par l'application. Les liens dans le texte d'une notification s'ouvrent d'un clic.

`Super + ,` écarte la notification la plus récente, ou ouvre ce vers quoi elle pointe quand elle le propose, `Super + Alt + ,` écarte uniquement la dernière, `Super + Shift + ,` les écarte toutes, et `Super + Shift + Alt + ,` ouvre l'historique. Pour les utiliser sans la souris, appuyez sur `Super + Ctrl + ,`. La notification la plus récente est sélectionnée et ses boutons sont numérotés : appuyez sur un numéro pour en utiliser un, sur `Enter` pour cliquer sur la notification, sur `↑` et `↓` pour passer d'une notification à l'autre, sur `Delete` pour en écarter une, et sur `Esc` pour rendre le clavier. Elle le rend aussi d'elle-même après quelques secondes d'inactivité.

Mettre les notifications en silence les retient, sauf les confirmations propres à Omarchy, les alertes d'urgence et les codes de vérification, que vous venez de demander il y a un instant. Les notifications sont retenues de la même façon tant qu'une fenêtre est en plein écran sur cet écran, pour qu'un jeu ou une vidéo ne soit pas interrompu. Remettez les dernières à l'écran, retenues ou non, avec `Super + Shift + Alt + ,`. L'historique est conservé pendant une journée.

## Avis par raccourci clavier

### Date et heure

`Super + Ctrl + Alt + T`

 ![notice-datetime](images/notice-datetime.webp)

### Météo

`Super + Ctrl + Alt + W`

 ![notice-weather](images/notice-weather.webp)

Le lieu est détecté à partir de votre adresse IP, ce qui est généralement assez précis, mais pas toujours. Vous pouvez le fixer avec `omarchy weather location --set Malibu`, ou être précis en ajoutant des coordonnées : `omarchy weather location --set Malibu 34.0259,-118.7798`. Lancez `omarchy weather location` seul pour voir où il pense que vous êtes, et `--clear` pour revenir à la détection automatique.

Les unités suivent le pays du lieu épinglé quand un pays est enregistré, et choisir une suggestion de recherche enregistre son pays pour vous. Depuis la CLI, passez un code à deux lettres : `omarchy weather location --set Melbourne -37.8136,144.9631 --country AU` garde Melbourne en °C sur une session `en_US` même quand wttr.in est indisponible. Sans pays enregistré, les unités suivent le pays signalé par wttr.in, puis les paramètres régionaux de la session.

### Batterie

`Super + Ctrl + Alt + B`

 ![notice-battery](images/notice-battery.webp)
