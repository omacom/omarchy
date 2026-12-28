# La barre supérieure

La bande le long du haut de votre écran, c'est la barre supérieure. Elle affiche vos espaces de travail, l'horloge, et l'état du son, du réseau, de la batterie et du reste, et chaque icône dessus ouvre un panneau où vous modifiez ces choses. C'est le seul élément du bureau qui reste toujours à l'écran, donc ça vaut le coup de savoir ce que font tous ces petits glyphes.

La barre supérieure fait partie du shell Omarchy, le programme unique qui dessine aussi le menu, les notifications, les popups de volume et de luminosité, et l'écran de verrouillage. C'est pour ça qu'elle s'accorde parfaitement avec tout le reste et qu'un panneau s'ouvre instantanément au lieu de lancer une nouvelle application.

## Ce qu'elle contient par défaut

La barre supérieure comporte trois sections :

- **Gauche :** le logo Omarchy (qui ouvre le menu Omarchy) et les indicateurs d'espaces de travail.
- **Centre :** les [indicateurs](#indicators) de statut, l'horloge, Elsewhen (une horloge mondiale), la météo, et un badge de mise à jour Omarchy.
- **Droite :** la zone de notification système (les icônes des applications en cours d'exécution), la disposition du clavier, les agents, le bluetooth, l'audio, le réseau, l'affichage, et l'alimentation.

![La partie gauche de la barre supérieure : le logo Omarchy et les numéros des espaces de travail](images/top-bar-left.webp)
![Le centre de la barre supérieure : les indicateurs de statut, l'horloge, l'horloge mondiale, et la météo](images/top-bar-center.webp)

![La partie droite de la barre supérieure : la zone de notification, puis les agents, le bluetooth, l'audio, l'affichage, le réseau, et l'alimentation](images/top-bar-right.webp)

Quelques-uns de ces éléments n'apparaissent que lorsqu'ils ont quelque chose à dire :

- La disposition du clavier n'apparaît que si vous avez configuré plus d'une disposition ou méthode de saisie.
- Le badge de mise à jour n'apparaît que lorsqu'une mise à jour Omarchy est en attente.
- Un widget caméra apparaît à droite pendant que votre webcam est en cours d'utilisation, avec le gamma, le contraste et la saturation pour son image.
- Un widget Shure MV7+ apparaît à droite pendant que ce microphone est branché.

## Cliquer partout

Presque chaque widget fait quelque chose au clic gauche, droit et du milieu, et plusieurs réagissent au défilement. C'est la partie que les gens manquent : les boutons droit et du milieu, c'est là que se cache une bonne partie des bonnes choses.

| Widget | Gauche | Droit | Milieu / défilement |
| --- | --- | --- | --- |
| Menu | Menu Omarchy | Nouveau terminal | — |
| Espaces de travail | Placer le focus sur cet espace de travail sur ce moniteur | — | Défilement : espace de travail suivant/précédent |
| Horloge | Popup calendrier | Faire défiler le format de l'étiquette | Milieu : sélecteur de fuseau horaire |
| Horloge mondiale | Panneau horloge mondiale | Actualiser | Milieu : actualiser |
| Météo | Popup prévisions | Météo complète sous forme de notification | Milieu : actualiser |
| Audio | Panneau audio | Couper le son | Milieu : panneau · défilement : volume |
| Microphone | Couper le micro | — | Milieu : panneau audio · défilement : volume d'entrée |
| Réseau | Panneau réseau | — | — |
| Bluetooth | Panneau Bluetooth | Activer/désactiver la radio | — |
| Affichage | Panneau affichage | — | Défilement : luminosité |
| Alimentation | Panneau alimentation | Afficher/masquer le pourcentage de la batterie | — |
| Média | Lecture/pause | Popup pochette | Milieu : suivant · défilement : précédent/suivant |
| Agents | Panneau agents | Lancer votre agent | Milieu : actualiser l'utilisation |
| Zone de notification | Survoler pour révéler le tiroir | Clic droit sur le chevron pour gérer | — |
| Mise à jour Omarchy | Lancer la mise à jour | — | — |

Tout ce qui figure dans ce tableau n'est pas sur votre barre supérieure d'emblée. Le widget média (ce qui est en train de jouer, avec un titre et un artiste qui défilent) et le widget microphone sont tous les deux intégrés mais désactivés par défaut. Ajoutez-les si vous les voulez, comme décrit sous [réorganiser la barre](#rearranging-the-bar).

## Les panneaux

Cliquer sur une icône de la barre supérieure ouvre un panneau, qui est un vrai popup avec des curseurs, des listes et une navigation au clavier plutôt qu'une info-bulle. Chacun a aussi un raccourci clavier, donc vous n'avez jamais à viser un glyphe de 16 pixels :

| Raccourci clavier | Panneau |
| --- | --- |
| `Super + Ctrl + A` | Audio |
| `Super + Ctrl + N` | Réseau |
| `Super + Ctrl + B` | Bluetooth |
| `Super + Ctrl + D` | Affichage |
| `Super + Ctrl + P` | Alimentation |
| `Super + Ctrl + Alt + D` | Calendrier |
| `Super + Ctrl + Alt + E` | Horloge mondiale |
| `Super + Ctrl + X` | Agents |
| `Super + Ctrl + 1-9` | Activer/désactiver le énième panneau dans la section de droite |

Bluetooth, Audio, Affichage et Alimentation se trouvent aussi dans le menu Omarchy sous _Setup > Hardware_, et le Wi-Fi sous _Setup > Network_, chacun aussi longtemps que son icône est sur la barre.

Les panneaux ne sont pas de simples affichages. C'est là que vous faites vraiment les choses :

- **Audio** a un curseur de volume principal, un sélecteur de périphérique de sortie et un mixeur par application, donc vous pouvez baisser ce seul onglet de navigateur sans toucher à tout le reste.
- **Réseau** recherche les Wi-Fi, affiche la puissance du signal, se connecte, et vous laisse choisir un fournisseur DNS.
- **Bluetooth** liste vos appareils avec connexion/déconnexion et niveaux de batterie. Jumeler un nouvel appareil est couvert sous [son et Bluetooth](#sound-and-bluetooth).
- **Alimentation** affiche la charge de votre batterie, sa taille et son état de santé, et la quantité de batterie consommée par la dernière mise en veille. Elle trace les dernières 24 heures de niveau de batterie et de temps sur secteur (survolez une heure pour voir ce qu'elle a consommé) aux côtés de votre temps d'écran allumé. Elle limite aussi la charge pour épargner la batterie (avec un complément ponctuel jusqu'à 100 % pour quand vous voyagez), et change de profil d'alimentation (elle retient un choix distinct pour la batterie et le secteur).
- **Affichage** affiche un écran à la fois, avec sa luminosité, la taille du texte, l'échelle, la résolution et le taux de rafraîchissement. Avec plus d'un écran, une carte en dessous les montre tous à leurs tailles relatives : faites-en glisser un à côté d'un autre pour les disposer, faites un clic droit sur l'un pour le faire pivoter, ou basculez l'ensemble de la configuration entre Extend et Mirror. Voir [écrans](34-monitors.md) pour plus de détails.
- **Horloge** ouvre une grille mensuelle avec les numéros de semaine ISO et la navigation d'un mois à l'autre.
- **Horloge mondiale** garde une ligne par ville, avec sa météo et le déroulement de sa journée. La recherche trouve les villes aussi bien que les fuseaux horaires, donc Fort Lauderdale est Fort Lauderdale et pas New York. Si la ligne du haut indique la mauvaise ville, cliquez dessus et dites où vous êtes. Choisissez un endroit dans un autre fuseau horaire et l'horloge système s'y déplace aussi, ce qui est pratique quand vous voyagez. Survolez une ville et cliquez sur le bouton personne pour dire qui y habite : des noms simples, ou des identifiants GitHub `@` pour emporter leurs visages avec.

Chaque panneau accepte le clavier aussi bien que la souris : les flèches déplacent, `Return` active, `Tab` passe au panneau voisin, et `Esc` ferme.

`Super + Ctrl + 1-9` compte les panneaux de gauche à droite dans la section de droite, en sautant la zone de notification puisqu'elle n'a pas de panneau propre. Donc le numéro correspond à l'icône que vous pointeriez.

### Tailscale et Dropbox

Deux widgets de plus apparaissent sur la barre supérieure seulement une fois que vous avez installé le service correspondant depuis _Install > Service_, et tous les deux font plus que rapporter un statut. Voir [applications et services commerciaux](22-commercial-apps-services.md) pour les services eux-mêmes.

Le panneau **Tailscale** connecte et déconnecte votre tailnet (le réseau privé que Tailscale crée avec vos machines), bascule entre les comptes, et choisit un nœud de sortie, une machine par laquelle votre trafic internet ressort (vos propres machines et les régions Mullvad apparaissent toutes les deux dans cette liste).

Il parcourt aussi vos machines. Avec une machine sélectionnée, `s` lui envoie des fichiers via Taildrop, le transfert de fichiers de Tailscale, qui est le moyen le plus rapide de déplacer un fichier vers votre téléphone ou un autre ordinateur portable. `c` copie l'IP de la machine, `n` son nom, et `d` son nom DNS complet. Il y a aussi un bouton d'envoi sur chaque ligne de machine, si vous préférez cliquer. L'équivalent depuis le terminal est `omarchy tailscale send <machine> [file...]`. Voir [réseau](36-networking.md) pour plus de détails.

Le panneau **Dropbox** gère la connexion, affiche la quantité de stockage que vous avez utilisée, et liste les fichiers récemment synchronisés.

Retirer l'un ou l'autre service retire son widget de la barre supérieure.

## Son et Bluetooth

Deux panneaux couvrent tout ce qui concerne ce que vous entendez et ce qui vous entend : Audio sur `Super + Ctrl + A` et Bluetooth sur `Super + Ctrl + B`. Tous les deux s'ouvrent aussi depuis leurs icônes dans la barre supérieure.

### Connecter des écouteurs, enceintes, souris et claviers Bluetooth

1. Mettez l'appareil en mode jumelage. C'est généralement un appui long sur son bouton d'alimentation ou Bluetooth jusqu'à ce qu'un voyant clignote.
2. Ouvrez le panneau Bluetooth avec `Super + Ctrl + B`. Il lance une recherche dès qu'il s'ouvre. Si le Bluetooth est désactivé, activez-le d'abord dans le panneau.
3. Trouvez l'appareil sous _AVAILABLE_ et appuyez sur _Pair_.

C'est tout. L'appareil monte sous _CONNECTED_, et à partir de là il se reconnecte tout seul quand il est allumé à proximité. Il reste dans le panneau sous _PAIRED_ pendant qu'il est absent, où vous pouvez le _Connect_ à la main, le _Disconnect_, ou le _Forget_ pour repartir de zéro.

Si le son continue de sortir de l'ordinateur portable après la connexion des écouteurs, choisissez-les comme sortie dans le panneau Audio.

### Choisir d'où sort le son et où il entre

Le panneau Audio comporte trois parties :

- _OUTPUT_ a le volume, et tous les endroits où le son peut aller : les haut-parleurs de l'ordinateur portable, les écouteurs, un moniteur en HDMI, une enceinte Bluetooth. Cliquez sur l'un d'eux pour tout envoyer là, y compris ce qui est déjà en cours de lecture. Les AirPods avec réduction de bruit affichent aussi ici leur batterie et trois modes d'écoute : _Noiseless_ bloque le monde extérieur, _Adaptive_ s'y adapte, et _Transparent_ le laisse entrer.
- _INPUT_ fait la même chose pour les microphones.
- _SOURCES_ liste chaque application qui produit du son en ce moment avec un volume propre, donc vous pouvez baisser un onglet de navigateur ou un jeu sans toucher au reste. Elle n'apparaît que pendant que quelque chose joue.

Au clavier, les touches de volume et de silence font ce que vous attendez, et `Alt` avec volume haut ou bas avance par pas plus fins. `Shift + Mute` saute à la sortie suivante, ce qui est le moyen rapide de basculer entre haut-parleurs et écouteurs. La touche de silence du microphone coupe le micro.

### Depuis le terminal

| Commande | Ce qu'elle fait |
| --- | --- |
| `omarchy bluetooth status` | Si le Bluetooth est activé, et ce qui est connecté |
| `omarchy bluetooth on`, `off`, `toggle` | La radio Bluetooth, mémorisée au fil des redémarrages |
| `omarchy bluetooth scan` | Rechercher les appareils à proximité |
| `omarchy bluetooth pair "AirPods Pro"` | Jumeler, approuver et connecter un appareil, par nom ou par adresse |
| `omarchy bluetooth connect`, `disconnect`, `forget` | La même chose que les boutons du panneau |
| `omarchy audio output switch` | Sauter à la sortie suivante |
| `omarchy audio output volume raise`, `lower`, `mute-toggle` | Le volume, ou `+1` et `-1` pour des pas fins |
| `omarchy audio input mute` | Couper ou rétablir le microphone |

Si le son ou le Bluetooth cesse complètement de fonctionner, voir [dépannage](50-troubleshooting.md).

## Indicateurs

Le petit groupe au centre, c'est le widget indicateurs. Ce sont des glyphes de statut pour les modes que vous avez activés : ne pas déranger, lumière nocturne, un [rappel](13-reminders.md) en file d'attente, un enregistrement d'écran actif, et rester éveillé, plus des avertissements, rouges dans la plupart des thèmes, pendant que le sudo sans mot de passe ou la [connexion sans mot de passe](49-security.md#passwordless-login) est activée. Ils s'allument quand le mode est actif et sinon restent discrets. Survolez juste à côté d'eux, là où les inactifs se trouveraient, et ceux-ci apparaissent en fondu, atténués, donc vous pouvez cliquer sur l'un d'eux pour l'activer sans connaître son raccourci clavier. Cliquer sur un indicateur actif le désactive. Un de plus est uniquement un statut : une session à distance s'allume en rouge pendant que quelqu'un est connecté à cette machine via gliff. Les modes eux-mêmes sont couverts dans [bascules](16-toggles-idle-screensaver.md).

Pendant que [Omarchy Dictation](15-text-extraction-dictation.md) écoute, un microphone apparaît dans la barre. Cliquez dessus pour arrêter l'enregistrement et coller le texte.

Si vous préférez qu'ils soient toujours visibles, définissez `alwaysShow` à `true` sur l'entrée `omarchy.indicators` dans [le fichier de configuration](#the-config-file). Et si seuls certains d'entre eux vous intéressent, listez ceux que vous voulez dans `items` : `["Dnd", "Reminder", "NightLight"]`. Vous pouvez avoir plus d'un widget indicateurs, donc différentes sections peuvent afficher différents sous-ensembles.

## Réorganiser la barre

Vous n'avez pas à ouvrir un fichier de configuration pour déplacer les choses. Vous le faites à la souris :

- **Déplacer la barre.** Attrapez un coin vide de la barre autour du centre et faites-le glisser vers un autre bord de l'écran, et la barre s'y déplace. Gauche, droite, haut ou bas fonctionnent tous, et chaque widget s'adapte (les barres verticales retombent sur des formes compactes avec icônes seules). Un cliquer-maintenir démarre le même glissement.
- **Changer son arrière-plan.** Faites un double-clic gauche sur ce même espace vide pour faire défiler l'arrière-plan de la barre de transparent à vitreux à opaque.
- **Déplacer un widget.** Faites glisser n'importe quel widget pour le réordonner ou le jeter dans une autre section. Les autres widgets s'écartent pour faire de la place là où il va atterrir.

Le milieu de la barre est une boîte : tout ce qui s'y trouve reste centré comme un seul groupe, et les widgets de chaque côté s'accrochent à ses bords. Pendant que vous faites glisser un widget, la boîte s'affiche comme un contour, ou une ligne en travers de la barre quand elle est vide, et vous pouvez déposer dedans ou à côté. Quand un dépôt atterrirait dans la boîte, la boîte grandit pour accueillir le widget.

Un widget que vous voulez garder sous la main mais pas toujours en vue peut aller dans le tiroir de la zone de notification : faites-le glisser sur la zone de notification, et le tiroir s'ouvre pour l'accueillir. Il s'assied là après les icônes des applications, apparaît chaque fois que le tiroir apparaît, et garde son tiroir ouvert pendant que son panneau est affiché. Faites-le glisser de nouveau sur la barre pour le remettre en place.

Si vous préférez choisir depuis un menu, _Appearance > Menu Bar_ a la position, et _Background_ choisit comment la barre est dessinée : _Opaque_, _Glassy_ (transparente, avec ce qui est derrière flouté), ou _Clear_.

Les mêmes choses ont des commandes, ce qui est ce que vous voulez pour une configuration [dotfiles](44-dotfiles.md) :

```bash
omarchy bar position bottom
omarchy bar background glassy  # opaque, glassy, none, or cycle
omarchy bar move omarchy.weather --section centerBegin --index 0
omarchy bar move omarchy.bluetooth --section tray  # into the tray's drawer
omarchy bar set omarchy.clock format "HH:mm"
omarchy bar defaults          # back to the shipped layout
```

Pour ajouter ou retirer entièrement un widget, utilisez les commandes de plugin. `omarchy plugin list` affiche chaque widget que le shell connaît avec son id, puis :

```bash
omarchy plugin enable omarchy.media --section centerEnd
omarchy plugin disable omarchy.weather
```

### Une barre des tâches ou une barre de menus

Trois widgets de plus sont intégrés et désactivés par défaut, pour une barre qui fonctionne comme celle de l'ordinateur d'où vous venez. Ils s'affichent sur une barre le long du haut ou du bas.

| Widget | Ce que c'est | L'activer |
| --- | --- | --- |
| Liste des fenêtres | Les fenêtres de l'espace de travail par icône et titre. Cliquez sur l'une d'elles pour lui donner le focus, ou pour minimiser celle où vous êtes ; un clic du milieu la ferme | `omarchy plugin enable omarchy.window-list` |
| Barre de menus | Les menus pour l'application où vous êtes et ses fenêtres, et un pour le système quand le menu Omarchy n'est pas sur la barre | `omarchy plugin enable omarchy.menu-bar` |
| Titre d'écran | La version d'Omarchy et la mémoire libre | `omarchy plugin enable omarchy.screen-title` |

La liste des fenêtres et la barre de menus ramènent aussi les fenêtres minimisées. Sans l'une ni l'autre, un dock désactivé sort pendant qu'une fenêtre est minimisée.

Le menu Omarchy peut porter un mot à côté de son logo, comme Start :

```bash
omarchy bar set omarchy.menu label Start
```

## Masquer la barre

`Super + Shift + Space` masque la barre et la réaffiche. Les panneaux et les raccourcis clavier continuent de fonctionner, vous récupérez juste les pixels. C'est aussi dans le menu sous _Appearance > Menu Bar > Hide_.

## Le fichier de configuration

Tout cela est stocké dans `~/.config/omarchy/shell.json`, sous la clé `bar`. Voici une version réduite :

```json
{
  "version": 1,
  "bar": {
    "position": "top",
    "background": "none",
    "layout": {
      "left": [{ "id": "omarchy.menu" }, { "id": "omarchy.workspaces" }],
      "centerBegin": [{ "id": "omarchy.indicators" }],
      "center": [{ "id": "omarchy.clock", "format": "HH:mm" }],
      "centerEnd": [{ "id": "omarchy.weather" }],
      "right": [{ "id": "omarchy.audio" }, { "id": "omarchy.power" }]
    }
  }
}
```

Chaque widget est une entrée dans l'un des cinq tableaux de disposition, et ses réglages se trouvent en ligne sur cette entrée. Il n'y a pas de fichier de réglages séparé et pas de sous-objet `config`. Le `format` de l'horloge, `formatAlt` (ce vers quoi le clic droit fait défiler), et `verticalFormat` vivent tous juste là sur `{ "id": "omarchy.clock" }`.

`center` est la boîte au milieu de la barre : tout ce qui s'y trouve est centré sur l'écran comme un seul groupe. `centerBegin` et `centerEnd` s'accrochent de chaque côté de la boîte, ce qui est la façon dont l'horloge reste pile au centre même quand la météo et le badge de mise à jour vont et viennent. Mettez plus d'un widget dans `center` et ils sont centrés ensemble ; laissez-le vide et `centerBegin` et `centerEnd` se rencontrent au milieu de la barre.

Une règle qui vaut la peine d'être intériorisée : **une fois que vous avez votre propre `shell.json`, c'est celui qui compte**. Jusqu'à ce que vous personnalisiez quoi que ce soit, le shell lit le fichier par défaut d'Omarchy. Dès l'instant où vous faites glisser un widget, exécutez `omarchy bar`, ou modifiez le fichier vous-même, il vous appartient. Omarchy ne fusionne pas ses valeurs par défaut dans votre fichier, donc les nouveaux widgets par défaut des futures versions d'Omarchy n'apparaîtront pas automatiquement sur votre barre. `omarchy bar defaults` remet la disposition livrée chaque fois que vous voulez repartir d'une ardoise propre.

Le même fichier contient aussi vos délais d'inactivité au niveau supérieur, en dehors de la clé `bar`. Voir [inactivité](16-toggles-idle-screensaver.md#idle).
