# La barre supérieure

La bande qui longe le haut de votre écran, c'est la barre supérieure. Elle affiche vos espaces de travail, l'horloge, et l'état du son, du réseau, de la batterie et du reste, et chaque icône dessus ouvre un panneau où vous modifiez ces choses. C'est le seul élément du bureau qui reste toujours à l'écran, alors ça vaut le coup de savoir à quoi servent tous ces petits glyphes.

La barre supérieure fait partie du shell Omarchy, le programme unique qui dessine aussi le menu, les notifications, les fenêtres contextuelles de volume et de luminosité, et l'écran de verrouillage. C'est pour ça qu'elle s'accorde parfaitement au thème de tout le reste et qu'un panneau s'ouvre instantanément au lieu de lancer une nouvelle application.

## Ce qu'elle affiche par défaut

La barre supérieure comporte trois sections :

- **Gauche :** le logo Omarchy (qui ouvre le menu Omarchy) et les indicateurs d'espaces de travail.
- **Centre :** les [indicateurs](#indicators) d'état, l'horloge, Elsewhen (une horloge mondiale), la météo, et un badge de mise à jour Omarchy.
- **Droite :** la zone système (les icônes des applications en cours d'exécution), la disposition du clavier, les agents, le bluetooth, l'audio, le réseau, l'affichage, et l'alimentation.

![La partie gauche de la barre supérieure : le logo Omarchy et les numéros des espaces de travail](images/top-bar-left.webp)
![Le centre de la barre supérieure : les indicateurs d'état, l'horloge, l'horloge mondiale et la météo](images/top-bar-center.webp)

![La partie droite de la barre supérieure : la zone système, puis les agents, le bluetooth, l'audio, l'affichage, le réseau et l'alimentation](images/top-bar-right.webp)

Quelques-uns de ces éléments ne s'affichent que lorsqu'ils ont quelque chose à dire :

- La disposition du clavier n'apparaît que si vous avez configuré plus d'une disposition ou méthode de saisie.
- Le badge de mise à jour n'apparaît que lorsqu'une mise à jour Omarchy est en attente.
- Un widget caméra apparaît à droite pendant que votre webcam est utilisée, avec le gamma, le contraste et la saturation de son image.
- Un widget Shure MV7+ apparaît à droite pendant que ce microphone est branché.

## Cliquer un peu partout

Presque chaque widget fait quelque chose au clic gauche, droit et central, et plusieurs réagissent au défilement. C'est l'aspect que les gens ratent : c'est sous les boutons droit et central que se cache une bonne partie des choses intéressantes.

| Widget | Gauche | Droite | Central / défilement |
| --- | --- | --- | --- |
| Menu | Menu Omarchy | Nouveau terminal | — |
| Espaces de travail | Placer le focus sur cet espace de travail sur ce moniteur | — | Défilement : espace de travail suivant/précédent |
| Horloge | Fenêtre contextuelle du calendrier | Faire défiler les formats d'étiquette | Central : sélecteur de fuseau horaire |
| Horloge mondiale | Panneau de l'horloge mondiale | Actualiser | Central : actualiser |
| Météo | Fenêtre contextuelle des prévisions | Météo complète sous forme de notification | Central : actualiser |
| Audio | Panneau audio | Couper le son | Central : panneau · défilement : volume |
| Microphone | Couper le micro | — | Central : panneau audio · défilement : volume d'entrée |
| Réseau | Panneau réseau | — | — |
| Bluetooth | Panneau Bluetooth | Activer/désactiver la radio | — |
| Affichage | Panneau d'affichage | — | Défilement : luminosité |
| Alimentation | Panneau d'alimentation | Afficher/masquer le pourcentage de batterie | — |
| Média | Lecture/pause | Fenêtre contextuelle de la pochette | Central : suivant · défilement : précédent/suivant |
| Agents | Panneau des agents | Lancer votre agent | Central : actualiser l'utilisation |
| Zone système | Survoler pour révéler le tiroir | Clic droit sur le chevron pour gérer | — |
| Mise à jour Omarchy | Lancer la mise à jour | — | — |

Tout ce qui figure dans ce tableau n'est pas sur votre barre supérieure dès l'installation. Le widget média (ce qui est en cours de lecture, avec un titre et un artiste qui défilent) et le widget microphone sont tous deux intégrés, mais désactivés par défaut. Ajoutez-les si vous les voulez, comme décrit sous [réorganiser la barre](#rearranging-the-bar).

## Les panneaux

Cliquer sur une icône de la barre supérieure ouvre un panneau, qui est une vraie fenêtre contextuelle avec des curseurs, des listes et une navigation au clavier plutôt qu'une infobulle. Chacun dispose aussi d'un raccourci clavier, donc vous n'avez jamais à viser un glyphe de 16 pixels :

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
| `Super + Ctrl + 1-9` | Activer/désactiver le n-ième panneau dans la section de droite |

Bluetooth, Audio, Affichage et Alimentation se trouvent aussi dans le menu Omarchy sous _Configuration > Matériel_, et Wi-Fi sous _Configuration > Réseau_, chacun tant que son icône est sur la barre.

Les panneaux ne sont pas de simples relevés. C'est là que vous faites réellement les choses :

- **Audio** dispose d'un curseur de volume principal, d'un sélecteur de périphérique de sortie et d'un mixeur par application, donc vous pouvez baisser le son de ce seul onglet de navigateur sans toucher à tout le reste.
- **Réseau** cherche les Wi-Fi, affiche la force du signal, se connecte, et vous laisse choisir un fournisseur DNS.
- **Bluetooth** liste vos périphériques avec la connexion/déconnexion et les niveaux de batterie. L'appairage d'un nouvel appareil est couvert sous [son et Bluetooth](#sound-and-bluetooth).
- **Alimentation** affiche la charge, la capacité et l'état de santé de votre batterie, et combien de batterie la dernière mise en veille a consommée. Il représente graphiquement les dernières 24 heures de niveau de batterie et de temps sur secteur (survolez une heure pour voir ce qu'elle a consommé) à côté de votre temps d'écran allumé. Il limite aussi la charge pour ménager la batterie (avec une recharge ponctuelle à 100 % pour quand vous voyagez), et change les profils d'alimentation (il retient un choix distinct pour la batterie et pour l'AC).
- **Affichage** montre un seul écran à la fois, avec sa luminosité, la taille du texte, l'échelle, la résolution et le taux de rafraîchissement. Avec plus d'un écran, une carte en dessous les montre tous à leurs tailles relatives : glissez-en un à côté d'un autre pour les disposer, faites un clic droit sur l'un pour le faire pivoter, ou basculez l'ensemble de la configuration entre Étendre et Miroir. Voir [moniteurs](34-monitors.md) pour en savoir plus.
- **Horloge** ouvre une grille mensuelle avec les numéros de semaine ISO et la navigation d'un mois à l'autre.
- **Horloge mondiale** garde une ligne par ville, avec sa météo et le déroulement de sa journée. La recherche trouve les petites villes aussi bien que les fuseaux horaires, donc Fort Lauderdale est Fort Lauderdale et non New York. Si la ligne du haut indique la mauvaise ville, cliquez dessus et dites où vous êtes. Choisissez un endroit sur un autre fuseau horaire et l'horloge système s'y déplace aussi, ce qui est pratique quand vous voyagez. Survolez une ville et cliquez sur le bouton personne pour dire qui y habite : des noms ordinaires, ou des identifiants GitHub `@` pour y associer leurs visages.

Chaque panneau réagit au clavier aussi bien qu'à la souris : les flèches déplacent, `Return` active, `Tab` passe au panneau voisin, et `Esc` ferme.

`Super + Ctrl + 1-9` compte les panneaux de gauche à droite dans la section de droite, en sautant la zone système puisqu'elle n'a pas de panneau propre. Le numéro correspond donc à l'icône que vous pointeriez.

### Tailscale et Dropbox

Deux widgets supplémentaires apparaissent sur la barre supérieure uniquement une fois que vous avez installé le service correspondant depuis _Installer > Service_, et tous deux font plus que rapporter un état. Voir [applications et services commerciaux](22-commercial-apps-services.md) pour les services eux-mêmes.

Le panneau **Tailscale** connecte et déconnecte votre tailnet (le réseau privé que Tailscale crée avec vos machines), bascule entre les comptes, et choisit un nœud de sortie, une machine par laquelle votre trafic internet sort (vos propres machines et les régions Mullvad apparaissent toutes dans cette liste).

Il parcourt aussi vos machines. Une machine sélectionnée, `s` lui envoie des fichiers via Taildrop, le transfert de fichiers de Tailscale, qui est le moyen le plus rapide de déplacer un fichier vers votre téléphone ou un autre ordinateur portable. `c` copie l'IP de la machine, `n` son nom, et `d` son nom DNS complet. Il y a aussi un bouton d'envoi sur chaque ligne de machine, si vous préférez cliquer. La même chose depuis le terminal est `omarchy tailscale send <machine> [file...]`. Voir [réseau](36-networking.md) pour en savoir plus.

Le panneau **Dropbox** gère la connexion, affiche combien d'espace de stockage vous avez utilisé, et liste les fichiers récemment synchronisés.

Supprimer l'un ou l'autre service retire son widget de la barre supérieure.

## Son et Bluetooth

Deux panneaux couvrent tout ce qui concerne ce que vous entendez et ce qui vous entend : Audio sur `Super + Ctrl + A` et Bluetooth sur `Super + Ctrl + B`. Tous deux s'ouvrent aussi depuis leurs icônes dans la barre supérieure.

### Connecter des écouteurs, enceintes, souris et claviers Bluetooth

1. Mettez l'appareil en mode appairage. C'est généralement un appui long sur son bouton d'alimentation ou Bluetooth jusqu'à ce qu'un voyant clignote.
2. Ouvrez le panneau Bluetooth avec `Super + Ctrl + B`. Il lance une recherche dès qu'il s'ouvre. Si Bluetooth est désactivé, activez-le d'abord dans le panneau.
3. Trouvez l'appareil sous _DISPONIBLES_ et appuyez sur _Appairer_.

C'est tout. L'appareil passe sous _CONNECTÉS_, et à partir de là il se reconnecte tout seul quand il est allumé à proximité. Il reste dans le panneau sous _APPAIRÉS_ pendant son absence, où vous pouvez le _Connecter_ à la main, le _Déconnecter_, ou l'_Oublier_ pour recommencer.

Si le son continue de sortir de l'ordinateur portable après la connexion des écouteurs, choisissez-les comme sortie dans le panneau Audio.

### Choisir d'où sort le son et où il entre

Le panneau Audio comporte trois parties :

- _SORTIE_ a le volume, et tous les endroits où le son peut aller : les haut-parleurs de l'ordinateur portable, des écouteurs, un moniteur via HDMI, une enceinte Bluetooth. Cliquez sur l'un pour tout y envoyer, y compris ce qui est déjà en cours de lecture. Les AirPods avec réduction de bruit affichent aussi ici leur batterie et trois modes d'écoute : _Noiseless_ coupe le monde extérieur, _Adaptive_ s'y ajuste, et _Transparent_ le laisse entrer.
- _ENTRÉE_ fait la même chose pour les microphones.
- _SOURCES_ liste chaque application qui émet du son en ce moment avec un volume propre, donc vous pouvez baisser un onglet de navigateur ou un jeu sans toucher au reste. Elle n'apparaît que pendant que quelque chose est en cours de lecture.

Au clavier, les touches de volume et de coupure du son font ce que vous attendez, et `Alt` avec volume haut ou bas procède par pas plus fins. `Shift + Mute` passe à la sortie suivante, ce qui est le moyen rapide de basculer entre haut-parleurs et écouteurs. La touche de coupure du microphone coupe le micro.

### Depuis le terminal

| Commande | Ce qu'elle fait |
| --- | --- |
| `omarchy bluetooth status` | Si Bluetooth est activé, et ce qui est connecté |
| `omarchy bluetooth on`, `off`, `toggle` | La radio Bluetooth, mémorisée au fil des redémarrages |
| `omarchy bluetooth scan` | Rechercher les appareils à proximité |
| `omarchy bluetooth pair "AirPods Pro"` | Appairer, approuver et connecter un appareil, par nom ou adresse |
| `omarchy bluetooth connect`, `disconnect`, `forget` | La même chose que les boutons du panneau |
| `omarchy audio output switch` | Passer à la sortie suivante |
| `omarchy audio output volume raise`, `lower`, `mute-toggle` | Volume, ou `+1` et `-1` pour des pas fins |
| `omarchy audio input mute` | Couper ou rétablir le microphone |

Si le son ou Bluetooth cesse complètement de fonctionner, voir [dépannage](50-troubleshooting.md).

## Indicateurs

Le petit groupe au centre est le widget des indicateurs. Ce sont des glyphes d'état pour les modes que vous avez activés : ne pas déranger, lumière nocturne, un [rappel](13-reminders.md) en file d'attente, un enregistrement d'écran actif, et rester éveillé, plus des avertissements rouges tant que sudo sans mot de passe ou la [connexion sans mot de passe](49-security.md#passwordless-login) est activée. Ils s'allument quand le mode est actif et restent sinon discrets. Survolez juste à côté d'eux, là où se placeraient les inactifs, et ceux-ci apparaissent en fondu atténué, donc vous pouvez cliquer sur l'un pour l'activer sans connaître son raccourci clavier. Cliquer sur un indicateur actif le désactive. Un dernier est uniquement d'état : une session à distance s'allume en rouge pendant que quelqu'un est connecté à cette machine via gliff. Les modes eux-mêmes sont couverts dans [bascules](16-toggles-idle-screensaver.md).

Si vous préférez qu'ils soient toujours visibles, définissez `alwaysShow` à `true` sur l'entrée `omarchy.indicators` dans [le fichier de configuration](#the-config-file). Et si seuls certains vous intéressent, listez ceux que vous voulez dans `items` : `["Dnd", "Reminder", "NightLight"]`. Vous pouvez avoir plus d'un widget d'indicateurs, donc différentes sections peuvent afficher différents sous-ensembles.

## Réorganiser la barre

Vous n'avez pas à ouvrir un fichier de configuration pour déplacer les choses. Vous le faites à la souris :

- **Déplacer la barre.** Attrapez un coin vide de la barre autour du centre et glissez-le vers un autre bord de l'écran, et la barre s'y déplace. Gauche, droite, haut ou bas fonctionnent tous, et chaque widget s'adapte (les barres verticales reviennent à des formes compactes uniquement en icônes). Un clic maintenu lance le même glissement.
- **Changer son arrière-plan.** Double-cliquez avec le bouton gauche sur ce même espace vide pour faire défiler l'arrière-plan de la barre de transparent à vitré à opaque.
- **Déplacer un widget.** Glissez n'importe quel widget pour le réordonner ou le jeter dans une autre section. Les autres widgets s'écartent pour faire de la place là où il atterrira.

Le milieu de la barre est une boîte : tout ce qui s'y trouve reste centré comme un seul groupe, et les widgets de chaque côté s'accrochent à ses bords. Pendant que vous glissez un widget, la boîte s'affiche comme un contour, ou comme une ligne traversant la barre quand elle est vide, et vous pouvez déposer dans la boîte ou à côté d'elle. Quand un dépôt atterrirait dans la boîte, la boîte grandit pour y accueillir le widget.

Un widget que vous voulez garder sous la main mais pas toujours en vue peut aller dans le tiroir de la zone système : glissez-le sur la zone système, et le tiroir s'ouvre pour l'accueillir. Il s'y place après les icônes des applications, s'affiche chaque fois que le tiroir le fait, et garde son tiroir ouvert pendant que son panneau est affiché. Glissez-le de nouveau sur la barre pour le remettre en place.

Si vous préférez choisir depuis un menu, _Apparence > Barre de menu_ contient la position, et _Arrière-plan_ choisit la façon dont la barre est dessinée : _Opaque_, _Vitré_ (transparent, avec ce qui se trouve derrière flouté), ou _Transparent_.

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

## Masquer la barre

`Super + Shift + Space` masque la barre et la réaffiche. Les panneaux et les raccourcis clavier continuent de fonctionner, vous récupérez simplement les pixels. C'est aussi dans le menu sous _Apparence > Barre de menu > Masquer_.

## Le fichier de configuration

Tout est stocké dans `~/.config/omarchy/shell.json`, sous la clé `bar`. En voici une version réduite :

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

Chaque widget est une entrée dans l'un des cinq tableaux de disposition, et ses réglages se trouvent directement sur cette entrée. Il n'y a pas de fichier de réglages séparé et pas de sous-objet `config`. Les `format`, `formatAlt` (celui vers lequel le clic droit fait défiler) et `verticalFormat` de l'horloge vivent tous juste là sur `{ "id": "omarchy.clock" }`.

`center` est la boîte au milieu de la barre : tout ce qui s'y trouve est centré sur l'écran comme un seul groupe. `centerBegin` et `centerEnd` s'accrochent de chaque côté de la boîte, ce qui permet à l'horloge de rester parfaitement au centre même quand la météo et le badge de mise à jour vont et viennent. Mettez plus d'un widget dans `center` et ils seront centrés ensemble ; laissez-le vide et `centerBegin` et `centerEnd` se rejoignent au milieu de la barre.

Une règle qui vaut la peine d'être intégrée : **une fois que vous avez votre propre `shell.json`, c'est celui qui compte**. Tant que vous ne personnalisez rien, le shell lit le fichier par défaut d'Omarchy. Dès l'instant où vous glissez un widget, exécutez `omarchy bar`, ou modifiez le fichier vous-même, il vous appartient. Omarchy ne fusionne pas ses valeurs par défaut dans votre fichier, donc les nouveaux widgets par défaut des futures versions d'Omarchy n'apparaîtront pas automatiquement sur votre barre. `omarchy bar defaults` remet la disposition livrée par défaut chaque fois que vous voulez repartir de zéro.

Le même fichier contient aussi vos délais d'inactivité au niveau supérieur, en dehors de la clé `bar`. Voir [inactivité](16-toggles-idle-screensaver.md#idle).
