# Notifications et avis

Les notifications des applications et d'Omarchy lui-même atterrissent dans le coin supérieur droit de l'écran actif, sauf si votre thème les place ailleurs. Les avis sont des notifications que vous demandez avec un raccourci clavier : la date et l'heure, l'état de la batterie et la météo actuelle.

## Notifications

Les notifications d'une même application ou d'un même site s'empilent en paquet, pour qu'un canal Slack bavard ne pousse pas votre échec de build hors de l'écran. Survolez un paquet pour l'étaler en éventail ; rien de nouveau ne glisse sous votre pointeur pendant que vous lisez. Cliquez sur une carte pour aller directement à sa source. Cliquez avec le bouton droit, cliquez avec le bouton central ou cliquez sur le ✕ pour l'écarter.

Les cartes proposent ce qu'elles transportent : _Copier le code_ pour les codes de vérification (conservés hors de l'[historique du presse-papiers](11-unified-clipboard-history.md) et effacés après une minute), plus tous les boutons fournis par l'application. Les liens dans le texte d'une notification s'ouvrent quand on clique dessus.

### Raccourcis clavier des notifications

| Raccourci clavier | Fonction |
| --- | --- |
| `Super + ,` | Écarter la notification la plus récente, ou ouvrir ce vers quoi elle pointe quand elle le propose |
| `Super + Alt + ,` | Écarter uniquement la dernière |
| `Super + Shift + ,` | Toutes les écarter |
| `Super + Shift + Alt + ,` | Ouvrir l'historique |
| `Super + Ctrl + ,` | Contrôler les notifications au clavier |
| `Super + Ctrl + Alt + ,` | Mettre les notifications en silence, ou arrêter de les mettre en silence |

`Super + Ctrl + ,` vous permet d'utiliser les notifications sans la souris. La notification la plus récente est sélectionnée et ses boutons sont numérotés : appuyez sur un numéro pour en utiliser un, sur `Return` pour cliquer sur la notification, sur `↑` et `↓` pour passer d'une notification à l'autre, sur `Delete` pour en écarter une, et sur `Esc` pour rendre le clavier. Ce mode se relâche aussi tout seul après quelques secondes d'inactivité.

### Mettre les notifications en silence

`Super + Ctrl + Alt + ,` met les notifications en silence (ne pas déranger). Rien ne surgit tant que c'est actif, et l'indicateur en forme de cloche barrée reste dans la barre supérieure pour vous rappeler pourquoi le bureau est devenu silencieux. C'est aussi sous _Déclencheur > Bascule_ dans le menu Omarchy, avec les autres [bascules](16-toggles-idle-screensaver.md).

Trois types de messages passent quand même : les confirmations d'Omarchy lui-même pour quelque chose que vous venez de faire ("Thème modifié", "Capture d'écran enregistrée"), les alertes critiques envoyées depuis la ligne de commande, et les codes de vérification. Les applications de discussion qui marquent tout comme critique pour se frayer un chemin de force devant vous n'y ont pas droit.

Les notifications sont retenues de la même façon tant qu'une fenêtre est en plein écran sur cet écran, pour qu'un jeu ou une vidéo ne soit pas interrompu.

Rien n'est perdu, pour autant. Remettez les dernières à l'écran, qu'elles aient été retenues ou non, avec `Super + Shift + Alt + ,`. L'historique est conservé pendant un jour.

## Avis par raccourci clavier

### Date et heure

`Super + Ctrl + Alt + T`

![Un avis affichant le jour, l'heure, la date et le numéro de semaine](images/notice-datetime.webp)

### Météo

`Super + Ctrl + Alt + W`

![Un avis météo avec la température actuelle, le vent, l'humidité et des prévisions sur trois jours](images/notice-weather.webp)

L'emplacement est détecté à partir de votre adresse IP, ce qui est généralement assez proche, mais pas toujours. Vous pouvez le préciser avec `omarchy weather location --set Malibu`, ou être exact à ce sujet en ajoutant des coordonnées : `omarchy weather location --set Malibu 34.0259,-118.7798`. Exécutez `omarchy weather location` seul pour voir où il pense que vous êtes, et `--clear` pour revenir à la détection automatique.

Les unités (°C ou °F) suivent le pays du lieu épinglé quand il y en a un d'enregistré, et choisir une suggestion de recherche enregistre son pays pour vous. Depuis le terminal, passez un code de pays à deux lettres : `omarchy weather location --set Melbourne -37.8136,144.9631 --country AU` garde Melbourne en °C même quand la langue de votre système est l'anglais américain. Sans pays enregistré, les unités suivent le pays signalé par le service météo, puis la langue et les formats de votre système.

### Batterie

`Super + Ctrl + Alt + B`

![Un avis affichant le pourcentage de la batterie, le temps restant avant la charge complète et la consommation électrique](images/notice-battery.webp)
