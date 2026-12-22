# La barre supérieure

La bande en haut de votre écran, c'est la barre supérieure. Elle affiche vos espaces de travail, l'horloge et l'état du son, du réseau, de la batterie et du reste, et chaque icône dessus ouvre un panneau où vous modifiez ces réglages. C'est le seul élément du bureau toujours à l'écran, alors ça vaut le coup de savoir à quoi servent tous ces petits glyphes.

La barre supérieure fait partie du shell Omarchy, le programme unique qui dessine aussi le menu, les notifications, les fenêtres contextuelles de volume et de luminosité, et l'écran de verrouillage. C'est pour ça qu'elle s'accorde parfaitement avec tout le reste et qu'un panneau s'ouvre instantanément au lieu de lancer une nouvelle application.

## Ce qu'elle affiche par défaut

La barre supérieure comporte trois sections :

- **Gauche :** le logo Omarchy (qui ouvre le menu Omarchy) et les indicateurs d'espaces de travail.
- **Centre :** les [indicateurs](#indicators) d'état, l'horloge, Elsewhen (une horloge mondiale), la météo et un badge de mise à jour Omarchy.
- **Droite :** la zone de notification (les icônes des applications en cours d'exécution), la disposition du clavier, les agents, Bluetooth, l'audio, le réseau, l'affichage et l'alimentation.

![Le côté gauche de la barre supérieure : le logo Omarchy et les numéros des espaces de travail](images/top-bar-left.webp)
![Le centre de la barre supérieure : les indicateurs d'état, l'horloge, l'horloge mondiale et la météo](images/top-bar-center.webp)

![Le côté droit de la barre supérieure : la zone de notification, puis les agents, Bluetooth, l'audio, l'affichage, le réseau et l'alimentation](images/top-bar-right.webp)

Quelques-uns n'apparaissent que lorsqu'ils ont quelque chose à dire :

- La disposition du clavier n'apparaît que si vous avez configuré plus d'une disposition ou méthode de saisie.
- Le badge de mise à jour n'apparaît que lorsqu'une mise à jour Omarchy est en attente.
- Un widget de caméra apparaît à droite pendant que votre webcam est utilisée, avec le gamma, le contraste et la saturation de son image.
- Un widget Shure MV7+ apparaît à droite pendant que ce microphone est branché.

## Cliquer un peu partout

Presque chaque widget réagit au clic gauche, droit et du milieu, et plusieurs réagissent au défilement. C'est là que les gens passent à côté de quelque chose : les boutons droit et du milieu cachent une bonne partie des meilleures fonctions.

| Widget | Gauche | Droite | Milieu / défilement |
| --- | --- | --- | --- |
| Menu | Menu Omarchy | Nouveau terminal | — |
| Espaces de travail | Mettre le focus sur cet espace de travail sur ce moniteur | — | Défilement : espace de travail suivant/précédent |
| Horloge | Fenêtre contextuelle du calendrier | Faire défiler les formats de l'étiquette | Milieu : sélecteur de fuseau horaire |
| Horloge mondiale | Panneau de l'horloge mondiale | Actualiser | Milieu : actualiser |
| Météo | Fenêtre contextuelle des prévisions | Météo complète sous forme de notification | Milieu : actualiser |
| Audio | Panneau audio | Couper le son | Milieu : panneau · défilement : volume |
| Microphone | Couper le micro | — | Milieu : panneau audio · défilement : volume d'entrée |
| Réseau | Panneau réseau | — | — |
| Bluetooth | Panneau Bluetooth | Activer/désactiver la radio | — |
| Affichage | Panneau d'affichage | — | Défilement : luminosité |
| Alimentation | Panneau d'alimentation | Afficher/masquer le pourcentage de batterie | — |
| Média | Lecture/pause | Fenêtre contextuelle de la pochette | Milieu : suivant · défilement : précédent/suivant |
| Agents | Panneau des agents | Lancer votre agent | Milieu : actualiser l'utilisation |
| Zone de notification | Survoler pour révéler le tiroir | Clic droit sur le chevron pour gérer | — |
| Mise à jour Omarchy | Lancer la mise à jour | — | — |

Tout ce qui figure dans ce tableau n'est pas sur votre barre supérieure dès le départ. Le widget média (ce qui est en cours de lecture, avec le titre et l'artiste qui défilent) et le widget du microphone sont tous deux intégrés mais désactivés par défaut. Ajoutez-les si vous les voulez, comme décrit sous [réorganiser la barre](#rearranging-the-bar).

## Les panneaux

Cliquer sur une icône de la barre supérieure ouvre un panneau, qui est une vraie fenêtre contextuelle avec des curseurs, des listes et une navigation au clavier plutôt qu'une infobulle. Chacun a aussi un raccourci clavier, pour ne jamais avoir à viser un glyphe de 16 pixels :

| Raccourci | Panneau |
| --- | --- |
| `Super + Ctrl + A` | Audio |
| `Super + Ctrl + N` | Réseau |
| `Super + Ctrl + B` | Bluetooth |
| `Super + Ctrl + D` | Affichage |
| `Super + Ctrl + P` | Alimentation |
| `Super + Ctrl + Alt + D` | Calendrier |
| `Super + Ctrl + Alt + E` | Horloge mondiale |
| `Super + Ctrl + X` | Agents |
| `Super + Ctrl + 1-9` | Basculer le énième panneau de la section de droite |

Les panneaux ne sont pas de simples affichages. C'est là que vous faites vraiment les choses :

- **Audio** propose un curseur de volume principal, un sélecteur de périphérique de sortie et un mixeur par application, pour baisser cet onglet de navigateur sans toucher à tout le reste.
- **Réseau** recherche les réseaux Wi-Fi, affiche la force du signal, se connecte et vous laisse choisir un fournisseur DNS.
- **Bluetooth** liste vos appareils avec connexion/déconnexion et niveaux de batterie. Appairer un nouvel appareil est expliqué sous [son et Bluetooth](#sound-and-bluetooth).
- **Alimentation** affiche la charge, la taille et la santé de votre batterie, et la quantité de batterie consommée pendant la dernière veille. Il trace les dernières 24 heures de niveau de batterie et de temps sur secteur (survolez une heure pour voir ce qu'elle a consommé) ainsi que votre temps d'écran allumé. Il limite aussi la charge pour ménager la batterie (avec une recharge ponctuelle à 100 % pour vos déplacements) et change de profil d'alimentation (il retient un choix distinct pour la batterie et pour l'AC).
- **Affichage** montre un écran à la fois, avec sa luminosité, la taille du texte, l'échelle, la résolution et le taux de rafraîchissement. Avec plus d'un écran, une carte en dessous les montre tous dans leurs tailles relatives : faites-en glisser un à côté d'un autre pour les disposer, faites un clic droit sur l'un d'eux pour le faire pivoter, ou basculez l'ensemble entre Étendre et Miroir. Voir [écrans](34-monitors.md) pour en savoir plus.
- **Horloge** ouvre une grille mensuelle avec les numéros de semaine ISO et la navigation d'un mois à l'autre.
- **Horloge mondiale** garde une ligne par ville, avec sa météo et le déroulement de sa journée. La recherche trouve les villes aussi bien que les fuseaux horaires, donc Fort Lauderdale reste Fort Lauderdale et pas New York. Si la ligne du haut indique la mauvaise ville, cliquez dessus et dites où vous êtes. Choisissez un endroit dans un autre fuseau horaire et l'horloge système s'y déplace aussi, ce qui est pratique en voyage. Survolez une ville et cliquez sur le bouton représentant une personne pour dire qui y habite : des noms simples, ou des identifiants GitHub précédés de `@` pour amener leurs visages avec.

Chaque panneau accepte aussi bien le clavier que la souris : les flèches déplacent, `Return` active, `Tab` passe au panneau voisin et `Esc` ferme.

`Super + Ctrl + 1-9` compte les panneaux de gauche à droite dans la section de droite, en sautant la zone de notification puisqu'elle n'a pas de panneau propre. Le numéro correspond donc à l'icône que vous montreriez du doigt.

### Tailscale et Dropbox

Deux widgets supplémentaires apparaissent sur la barre supérieure seulement une fois que vous installez le service correspondant depuis _Installation > Service_, et tous deux font plus que signaler un état. Voir [applications et services commerciaux](22-commercial-apps-services.md) pour les services eux-mêmes.

Le panneau **Tailscale** connecte et déconnecte votre tailnet (le réseau privé que Tailscale crée avec vos machines), change de compte et choisit un nœud de sortie, une machine par laquelle votre trafic Internet sort (vos propres machines et les régions Mullvad apparaissent toutes dans cette liste).

Il parcourt aussi vos machines. Une fois l'une d'elles sélectionnée, `s` lui envoie des fichiers via Taildrop, le transfert de fichiers de Tailscale, qui est le moyen le plus rapide d'envoyer un fichier sur votre téléphone ou un autre ordinateur portable. `c` copie l'IP de la machine, `n` son nom et `d` son nom DNS complet. Il y a aussi un bouton d'envoi sur chaque ligne de machine, si vous préférez cliquer. L'équivalent depuis le terminal est `omarchy tailscale send <machine> [file...]`. Voir [réseau](36-networking.md) pour en savoir plus.

Le panneau **Dropbox** gère la connexion, affiche l'espace de stockage que vous avez utilisé et liste les fichiers récemment synchronisés.

Retirer l'un ou l'autre service enlève aussi son widget de la barre supérieure.

## Son et Bluetooth

Deux panneaux couvrent tout ce qui concerne ce que vous entendez et ce qui vous entend : Audio sur `Super + Ctrl + A` et Bluetooth sur `Super + Ctrl + B`. Tous deux s'ouvrent aussi depuis leurs icônes dans la barre supérieure.

### Connecter des écouteurs, des enceintes, des souris et des claviers Bluetooth

1. Mettez l'appareil en mode appairage. C'est généralement un appui long sur son bouton d'alimentation ou Bluetooth jusqu'à ce qu'un voyant clignote.
2. Ouvrez le panneau Bluetooth avec `Super + Ctrl + B`. Il lance une recherche dès qu'il s'ouvre. Si Bluetooth est désactivé, activez-le d'abord dans le panneau.
3. Trouvez l'appareil sous _DISPONIBLE_ et appuyez sur _Appairer_.

C'est tout. L'appareil monte sous _CONNECTÉ_, et à partir de là il se reconnecte tout seul quand il est allumé à proximité. Il reste dans le panneau sous _APPAIRÉ_ pendant son absence, où vous pouvez le _Connecter_ à la main, le _Déconnecter_ ou l'_Oublier_ pour repartir de zéro.

Si le son continue de sortir de l'ordinateur portable après la connexion des écouteurs, choisissez-les comme sortie dans le panneau Audio.

### Choisir d'où sort le son et où il entre

Le panneau Audio comporte trois parties :

- _SORTIE_ propose le volume et tous les endroits où le son peut aller : les haut-parleurs de l'ordinateur portable, des écouteurs, un écran via HDMI, une enceinte Bluetooth. Cliquez sur l'un d'eux pour tout y envoyer, y compris ce qui est déjà en cours de lecture.
- _ENTRÉE_ fait la même chose pour les microphones.
- _SOURCES_ liste chaque application qui produit du son en ce moment avec un volume propre, pour baisser un onglet de navigateur ou un jeu sans toucher au reste. Elle n'apparaît que pendant qu'un son est en cours de lecture.

Au clavier, les touches de volume et de silence font ce qu'on attend d'elles, et `Alt` avec volume haut ou bas avance par pas plus fins. `Shift + Mute` passe à la sortie suivante, ce qui est le moyen rapide de basculer entre haut-parleurs et écouteurs. La touche de silence du microphone coupe le micro.

### Depuis le terminal

| Commande | Ce qu'elle fait |
| --- | --- |
| `omarchy bluetooth status` | Si Bluetooth est activé et ce qui est connecté |
| `omarchy bluetooth on`, `off`, `toggle` | La radio Bluetooth, conservée après les redémarrages |
| `omarchy bluetooth scan` | Rechercher les appareils à proximité |
| `omarchy bluetooth pair "AirPods Pro"` | Appairer un appareil, lui faire confiance et le connecter, par son nom ou son adresse |
| `omarchy bluetooth connect`, `disconnect`, `forget` | La même chose que les boutons du panneau |
| `omarchy audio output switch` | Passer à la sortie suivante |
| `omarchy audio output volume raise`, `lower`, `mute-toggle` | Le volume, ou `+1` et `-1` pour des pas fins |
| `omarchy audio input mute` | Couper ou rétablir le microphone |

Si le son ou Bluetooth cesse complètement de fonctionner, voir [dépannage](50-troubleshooting.md).

## Indicateurs

Le petit groupe au centre, c'est le widget des indicateurs. Ce sont des glyphes d'état pour les modes que vous avez activés : ne pas déranger, éclairage nocturne, un [rappel](13-reminders.md) en file d'attente, un enregistrement d'écran actif et maintien de l'éveil, plus des avertissements rouges pendant que sudo sans mot de passe ou la [connexion sans mot de passe](49-security.md#passwordless-login) est activée. Ils s'allument quand le mode est actif et restent discrets le reste du temps. Survolez juste à côté d'eux, là où se trouveraient les inactifs, et ceux-ci apparaissent en fondu, atténués, pour que vous puissiez cliquer sur l'un d'eux pour l'activer sans connaître son raccourci clavier. Cliquer sur un indicateur actif le désactive. Un de plus est réservé à l'état : une session à distance s'allume en rouge pendant que quelqu'un est connecté à cette machine via gliff. Les modes eux-mêmes sont décrits dans [bascules](16-toggles-idle-screensaver.md).

Si vous préférez qu'ils soient toujours visibles, définissez `alwaysShow` à `true` sur l'entrée `omarchy.indicators` dans [le fichier de configuration](#the-config-file). Et si seuls certains vous intéressent, listez ceux que vous voulez dans `items` : `["Dnd", "Reminder", "NightLight"]`. Vous pouvez avoir plus d'un widget d'indicateurs, pour que différentes sections affichent différents sous-ensembles.

## Réorganiser la barre

Vous n'avez pas à ouvrir un fichier de configuration pour déplacer les choses. Vous le faites à la souris :

- **Déplacer la barre.** Attrapez un coin vide de la barre autour du centre et faites-le glisser vers un autre bord de l'écran, et la barre s'y déplace. Gauche, droite, haut ou bas fonctionnent tous, et chaque widget s'adapte (les barres verticales reviennent à des formes compactes avec icônes seules). Maintenir le clic enfoncé lance le même glisser-déplacer.
- **Changer son arrière-plan.** Faites un double clic gauche sur ce même espace vide pour faire défiler l'arrière-plan de la barre de transparent à vitré à opaque.
- **Déplacer un widget.** Faites glisser n'importe quel widget pour le réordonner ou le jeter dans une autre section. Les autres widgets s'écartent pour faire de la place là où il va atterrir.

Le milieu de la barre est une boîte : tout ce qui s'y trouve reste centré comme un seul groupe, et les widgets de chaque côté pendent à ses bords. Pendant que vous faites glisser un widget, la boîte s'affiche sous forme de contour, ou de ligne en travers de la barre quand elle est vide, et vous pouvez déposer dedans ou à côté. Quand un dépôt atterrirait dans la boîte, la boîte grandit pour accueillir le widget.

Un widget que vous voulez garder sous la main mais pas toujours en vue peut aller dans le tiroir de la zone de notification : faites-le glisser sur la zone de notification, et le tiroir s'ouvre pour l'accueillir. Il reste là après les icônes des applications, apparaît chaque fois que le tiroir apparaît, et garde son tiroir ouvert pendant que son panneau est affiché. Faites-le glisser à nouveau sur la barre pour le remettre en place.

Si vous préférez choisir depuis un menu, _Apparence > Barre de menu_ propose la position, et _Arrière-plan de la barre_ choisit la façon dont la barre est dessinée : _Barre opaque_, _Barre vitrée_ (transparente, avec ce qui se trouve derrière flouté) ou _Barre transparente_.

Les mêmes choses existent en commandes, ce qui est ce qu'il vous faut pour une configuration [dotfiles](44-dotfiles.md) :

```bash
omarchy bar position bottom
omarchy bar background glassy  # opaque, glassy, none, or cycle
omarchy bar move omarchy.weather --section centerBegin --index 0
omarchy bar move omarchy.bluetooth --section tray  # into the tray's drawer
omarchy bar set omarchy.clock format "HH:mm"
omarchy bar defaults          # back to the shipped layout
```

Pour ajouter ou retirer complètement un widget, utilisez les commandes de plugin. `omarchy plugin list` affiche tous les widgets connus du shell avec leur id, puis :

```bash
omarchy plugin enable omarchy.media --section centerEnd
omarchy plugin disable omarchy.weather
```

## Masquer la barre

`Super + Shift + Space` masque et réaffiche la barre. Les panneaux et les raccourcis clavier continuent de fonctionner, vous récupérez simplement les pixels. C'est aussi dans le menu sous _Apparence > Barre de menu > Masquer la barre_.

## Le fichier de configuration

Tout est stocké dans `~/.config/omarchy/shell.json`, sous la clé `bar`. Voici une version réduite :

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

Chaque widget est une entrée dans l'un des cinq tableaux de disposition, et ses réglages se trouvent directement sur cette entrée. Il n'y a pas de fichier de réglages séparé ni de sous-objet `config`. Le `format` de l'horloge, son `formatAlt` (ce vers quoi le clic droit fait défiler) et son `verticalFormat` vivent tous là, sur `{ "id": "omarchy.clock" }`.

`center` est la boîte au milieu de la barre : tout ce qui s'y trouve est centré à l'écran comme un seul groupe. `centerBegin` et `centerEnd` pendent de chaque côté de la boîte, ce qui permet à l'horloge de rester parfaitement au centre même quand la météo et le badge de mise à jour vont et viennent. Mettez plus d'un widget dans `center` et ils sont centrés ensemble ; laissez-le vide et `centerBegin` et `centerEnd` se rejoignent au milieu de la barre.

Une règle qui vaut la peine d'être intériorisée : **une fois que vous avez votre propre `shell.json`, c'est lui qui compte**. Tant que vous ne personnalisez rien, le shell lit le fichier par défaut d'Omarchy. Dès que vous faites glisser un widget, lancez `omarchy bar` ou modifiez le fichier vous-même, il vous appartient. Omarchy ne fusionne pas ses valeurs par défaut dans votre fichier, donc les nouveaux widgets par défaut des futures versions d'Omarchy n'apparaîtront pas automatiquement sur votre barre. `omarchy bar defaults` remet la disposition livrée en place chaque fois que vous voulez faire table rase.

Le même fichier contient aussi vos réglages de délai d'inactivité au niveau supérieur, en dehors de la clé `bar`. Voir [veille](16-toggles-idle-screensaver.md#idle).
