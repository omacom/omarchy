# La barre supérieure

La bande en haut de votre écran, c'est la barre Omarchy. Ce n'est pas une barre d'état rapportée, mais une partie du shell Omarchy, l'unique processus Quickshell de longue durée qui dessine aussi le menu, les notifications, les fenêtres OSD et l'écran de verrouillage. C'est pour ça qu'elle s'accorde parfaitement avec tout le reste et qu'un panneau s'ouvre instantanément au lieu de lancer une nouvelle application.

C'est aussi le seul élément du bureau toujours à l'écran, donc ça vaut le coup de savoir à quoi servent tous ces petits glyphes.

## Ce qu'elle affiche par défaut

La barre a trois sections. À gauche se trouvent le logo Omarchy (le lanceur du menu) et les indicateurs d'espaces de travail. Au centre, vous avez les indicateurs d'état, l'horloge, Elsewhen (une horloge mondiale), la météo et un badge de mise à jour Omarchy. À droite : la zone de notification, la disposition du clavier (quand plus d'une disposition ou méthode de saisie est configurée), les agents, le bluetooth, l'audio, le réseau, l'affichage et l'alimentation.

Quelques-uns n'apparaissent que quand ils ont quelque chose à dire. La disposition du clavier n'apparaît que si vous avez configuré plus d'une disposition ou méthode de saisie. Le badge de mise à jour n'apparaît que quand une mise à jour Omarchy attend. Deux autres widgets se trouvent à droite et n'apparaissent que quand ils s'appliquent : un widget caméra pendant que votre webcam est en cours d'utilisation, avec le gamma, le contraste et la saturation de son image, et un widget Shure MV7+ pendant que ce microphone est branché.

## Cliquer un peu partout

Presque chaque widget fait quelque chose au clic gauche, droit et du milieu, et plusieurs réagissent au défilement. C'est le truc que tout le monde rate — les boutons droit et du milieu, c'est là que se cache une bonne partie des bonnes choses.

| Widget | Clic gauche | Clic droit | Clic du milieu / défilement |
| --- | --- | --- | --- |
| Menu | Menu Omarchy | Nouveau terminal | — |
| Espaces de travail | Donner le focus à cet espace de travail sur ce moniteur | — | Défilement : espace de travail suivant/précédent |
| Horloge | Fenêtre calendrier | Faire défiler les formats d'étiquette | Milieu : sélecteur de fuseau horaire |
| Horloge mondiale | Panneau Horloge mondiale | Actualiser | Milieu : actualiser |
| Météo | Fenêtre prévisions | Météo complète en notification | Milieu : actualiser |
| Audio | Panneau Audio | Couper le son | Milieu : panneau · défilement : volume |
| Microphone | Couper le micro | — | Milieu : panneau audio · défilement : volume d'entrée |
| Réseau | Panneau Réseau | — | — |
| Bluetooth | Panneau Bluetooth | Activer/désactiver la radio | — |
| Affichage | Panneau Affichage | — | Défilement : luminosité |
| Alimentation | Panneau Alimentation | Afficher/masquer le pourcentage de la batterie | — |
| Média | Lecture/pause | Fenêtre pochette | Milieu : suivant · défilement : préc./suiv. |
| Agents | Panneau Agents | Lancer votre agent | Milieu : actualiser l'utilisation |
| Zone de notification | Survoler pour révéler le tiroir | Clic droit sur le chevron pour gérer | — |
| Mise à jour Omarchy | Lancer la mise à jour | — | — |

Tout ce qui est dans ce tableau n'est pas sur votre barre dès le départ. Le widget média (lecture en cours MPRIS, avec titre et artiste défilants) et le widget microphone sont tous deux intégrés mais désactivés par défaut — ajoutez-les si vous les voulez, comme décrit ci-dessous.

## Les panneaux

Cliquer sur une icône de la barre ouvre un panneau, qui est une vraie fenêtre contextuelle avec curseurs, listes et navigation au clavier plutôt qu'une info-bulle. Chacun a aussi un raccourci clavier, donc vous n'avez jamais à viser un glyphe de 16 pixels :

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

Les panneaux ne sont pas de simples affichages. C'est là que vous faites vraiment le truc :

- **Audio** a un curseur de volume principal, un sélecteur de périphérique de sortie et un mixeur par application, donc vous pouvez baisser cet onglet de navigateur sans toucher à tout le reste.
- **Réseau** cherche les réseaux Wi-Fi, affiche la force du signal, se connecte et vous laisse choisir un fournisseur DNS.
- **Bluetooth** liste vos appareils avec connexion/déconnexion et niveaux de batterie.
- **Alimentation** affiche la charge, la taille et l'état de santé de votre batterie, trace les dernières 24 heures de niveau de batterie et de temps sur secteur (survolez une heure pour voir ce qu'elle a consommé) ainsi que votre temps d'écran allumé, montre combien de batterie le dernier sommeil a consommé, limite la charge pour épargner la batterie (avec une recharge unique à 100 % pour quand vous voyagez) et change de profil d'alimentation (il retient un choix distinct pour la batterie et pour le secteur).
- **Affichage** montre un écran à la fois, avec sa luminosité, la taille du texte, l'échelle, la résolution et le taux de rafraîchissement. Avec plus d'un écran, une carte en dessous les montre tous à leurs tailles relatives : faites-en glisser un à côté d'un autre pour les disposer, faites un clic droit sur l'un pour le faire pivoter, ou basculez toute la configuration entre Étendre et Miroir. Voir [écrans](33-monitors.md) pour aller plus loin.
- **Horloge** ouvre une grille mensuelle avec les numéros de semaine ISO et la navigation d'un mois à l'autre.
- **Horloge mondiale** garde une ligne par ville, avec sa météo et le cours de sa journée. La recherche trouve les villes aussi bien que les fuseaux horaires, donc Fort Lauderdale est Fort Lauderdale et pas New York. Si la ligne du haut indique la mauvaise ville, cliquez dessus et dites où vous êtes ; choisissez un endroit dans un autre fuseau horaire et l'horloge système s'y déplace aussi, ce qui est pratique quand vous voyagez. Survolez une ville et cliquez sur le bouton avec une personne pour dire qui y vit — des noms simples, ou des identifiants GitHub `@` pour emmener leurs visages avec.

Tous les panneaux acceptent le clavier aussi bien que la souris : les flèches déplacent, Return active, Tab passe au panneau voisin et Escape ferme.

`Super + Ctrl + 1-9` compte les panneaux de gauche à droite dans la section de droite, en sautant la zone de notification puisqu'elle n'a pas de panneau propre. Donc le numéro correspond à l'icône que vous pointeriez.

### Tailscale et Dropbox

Deux autres widgets apparaissent sur la barre seulement une fois que vous installez le service correspondant depuis **Installer → Service**, et les deux méritent d'être connus parce qu'ils font plus que signaler un état.

Le panneau **Tailscale** connecte et déconnecte le tailnet, bascule entre les comptes et choisit un nœud de sortie (vos propres machines et les régions Mullvad apparaissent tous deux dans cette liste). Il parcourt aussi vos machines — et avec l'une d'elles sélectionnée, `s` lui envoie des fichiers via Taildrop, ce qui est le moyen le plus rapide de déplacer un fichier vers votre téléphone ou un autre ordinateur portable. `c` copie l'IP de la machine, `n` son nom et `d` son nom DNS complet. Il y a aussi un bouton d'envoi sur chaque ligne de machine, si vous préférez cliquer. La même chose depuis le terminal, c'est `omarchy tailscale send <machine> [file...]`.

Le panneau **Dropbox** gère la connexion, montre combien d'espace de stockage vous avez utilisé et liste les fichiers récemment synchronisés.

Retirer l'un ou l'autre service enlève son widget de la barre.

## Indicateurs

Le petit groupe au centre, c'est le widget des indicateurs. Ce sont des glyphes d'état pour les modes que vous avez activés : ne pas déranger, lumière nocturne, un [rappel](09-reminders.md) en file d'attente, un enregistrement d'écran actif et rester éveillé, plus des avertissements rouges tant que sudo sans mot de passe ou la [connexion sans mot de passe](48-security.md#passwordless-login) sont activés. Ils s'allument quand le mode est actif et sinon restent discrets — survolez juste à côté d'eux, là où les inactifs seraient, pour jeter un œil à ceux-là. Cliquer sur un indicateur bascule ce mode. Un autre est en lecture seule : une session à distance s'allume en rouge pendant que quelqu'un est connecté à cette machine via gliff.

Si vous préférez qu'ils soient toujours visibles, mettez `alwaysShow` à `true` sur le widget. Et si vous ne vous souciez que de certains d'entre eux, listez ceux que vous voulez dans `items` : `["Dnd", "Reminder", "NightLight"]`. Vous pouvez avoir plus d'un widget d'indicateurs, donc différentes sections peuvent afficher différents sous-ensembles.

## Réorganiser la barre

La barre se configure toute seule. Vous n'avez pas à ouvrir un fichier de configuration pour déplacer les choses.

Attrapez un bout vide de la barre autour du centre et faites-le glisser vers un autre bord de l'écran, et la barre s'y déplace — gauche, droite, haut ou bas, tout marche, et chaque widget s'adapte (les barres verticales passent à des formes compactes avec icônes seules). Un clic maintenu déclenche le même glissement. Faites un double-clic gauche sur ce même espace vide pour faire défiler l'arrière-plan de la barre de transparent à vitreux à opaque. Et faites glisser n'importe quel widget pour le réordonner ou le jeter dans une autre section ; les autres widgets s'écartent pour faire de la place là où il atterrira.

Le milieu de la barre est une boîte : tout ce qui s'y trouve reste centré comme un seul groupe, et les widgets de chaque côté pendent à ses bords. Pendant que vous faites glisser un widget, la boîte s'affiche comme un contour, ou une ligne en travers de la barre quand elle est vide, et vous pouvez déposer dedans ou à côté. Quand un dépôt atterrirait dans la boîte, la boîte grandit pour accueillir le widget.

Un widget que vous voulez sous la main mais pas toujours en vue peut aller dans le tiroir de la zone de notification : faites-le glisser sur la zone de notification, et le tiroir s'ouvre pour l'accueillir. Il y siège après les icônes des applications, apparaît chaque fois que le tiroir apparaît, et garde son tiroir ouvert pendant que son panneau est affiché. Faites-le glisser de nouveau sur la barre pour le remettre en place.

Si vous préférez choisir depuis un menu, **Apparence → Barre de menu** contient la position, et **Arrière-plan de la barre** choisit comment la barre est dessinée : **Barre opaque**, **Barre vitreuse** (transparente, avec ce qu'il y a derrière flouté) ou **Barre transparente**.

Ces mêmes choses ont des commandes, et c'est ce qu'il vous faut pour une configuration [dotfiles](31-dotfiles.md) :

```bash
omarchy bar position bottom
omarchy bar background glassy  # opaque, glassy, none, or cycle
omarchy bar move omarchy.weather --section centerBegin --index 0
omarchy bar move omarchy.bluetooth --section tray  # into the tray's drawer
omarchy bar set omarchy.clock format "HH:mm"
omarchy bar defaults          # back to the shipped layout
```

Pour ajouter ou retirer un widget entièrement, utilisez les commandes de plugin. `omarchy plugin list` affiche chaque widget que le shell connaît avec son id, et ensuite :

```bash
omarchy plugin enable omarchy.media --section centerEnd
omarchy plugin disable omarchy.weather
```

## Masquer la barre

`Super + Shift + Space` bascule la barre pour la masquer et la réafficher sans tuer le shell — les panneaux et les raccourcis continuent de fonctionner, vous récupérez juste les pixels. C'est aussi dans le menu sous **Apparence → Barre de menu → Masquer la barre**.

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

Chaque widget est une entrée dans l'un des cinq tableaux de disposition, et ses réglages se trouvent directement sur cette entrée — il n'y a pas de fichier de réglages séparé et pas de sous-objet `config`. Le `format`, `formatAlt` (ce vers quoi le clic droit fait défiler) et `verticalFormat` de l'horloge vivent tous là, sur `{ "id": "omarchy.clock" }`.

`center` est la boîte au milieu de la barre : tout ce qui s'y trouve est centré sur l'écran comme un seul groupe. `centerBegin` et `centerEnd` pendent de chaque côté de la boîte, ce qui permet à l'horloge de rester pile au centre même quand la météo et le badge de mise à jour vont et viennent. Mettez plus d'un widget dans `center` et ils sont centrés ensemble ; laissez-le vide et `centerBegin` et `centerEnd` se rencontrent au milieu de la barre.

Une règle qui vaut la peine d'être intégrée : **une fois que vous avez votre propre `shell.json`, il fait foi**. Jusqu'à ce que vous personnalisiez quoi que ce soit, le shell lit le fichier par défaut d'Omarchy. Dès que vous faites glisser un widget, lancez `omarchy bar` ou modifiez le fichier vous-même, il vous appartient — il n'y a pas de fusion profonde, donc les nouveaux widgets par défaut des futures versions d'Omarchy n'apparaîtront pas automatiquement sur votre barre. `omarchy bar defaults` remet la disposition livrée par défaut quand vous voulez repartir d'une page blanche.

Le même fichier contient aussi vos délais d'inactivité au niveau supérieur, en dehors de la clé `bar` : `idle.screensaver` et `idle.lock`, tous deux en secondes depuis que vous êtes inactif. Donc l'économiseur d'écran par défaut se déclenche à 150 secondes et le verrouillage à 300.
