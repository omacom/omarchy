# Fenêtres et espaces de travail

Omarchy est un bureau en mosaïque : les fenêtres s'agencent d'elles-mêmes pour remplir l'écran au lieu de se chevaucher, et tu passes de l'une à l'autre, ainsi que d'un espace de travail à l'autre (bureaux virtuels), au clavier. Tout, dans Omarchy, se fait au clavier. _TOUT !_

La façon la plus rapide d'apprendre, c'est de laisser Omi te montrer : choisis _Apprendre > Visite guidée avec Omi_ dans le menu Omarchy, ou clique sur la notification que tu reçois lors d'une nouvelle installation. Elle ouvre quelques applis, les déplace, puis te fait essayer les raccourcis toi-même. Ça prend quelques minutes, ça active ton son s'il est coupé, et ça s'arrête avec `Super + D`.

Quand le système démarre pour la première fois, tu obtiens un espace de travail vide avec la barre supérieure et le dock, et tu peux cliquer sur une appli dans le dock ou sur le logo Omarchy dans la barre supérieure. Mais la façon rapide, c'est d'appuyer sur `Super + Space` pour afficher le menu Omarchy, et à partir de là, tu peux faire à peu près tout.

![Un espace de travail vide avec la barre supérieure au-dessus et le dock des applis épinglées en dessous](images/navigation-dock.webp)

Mais le menu Omarchy n'est même pas censé être le principal moyen d'utiliser le système la plupart du temps. Tu peux aller plus vite que ça ! Toutes les applis les plus importantes sont liées directement à des raccourcis individuels. Tu lances le terminal avec `Super + Return` et un navigateur avec `Super + Shift + Return`. Essaie de faire l'un après l'autre, et tu verras la magie du pavage de Hyprland en action :

![Un navigateur et un terminal en mosaïque côte à côte](images/navigation-browser-terminal.webp)

Tu peux ensuite appuyer sur `Super + J` pour les empiler l'une sur l'autre au lieu de les mettre côte à côte :

![Le navigateur empilé au-dessus du terminal](images/navigation-stacked.webp)

Appuie de nouveau sur `Super + J` pour les remettre côte à côte. Essaie ensuite `Super + Shift + Arrow Right` pendant que tu es dans le navigateur pour intervertir les fenêtres.

Essaie maintenant `Super + Shift + T` pour lancer le Activity Monitor. Il apparaîtra comme une fenêtre flottante, avec une barre de titre pour le faire glisser et des boutons pour le réduire, l'agrandir au maximum, le mettre en mosaïque et le fermer. Chaque fenêtre flottante en reçoit une, où qu'elle soit. Tu peux le mettre en mosaïque avec son bouton de mosaïque ou `Super + T` (et appuyer de nouveau dessus pour le rendre de nouveau flottant, car une fenêtre en mosaïque n'a pas de barre de titre). Appuie maintenant sur `Super + Shift + F` pour ouvrir le gestionnaire de fichiers. Tu obtiendras une belle disposition en quatre fenêtres :

![Quatre fenêtres en mosaïque : navigateur, terminal, moniteur d'activité et gestionnaire de fichiers](images/navigation-fourway-tiling.webp)

### Se déplacer

Ces raccourcis sont ceux que tu utiliseras toute la journée. La liste complète se trouve dans [raccourcis clavier](10-hotkeys.md), et `Super + K` l'affiche à l'écran.

| Hotkey | Function |
| --- | --- |
| `Super + Arrow` | Déplacer le focus vers la fenêtre dans cette direction. Le curseur se déplace en son centre, et au bord d'un écran, le focus continue vers l'écran situé de ce côté |
| `Super + Shift + Arrow` | Intervertir la fenêtre avec celle dans cette direction |
| `Super + 2` | Aller au deuxième espace de travail |
| `Super + Shift + 2` | Déplacer la fenêtre qui a le focus vers le deuxième espace de travail (`Super + Shift + 1` la ramène) |
| `Super + Shift + Alt + 2` | Déplacer la fenêtre qui a le focus vers le deuxième espace de travail sans y basculer |
| `Super + W` or `Super + Q` | Fermer la fenêtre |
| `Ctrl + Alt + Delete` | Fermer toutes les fenêtres |
| `Super + F` | Plein écran |
| `Super + Alt + F` | Pleine largeur, en gardant la barre supérieure |
| `Super + Ctrl + F` | Plein écran dans la fenêtre (parfait pour YouTube !) |

Si tu maintiens `Super` enfoncé et que tu cliques sur une fenêtre avec la souris, tu pourras changer sa place. Si tu maintiens `Super` et que tu utilises le bouton droit de la souris, tu peux redimensionner librement la fenêtre.

### Plus d'un écran

Avec plus d'un écran, chaque écran a ses propres espaces de travail 1 à 10, et la barre supérieure de chaque écran affiche ses propres espaces de travail et celui qu'il affiche.

- `Super + 2` va au deuxième espace de travail de l'écran où tu te trouves.
- `Super + Tab` parcourt les espaces de travail de l'écran où tu te trouves.
- `Super + Shift + Ctrl + Arrows` déplace la fenêtre où tu te trouves vers l'écran dans cette direction, sur l'espace de travail qu'il affiche.
- `Super + Shift + Alt + Arrows` déplace l'espace de travail où tu te trouves vers l'écran dans cette direction, où il prend le même numéro s'il est libre.

Un écran conserve ses espaces de travail quand tu le débranches : ils rejoignent ceux d'un autre écran, numérotés après ceux qu'il a déjà, et retrouvent leurs anciens numéros quand l'écran revient.

### Dwindle contre disposition défilante

La disposition par défaut d'Omarchy s'appelle dwindle. Elle garde toutes les fenêtres que tu ouvres sur un seul espace de travail visibles en permanence, même si elle doit les réduire pour ça.

![La disposition dwindle avec trois fenêtres qui partagent un espace de travail](images/navigation-dwindle-layout.webp)

Mais tu peux aussi choisir de transformer un espace de travail en disposition défilante, où les fenêtres sont alignées côte à côte, au-delà du bord visible de l'écran. Ou tu peux le rendre flottant, où les fenêtres se chevauchent librement et où tu les places toi-même.

![La disposition défilante avec deux fenêtres pleine hauteur et un avis indiquant que la disposition de l'espace de travail est réglée sur défilant](images/navigation-scrolling-layout.webp)

Appuyer sur `Super + L` rend un espace de travail flottant, appuyer à nouveau le rend défilant, et un troisième appui le ramène à dwindle. `Super + Alt + L` les parcourt dans l'autre sens.

La barre supérieure signale la disposition de l'espace de travail où tu te trouves : un carré pour dwindle, un triangle pour flottant, et un cercle pour défilant. Cliquer sur cette marque fait aussi défiler les dispositions, tout comme la touche d'affichage sur les portables qui en ont une.

Le choix se fait par espace de travail, et il reste. Tu peux donc garder l'espace de travail 1 en dwindle pour naviguer et l'espace de travail 2 en défilant pour coder, et ils reviendront comme ça après un redémarrage.

Une fenêtre qui flotte de toute façon (une que tu as sortie avec `Super + T`, ou une appli qui s'ouvre toujours en flottant) continue de flotter quand l'espace de travail repasse en mosaïque.

### La disposition par défaut

Les nouveaux espaces de travail, et ceux auxquels tu n'as pas donné leur propre disposition avec `Super + L`, utilisent la disposition par défaut. Choisis-la sous _Apparence > Disposition des espaces de travail_ : Mosaïque, Flottant ou Défilant. `omarchy hyprland workspace layout default scrolling` la définit depuis un terminal.

Changer la disposition par défaut réinitialise vers elle chaque espace de travail sans fenêtre, tandis qu'un espace qui a des fenêtres garde la disposition qu'il a. Une fenêtre réduite dans le dock compte toujours comme une fenêtre de l'espace de travail qu'elle a quitté.

### Espaces de travail flottants

Un espace de travail flottant fonctionne comme un bureau traditionnel : les fenêtres se chevauchent, et tu les déplaces et les dimensionnes toi-même. Chaque fenêtre reçoit une barre de titre aux couleurs de ton thème, avec des boutons pour réduire, agrandir au maximum, mettre en mosaïque et fermer.

![Un espace de travail flottant avec des fenêtres qui se chevauchent, chacune avec une barre de titre et des boutons pour réduire, agrandir au maximum, mettre en mosaïque et fermer](images/navigation-floating-workspace.webp)

- Clique sur une fenêtre pour la mettre au premier plan.
- Redimensionne-la depuis n'importe quel bord ou coin.
- Double-clique sur une barre de titre pour agrandir la fenêtre au maximum tout en gardant la barre supérieure visible, et à nouveau pour retrouver son ancienne taille.
- `Super + M` réduit aussi la fenêtre qui a le focus. Une fenêtre réduite attend dans le dock ; clique sur son appli pour la faire revenir.

Chrome et les autres navigateurs basés sur Chromium reçoivent la même barre de titre, car Omarchy les configure pour utiliser la barre de titre du système. Un navigateur que tu as repassé à son propre cadre saute la barre de titre et utilise à la place son propre en-tête ; `Super + Alt + F` l'agrandit au maximum, et `Super + M` le réduit.

### Le dock

Chaque espace de travail a un dock, avec tes applis épinglées, tout ce qui est en cours d'exécution, et un bouton d'applis qui ouvre une grille de toutes les applis. `Super + Alt + Space` et _Applis_ dans le menu Omarchy ouvrent aussi cette grille. Le dock reste visible tant qu'un espace de travail est vide, et dès que l'espace a une fenêtre, il se cache jusqu'à ce que le pointeur atteigne son bord. Une fenêtre en plein écran le cache complètement.

![Le dock affiché par-dessus deux fenêtres en mosaïque, le gestionnaire de fichiers et Neovim](images/navigation-dock-windows.webp)

![La grille d'applis avec un champ de recherche et une icône pour chaque appli installée](images/navigation-apps-grid.webp)

| Do this | To |
| --- | --- |
| Cliquer sur une appli | L'ouvrir, ou mettre sa fenêtre au premier plan. Cliquer à nouveau pour parcourir ses fenêtres |
| Cliquer avec le bouton du milieu sur une appli | Ouvrir une nouvelle fenêtre |
| Cliquer avec le bouton droit sur une appli | La garder dans le dock, l'en retirer ou la quitter |
| Faire glisser une icône le long du dock | La déplacer. Faire glisser une appli en cours d'exécution parmi les autres la garde là |
| Faire glisser le bouton des applis vers un autre bord de l'écran | Y déplacer le dock |
| Cliquer avec le bouton droit sur le bouton des applis | Régler _Position_, _Disposition_, _Visibilité_ et _Arrière-plan_ |
| Cliquer avec le bouton droit sur une appli dans la grille, ou appuyer sur `Delete` | La désinstaller |

Quelques applis répondent différemment à un clic. Files ne ramène qu'une fenêtre de l'espace de travail où tu te trouves et, sinon, en ouvre une nouvelle. Terminal et Agent lancent toujours une autre fenêtre, même si une fenêtre réduite revient d'abord. Les applis que tu gardes dans le dock sont estompées tant qu'elles ne sont pas en cours d'exécution.

Le menu du bouton des applis, _Apparence_ dans le menu Omarchy, et les commandes dans un terminal modifient tous les mêmes réglages :

| Setting | What it does | In the Omarchy menu | From a terminal |
| --- | --- | --- | --- |
| _Position_ | Choisit le bord de l'écran où se trouve le dock | _Apparence > Dock > Position_ | `omarchy dock position left` |
| _Layout_ | Définit [la disposition par défaut](#the-default-layout) | _Apparence > Disposition des espaces de travail_ | `omarchy hyprland workspace layout default scrolling` |
| _Visibility_ | Garde le dock toujours visible, fait que la première appli le cache, ou le garde toujours caché | _Apparence > Dock > Visibilité_ | `omarchy dock visibility always` |
| _Background_ | Garde toujours les icônes _Glassy_ ou _Clear_ | _Apparence > Dock > Arrière-plan_ | `omarchy dock background glassy` |

Sauf si tu définis un arrière-plan, les icônes se tiennent à nu sur un espace de travail vide, et sur une étagère vitrée qui floute ce qui se trouve derrière elles dès que l'espace de travail a une fenêtre.

Pour éteindre le dock, utilise _Apparence > Dock > Visibilité > Désactiver_ ou `omarchy dock visibility off`. Il ne ressort alors que pendant qu'une fenêtre est réduite, pour que tu puisses récupérer cette fenêtre, sauf si la barre a une [liste de fenêtres ou barre de menus](09-the-top-bar.md#a-taskbar-or-a-menu-bar).

### Icônes du bureau

Le bureau est nu tel qu'il arrive. _Apparence > Icônes du bureau_ place des icônes le long de son côté gauche ou droit, pour ton ordinateur, ton dossier personnel, tes documents, ton disque, ton réseau, ton navigateur, ton terminal, tes réglages et ta corbeille. Double-clique sur l'une d'elles pour l'ouvrir.

Pour n'en avoir que certaines, nomme celles que tu veux, dans l'ordre :

```bash
omarchy desktop icons left home documents trash
omarchy desktop icons off
```

### Grouper les fenêtres

Un groupe, ce sont plusieurs fenêtres qui partagent une seule mosaïque, comme des onglets. Tu groupes les fenêtres avec `Super + G`. Une fois que tu es dans un groupe, chaque fenêtre que tu lances pendant qu'il est actif appartiendra au groupe. Tu peux passer d'une de ces fenêtres groupées à l'autre avec `Super + Ctrl + Arrow Left/Right` ou `Super + Alt + 1/2/3/4` pour aller directement aux fenêtres groupées dans l'ordre.

Tu peux sortir une fenêtre du groupe avec `Super + Alt + G` ou démonter tout le groupe en appuyant de nouveau sur `Super + G`. Enfin, tu peux déplacer des fenêtres hors du groupe vers l'intérieur avec `Super + Alt + Arrows`.

### Détacher les fenêtres

Tu peux sortir une fenêtre de l'espace de travail où elle se trouve avec `Super + O`. Ça l'épinglera comme une fenêtre flottante qui te suit dans n'importe quel espace de travail où tu vas. Parfait pour les lecteurs vidéo et ce genre de choses.

![Le moniteur d'activité détaché et flottant au-dessus de deux fenêtres en mosaïque](images/navigation-popped-window.webp)

### Espace de travail scratchpad

Il existe un espace de travail scratchpad spécial, en pleine taille, qui se superpose à l'espace de travail où tu te trouves actuellement. Tu accèdes à ce qu'il contient avec `Super + S`, et tu y places des fenêtres avec `Super + Alt + S`.

Il fonctionne bien pour des contrôles ou un terminal avec lesquels tu veux interagir rapidement sans quitter l'espace de travail actuel.

### Console Quake

Enfin, il y a une console Quake à mi-hauteur qui tombe par-dessus l'espace de travail où tu te trouves actuellement. Bascule-la avec `Super + the key above Tab` (accent grave sur les dispositions US), et place-y une fenêtre avec `Super + Shift + the key above Tab`.

La première fois qu'elle s'ouvre, elle lance un terminal. Si tu préfères y avoir ton [agent](32-ai.md) par défaut, choisis-le sous _Configuration > Clavier > Qconsole_. Les machines installées avant que ce réglage existe restent sur l'agent jusqu'à ce que tu le changes.

Tant que la console ne contient qu'une seule fenêtre, elle tombe comme un panneau centré plutôt que de s'étendre sur tout l'écran. Mets-y une deuxième appli et elle retrouve toute sa largeur, pour que les deux aient la place de se tenir côte à côte.

Pour déplacer une fenêtre hors du scratchpad ou de la console, envoie-la directement à un autre espace de travail avec quelque chose comme `Super + Shift + 1`.

### Il faut un peu de temps pour s'y habituer !

Il faut un peu de temps pour s'habituer à naviguer sur ton bureau comme ça, mais une fois que tu y seras habitué, il sera difficile de revenir à un bureau traditionnel piloté à la souris !
