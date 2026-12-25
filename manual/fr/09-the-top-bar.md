# La barre supérieure

La bande qui longe le haut de votre écran, c'est la barre supérieure. Elle affiche vos espaces de travail, l'horloge, et l'état du son, du réseau, de la batterie et du reste, et chaque icône qu'elle porte ouvre un panneau où vous modifiez ces choses. C'est le seul élément du bureau qui reste toujours à l'écran, alors ça vaut le coup de savoir à quoi servent tous ces petits glyphes.

La barre supérieure fait partie du shell Omarchy, le programme unique qui dessine aussi le menu, les notifications, les fenêtres contextuelles de volume et de luminosité, et l'écran de verrouillage. C'est pour ça qu'elle s'accorde parfaitement à tout le reste et qu'un panneau s'ouvre instantanément au lieu de lancer une nouvelle application.

## Ce qu'elle affiche par défaut

La barre supérieure comporte trois sections :

- **À gauche :** le logo Omarchy (qui ouvre le menu Omarchy) et les indicateurs d'espaces de travail.
- **Au centre :** les [indicateurs](#indicators) d'état, l'horloge, Elsewhen (une horloge mondiale), la météo, et un badge de mise à jour Omarchy.
- **À droite :** la zone système (les icônes des applications en cours d'exécution), la disposition du clavier, les agents, le bluetooth, l'audio, le réseau, l'affichage, et l'alimentation.

![La gauche de la barre supérieure : le logo Omarchy et les numéros des espaces de travail](images/top-bar-left.webp)
![Le centre de la barre supérieure : les indicateurs d'état, l'horloge, l'horloge mondiale et la météo](images/top-bar-center.webp)

![La droite de la barre supérieure : la zone système, puis les agents, le bluetooth, l'audio, l'affichage, le réseau et l'alimentation](images/top-bar-right.webp)

Quelques-uns n'apparaissent que lorsqu'ils ont quelque chose à dire :

- La disposition du clavier n'apparaît que si vous avez configuré plus d'une disposition ou méthode de saisie.
- Le badge de mise à jour n'apparaît que lorsqu'une mise à jour Omarchy est en attente.
- Un widget caméra apparaît à droite pendant que votre webcam est en cours d'utilisation, avec le gamma, le contraste et la saturation de son image.
- Un widget Shure MV7+ apparaît à droite pendant que ce microphone est branché.

## Les différents clics

Presque chaque widget fait quelque chose au clic gauche, droit et central, et plusieurs réagissent au défilement. C'est le point que tout le monde rate : c'est sur les boutons droit et central que se cache une bonne partie des meilleures fonctions.

| Widget | Gauche | Droit | Central / défilement |
| --- | --- | --- | --- |
| Menu | Menu Omarchy | Nouveau terminal | — |
| Espaces de travail | Placer le focus sur cet espace de travail sur ce moniteur | — | Défilement : espace de travail suivant/précédent |
| Horloge | Fenêtre contextuelle du calendrier | Faire défiler les formats de l'étiquette | Central : sélecteur de fuseau horaire |
| Horloge mondiale | Panneau de l'horloge mondiale | Actualiser | Central : actualiser |
| Météo | Fenêtre contextuelle des prévisions | Météo complète sous forme de notification | Central : actualiser |
| Audio | Panneau audio | Couper le son | Central : panneau · défilement : volume |
| Microphone | Couper le micro | — | Central : panneau audio · défilement : volume d'entrée |
| Réseau | Panneau réseau | — | — |
| Bluetooth | Panneau Bluetooth | Activer/désactiver la radio | — |
| Affichage | Panneau d'affichage | — | Défilement : luminosité |
| Alimentation | Panneau d'alimentation | Afficher/masquer le pourcentage de la batterie | — |
| Média | Lecture/pause | Fenêtre contextuelle de la pochette | Central : suivant · défilement : précédent/suivant |
| Agents | Panneau des agents | Lancer votre agent | Central : actualiser l'utilisation |
| Zone système | Survoler pour révéler le tiroir | Clic droit sur le chevron pour gérer | — |
| Mise à jour Omarchy | Lancer la mise à jour | — | — |

Tout ce qui figure dans ce tableau n'est pas sur votre barre supérieure dès le départ. Le widget média (ce qui est en cours de lecture, avec le titre et l'artiste qui défilent) et le widget microphone sont tous les deux intégrés, mais désactivés par défaut. Ajoutez-les si vous les voulez, comme décrit dans [réorganiser la barre](#rearranging-the-bar).

## Les panneaux

Cliquer sur une icône de la barre supérieure ouvre un panneau, c'est-à-dire une vraie fenêtre contextuelle avec des curseurs, des listes et une navigation au clavier, pas une simple info-bulle. Chacun a aussi un raccourci clavier, alors vous n'avez jamais à viser un glyphe de 16 pixels :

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
| `Super + Ctrl + 1-9` | Basculer le énième panneau dans la section de droite |

Bluetooth, Audio, Affichage et Alimentation se trouvent aussi dans le menu Omarchy, sous _Configuration > Matériel_, et le Wi-Fi sous _Configuration > Réseau_, chacun tant que son icône est sur la barre.

Les panneaux ne sont pas de simples relevés. C'est là que vous faites vraiment les choses :

- **Audio** comporte un curseur de volume principal, un sélecteur de périphérique de sortie et un mixeur par application, alors vous pouvez baisser le son de cet onglet de navigateur sans toucher à tout le reste.
- **Réseau** recherche les réseaux Wi-Fi, affiche la force du signal, se connecte et vous laisse choisir un fournisseur DNS.
- **Bluetooth** liste vos appareils avec les boutons connecter/déconnecter et les niveaux de batterie. L'appairage d'un nouvel appareil est couvert dans [son et Bluetooth](#sound-and-bluetooth).
- **Alimentation** affiche la charge, la taille et la santé de votre batterie, et la quantité de batterie consommée par la dernière mise en veille. Elle trace les 24 dernières heures de niveau de batterie et de temps sur secteur (survolez une heure pour voir ce qu'elle a consommé) en regard de votre temps d'écran allumé. Elle limite aussi la charge pour épargner la batterie (avec un remplissage unique à 100 % pour quand vous voyagez) et bascule entre les profils d'alimentation (elle retient un choix distinct sur batterie et sur secteur).
- **Affichage** montre un seul écran à la fois, avec sa luminosité, la taille du texte, l'échelle, la résolution et le taux de rafraîchissement. Avec plus d'un écran, une carte en dessous les montre tous à leurs tailles relatives : faites-en glisser un à côté d'un autre pour les agencer, cliquez droit sur l'un d'eux pour le faire pivoter, ou basculez l'ensemble entre Étendre et Miroir. Voir [écrans](34-monitors.md) pour en savoir plus.
- **Horloge** ouvre une grille mensuelle avec les numéros de semaine ISO et la navigation d'un mois à l'autre.
- **Horloge mondiale** garde une ligne par ville, avec sa météo et le cours de sa journée. La recherche trouve les petites villes aussi bien que les fuseaux horaires, alors Fort Lauderdale est Fort Lauderdale et non New York. Si la ligne du haut indique la mauvaise ville, cliquez dessus et dites où vous êtes. Choisissez un endroit dans un autre fuseau horaire et l'horloge système s'y déplace aussi, ce qui est pratique quand vous voyagez. Survolez une ville et cliquez sur le bouton en forme de personne pour dire qui y habite : des noms ordinaires, ou des identifiants GitHub `@` pour emporter leurs visages avec.

Chaque panneau se pilote aussi au clavier : les flèches déplacent, `Return` active, `Tab` passe au panneau voisin et `Esc` ferme.

`Super + Ctrl + 1-9` compte les panneaux de gauche à droite dans la section de droite, en sautant la zone système puisqu'elle n'a pas de panneau propre. Le numéro correspond donc à l'icône que vous viseriez.

### Tailscale et Dropbox

Deux widgets supplémentaires apparaissent sur la barre supérieure seulement une fois que vous avez installé le service correspondant depuis _Installation > Service_, et tous les deux font plus que signaler un état. Voir [applications et services commerciaux](22-commercial-apps-services.md) pour les services eux-mêmes.

Le panneau **Tailscale** connecte et déconnecte votre tailnet (le réseau privé que Tailscale crée avec vos machines), bascule entre les comptes et choisit un nœud de sortie, une machine par laquelle votre trafic internet ressort (vos propres machines et les régions Mullvad apparaissent toutes dans cette liste).

Il parcourt aussi vos machines. Une fois l'une d'elles sélectionnée, `s` lui envoie des fichiers via Taildrop, le transfert de fichiers de Tailscale, qui est le moyen le plus rapide d'envoyer un fichier vers votre téléphone ou un autre portable. `c` copie l'IP de la machine, `n` son nom et `d` son nom DNS complet. Il y a aussi un bouton d'envoi sur chaque ligne de machine, si vous préférez cliquer. L'équivalent depuis le terminal est `omarchy tailscale send <machine> [file...]`. Voir [réseau](36-networking.md) pour en savoir plus.

Le panneau **Dropbox** gère la connexion, affiche l'espace de stockage que vous avez utilisé et liste les fichiers récemment synchronisés.

Supprimer l'un ou l'autre service retire son widget de la barre supérieure.

## Son et Bluetooth

Deux panneaux couvrent tout ce qui concerne ce que vous entendez et ce qui vous entend : Audio avec `Super + Ctrl + A` et Bluetooth avec `Super + Ctrl + B`. Tous les deux s'ouvrent aussi depuis leurs icônes dans la barre supérieure.

### Connecter des écouteurs, des enceintes, des souris et des claviers Bluetooth

1. Mettez l'appareil en mode appairage. C'est en général un appui long sur son bouton d'alimentation ou Bluetooth jusqu'à ce qu'un voyant clignote.
2. Ouvrez le panneau Bluetooth avec `Super + Ctrl + B`. Il lance une recherche dès qu'il s'ouvre. Si Bluetooth est désactivé, activez-le d'abord dans le panneau.
3. Trouvez l'appareil sous _DISPONIBLES_ et appuyez sur _Associer_.

C'est tout. L'appareil monte dans _CONNECTÉS_, et à partir de là il se reconnecte tout seul quand il est allumé à proximité. Il reste dans le panneau sous _APPAIRÉS_ pendant son absence, où vous pouvez le _Connecter_ à la main, le _Déconnecter_, ou l'_Oublier_ pour repartir de zéro.

Si le son continue de sortir du portable après la connexion des écouteurs, choisissez-les comme sortie dans le panneau Audio.

### Choisir d'où sort le son et où il entre

Le panneau Audio comporte trois parties :

- _SORTIE_ comporte le volume, et tous les endroits où le son peut aller : les haut-parleurs du portable, les écouteurs, un moniteur en HDMI, une enceinte Bluetooth. Cliquez sur l'un d'eux pour tout envoyer là, y compris ce qui est déjà en cours de lecture.
- _ENTRÉE_ fait la même chose pour les microphones.
- _SOURCES_ liste chaque application qui produit du son en ce moment avec un volume propre, alors vous pouvez baisser le son d'un onglet de navigateur ou d'un jeu sans toucher au reste. Elle n'apparaît que pendant que quelque chose est en cours de lecture.

Au clavier, les touches de volume et de coupure du son font ce que vous attendez, et `Alt` avec le volume plus fort ou moins fort avance par pas plus fins. `Shift + Mute` passe à la sortie suivante, ce qui est le moyen rapide de basculer entre les haut-parleurs et les écouteurs. La touche de coupure du microphone coupe le micro.

### Depuis le terminal

| Commande | Ce qu'elle fait |
| --- | --- |
| `omarchy bluetooth status` | Si Bluetooth est activé, et ce qui est connecté |
| `omarchy bluetooth on`, `off`, `toggle` | La radio Bluetooth, mémorisée d'un redémarrage à l'autre |
| `omarchy bluetooth scan` | Rechercher les appareils à proximité |
| `omarchy bluetooth pair "AirPods Pro"` | Associer, approuver et connecter un appareil, par nom ou par adresse |
| `omarchy bluetooth connect`, `disconnect`, `forget` | La même chose que les boutons du panneau |
| `omarchy audio output switch` | Passer à la sortie suivante |
| `omarchy audio output volume raise`, `lower`, `mute-toggle` | Le volume, ou `+1` et `-1` pour des pas fins |
| `omarchy audio input mute` | Couper ou rétablir le microphone |

Si le son ou Bluetooth cesse complètement de fonctionner, voir [dépannage](50-troubleshooting.md).

## Indicateurs

Le petit groupe au centre, c'est le widget indicateurs. Ce sont des glyphes d'état pour les modes que vous avez activés : ne pas déranger, lumière de nuit, un [rappel](13-reminders.md) en file d'attente, un enregistrement d'écran en cours, et rester éveillé, plus des avertissements rouges pendant que sudo sans mot de passe ou la [connexion sans mot de passe](49-security.md#passwordless-login) est activée. Ils s'allument quand le mode est actif et sinon se font oublier. Survolez juste à côté d'eux, là où siégeraient les inactifs, et ceux-ci apparaissent en fondu, atténués, alors vous pouvez cliquer sur l'un d'eux pour l'activer sans connaître son raccourci clavier. Cliquer sur un indicateur actif le désactive. Un de plus est en lecture seule : une session à distance s'allume en rouge pendant que quelqu'un est connecté à cette machine via gliff. Les modes eux-mêmes sont couverts dans [bascules](16-toggles-idle-screensaver.md).

Si vous préférez qu'ils soient toujours visibles, définissez `alwaysShow` à `true` sur l'entrée `omarchy.indicators` dans [le fichier de configuration](#the-config-file). Et si seuls quelques-uns vous intéressent, listez ceux que vous voulez dans `items` : `["Dnd", "Reminder", "NightLight"]`. Vous pouvez avoir plus d'un widget indicateurs, alors différentes sections peuvent montrer différents sous-ensembles.

## Réorganiser la barre

Vous n'avez pas à ouvrir un fichier de configuration pour déplacer les choses. Vous le faites à la souris :

- **Déplacer la barre.** Attrapez un coin vide de la barre autour du centre et faites-la glisser vers un autre bord de l'écran, et la barre s'y déplace. Gauche, droite, haut ou bas, tout fonctionne, et chaque widget s'adapte (les barres verticales reviennent à des formes compactes, icônes seules). Un clic maintenu lance le même glisser-déplacer.
- **Changer son arrière-plan.** Double-cliquez avec le bouton gauche sur ce même espace vide pour faire défiler l'arrière-plan de la barre, de transparent à effet verre à opaque.
- **Déplacer un widget.** Faites glisser n'importe quel widget pour le réordonner ou le jeter dans une autre section. Les autres widgets s'écartent pour lui faire de la place là où il va atterrir.

Le milieu de la barre est une boîte : tout ce qui s'y trouve reste centré en un seul groupe, et les widgets de part et d'autre pendent à ses bords. Pendant que vous faites glisser un widget, la boîte s'affiche comme un contour, ou comme une ligne à travers la barre quand elle est vide, et vous pouvez déposer dedans ou à côté. Quand un dépôt atterrirait dans la boîte, la boîte grandit pour y accueillir le widget.

Un widget que vous voulez garder sous la main sans toujours l'avoir sous les yeux peut aller dans le tiroir de la zone système : faites-le glisser sur la zone système, et le tiroir s'ouvre pour l'accueillir. Il y reste après les icônes des applications, apparaît chaque fois que le tiroir apparaît, et garde son tiroir ouvert pendant que son panneau est affiché. Faites-le glisser de nouveau sur la barre pour le remettre en place.

Si vous préférez choisir depuis un menu, _Apparence > Barre de menus_ contient la position, et _Arrière-plan_ choisit la façon dont la barre est dessinée : _Opaque_, _Translucide_ (on voit à travers, avec ce qui se trouve derrière rendu flou), ou _Transparente_.

Les mêmes choses ont des commandes, ce qui est ce qu'il vous faut pour une installation [dotfiles](44-dotfiles.md) :

```bash
omarchy bar position bottom
omarchy bar background glassy  # opaque, glassy, none, or cycle
omarchy bar move omarchy.weather --section centerBegin --index 0
omarchy bar move omarchy.bluetooth --section tray  # into the tray's drawer
omarchy bar set omarchy.clock format "HH:mm"
omarchy bar defaults          # back to the shipped layout
```

Pour ajouter ou retirer complètement un widget, utilisez les commandes de plugin. `omarchy plugin list` affiche chaque widget que le shell connaît avec son id, et ensuite :

```bash
omarchy plugin enable omarchy.media --section centerEnd
omarchy plugin disable omarchy.weather
```

## Masquer la barre

`Super + Shift + Space` masque la barre et la réaffiche. Les panneaux et les raccourcis clavier continuent de fonctionner, vous récupérez juste les pixels. C'est aussi dans le menu, sous _Apparence > Barre de menus > Masquer_.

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

Chaque widget est une entrée dans l'un des cinq tableaux de disposition, et ses réglages se trouvent en ligne sur cette entrée. Il n'y a pas de fichier de réglages séparé et pas de sous-objet `config`. Le `format` de l'horloge, son `formatAlt` (ce vers quoi le clic droit fait défiler) et son `verticalFormat` vivent tous juste là, sur `{ "id": "omarchy.clock" }`.

`center` est la boîte au milieu de la barre : tout ce qui s'y trouve est centré sur l'écran en un seul groupe. `centerBegin` et `centerEnd` pendent de part et d'autre de la boîte, et c'est comme ça que l'horloge reste parfaitement centrée même pendant que la météo et le badge de mise à jour vont et viennent. Mettez plus d'un widget dans `center` et ils sont centrés ensemble ; laissez-le vide et `centerBegin` et `centerEnd` se rejoignent au milieu de la barre.

Une règle qui vaut la peine d'être intégrée : **une fois que vous avez votre propre `shell.json`, c'est lui qui compte**. Tant que vous ne personnalisez rien, le shell lit le fichier par défaut d'Omarchy. Dès que vous faites glisser un widget, que vous lancez `omarchy bar`, ou que vous modifiez le fichier vous-même, il vous appartient. Omarchy ne fusionne pas ses valeurs par défaut dans votre fichier, alors les nouveaux widgets par défaut des futures versions d'Omarchy n'apparaîtront pas automatiquement sur votre barre. `omarchy bar defaults` remet la disposition fournie en place chaque fois que vous voulez repartir d'une page blanche.

Le même fichier contient aussi vos délais de veille au niveau supérieur, en dehors de la clé `bar`. Voir [veille](16-toggles-idle-screensaver.md#idle).
