# Fenêtres et espaces de travail

Omarchy est un bureau en mosaïque : les fenêtres s'agencent pour remplir l'écran au lieu de se chevaucher, et vous passez de l'une à l'autre, ainsi que d'un espace de travail à l'autre (des bureaux virtuels), depuis le clavier. Tout dans Omarchy se fait au clavier. _TOUT !_

Quand le système démarre pour la première fois, vous obtenez un espace de travail vide avec la barre supérieure et le dock, et vous pouvez cliquer sur une appli dans le dock ou sur le logo Omarchy dans la barre supérieure. Mais la méthode rapide consiste à appuyer sur `Super + Space` pour afficher le menu Omarchy, et à partir de là, vous pouvez faire à peu près tout.

![Un espace de travail vide avec la barre supérieure au-dessus et le dock des applis épinglées en dessous](images/navigation-dock.webp)

Mais le menu Omarchy n'est même pas censé être le principal moyen d'utiliser le système la plupart du temps. Vous pouvez aller plus vite que ça ! Toutes les applis les plus importantes sont liées directement à des raccourcis individuels. Vous lancez le terminal avec `Super + Return` et un navigateur avec `Super + Shift + Return`. Essayez de faire l'un après l'autre, et vous verrez la magie de la mosaïque de Hyprland en action :

![Un navigateur et un terminal en mosaïque côte à côte](images/navigation-browser-terminal.webp)

Vous pouvez ensuite appuyer sur `Super + J` pour les empiler l'un au-dessus de l'autre au lieu de les mettre côte à côte :

![Le navigateur empilé au-dessus du terminal](images/navigation-stacked.webp)

Appuyez de nouveau sur `Super + J` pour les remettre côte à côte. Essayez ensuite `Super + Shift + Arrow Right` pendant que vous êtes dans le navigateur pour échanger les fenêtres.

Essayez maintenant `Super + Shift + T` pour lancer Activity Monitor. Il apparaîtra sous forme de fenêtre flottante, avec une barre de titre pour le déplacer par glisser-déposer et des boutons pour le réduire, l'agrandir, le mettre en mosaïque et le fermer. Chaque fenêtre flottante en reçoit une, où qu'elle soit. Vous pouvez le mettre en mosaïque à l'aide de son bouton de mosaïque ou de `Super + T` (et appuyer de nouveau dessus pour le rendre flottant à nouveau, puisqu'une fenêtre en mosaïque n'a pas de barre de titre). Appuyez maintenant sur `Super + Shift + F` pour ouvrir le gestionnaire de fichiers. Vous obtiendrez une belle configuration à quatre :

![Quatre fenêtres en mosaïque : navigateur, terminal, moniteur d'activité et gestionnaire de fichiers](images/navigation-fourway-tiling.webp)

### Se déplacer

Ce sont les raccourcis que vous utiliserez toute la journée. La liste complète se trouve dans [raccourcis clavier](10-hotkeys.md), et `Super + K` l'affiche à l'écran.

| Raccourci | Fonction |
| --- | --- |
| `Super + Arrow` | Déplacer le focus vers la fenêtre dans cette direction. Le curseur se déplace en son centre et, au bord d'un écran, le focus se poursuit sur le moniteur de ce côté |
| `Super + Shift + Arrow` | Échanger la fenêtre avec celle dans cette direction |
| `Super + 2` | Aller au deuxième espace de travail |
| `Super + Shift + 2` | Déplacer la fenêtre ciblée vers le deuxième espace de travail (`Super + Shift + 1` la ramène) |
| `Super + Shift + Alt + 2` | Déplacer la fenêtre ciblée vers le deuxième espace de travail sans y basculer |
| `Super + W` or `Super + Q` | Fermer la fenêtre |
| `Ctrl + Alt + Delete` | Fermer toutes les fenêtres |
| `Super + F` | Plein écran |
| `Super + Alt + F` | Pleine largeur, en gardant la barre supérieure |
| `Super + Ctrl + F` | Plein écran dans la fenêtre (parfait pour YouTube !) |

Si vous maintenez `Super` enfoncé et utilisez la souris pour cliquer sur une fenêtre, vous pourrez réorganiser sa place. Si vous maintenez `Super` enfoncé et utilisez le bouton droit de la souris, vous pouvez redimensionner librement la fenêtre.

### Plus d'un moniteur

Avec plus d'un moniteur, chaque moniteur a ses propres espaces de travail 1 à 10, et la barre supérieure de chaque moniteur affiche ses propres espaces de travail et celui qu'il affiche.

- `Super + 2` va au deuxième espace de travail du moniteur où vous vous trouvez.
- `Super + Tab` fait défiler les espaces de travail sur le moniteur où vous vous trouvez.
- `Super + Shift + Ctrl + Arrows` déplace la fenêtre où vous vous trouvez vers le moniteur dans cette direction, sur l'espace de travail qu'il affiche.
- `Super + Shift + Alt + Arrows` déplace l'espace de travail où vous vous trouvez vers le moniteur dans cette direction, où il prend le même numéro s'il est libre.

Un moniteur garde ses espaces de travail quand vous le débranchez : ils rejoignent ceux d'un autre écran, numérotés après ceux qu'il a déjà, et retrouvent leurs anciens numéros quand le moniteur revient.

### Disposition dwindle contre disposition défilante

La disposition par défaut d'Omarchy s'appelle dwindle. Elle garde toutes les fenêtres que vous ouvrez sur un même espace de travail visibles en permanence, même si elle doit les rétrécir.

![La disposition dwindle avec trois fenêtres partageant un espace de travail](images/navigation-dwindle-layout.webp)

Mais vous pouvez aussi choisir de transformer un espace de travail en disposition défilante, où les fenêtres sont alignées côte à côte, au-delà du bord visible de l'écran. Ou vous pouvez le rendre flottant, où les fenêtres se chevauchent librement et où vous les placez vous-même.

![La disposition défilante avec deux fenêtres pleine hauteur et un avis indiquant que la disposition de l'espace de travail est définie sur défilante](images/navigation-scrolling-layout.webp)

Appuyer sur `Super + L` rend un seul espace de travail flottant, appuyer de nouveau le rend défilant, et une troisième pression le ramène à dwindle. `Super + Alt + L` les parcourt dans l'autre sens.

La barre supérieure marque l'espace de travail où vous vous trouvez avec sa disposition : un carré pour dwindle, un triangle pour flottant, et un cercle pour défilant. Cliquer sur cette marque fait aussi défiler la disposition, tout comme la touche d'affichage sur les ordinateurs portables qui en ont une.

Le choix se fait par espace de travail, et il persiste. Vous pouvez donc garder l'espace de travail 1 en dwindle pour la navigation et l'espace de travail 2 en défilant pour le code, et ils reviendront ainsi après un redémarrage.

Une fenêtre qui flotte de toute façon (une que vous avez détachée avec `Super + T`, ou une appli qui s'ouvre toujours en flottant) continue de flotter quand l'espace de travail repasse en mosaïque.

### La disposition par défaut

Les nouveaux espaces de travail, et ceux auxquels vous n'avez pas donné leur propre disposition avec `Super + L`, utilisent la disposition par défaut. Choisissez-la sous _Apparence > Disposition de l'espace de travail_ : Mosaïque, Flottante, ou Défilante. `omarchy hyprland workspace layout default scrolling` la définit depuis un terminal.

Modifier la valeur par défaut réinitialise à celle-ci tout espace de travail sans fenêtres, tandis qu'un espace qui a des fenêtres conserve la disposition qu'il a. Une fenêtre réduite dans le dock compte toujours comme une fenêtre sur l'espace de travail qu'elle a quitté.

### Espaces de travail flottants

Un espace de travail flottant fonctionne comme un bureau traditionnel : les fenêtres se chevauchent, et vous les déplacez et les dimensionnez vous-même. Chaque fenêtre reçoit une barre de titre aux couleurs de votre thème, avec des boutons pour réduire, agrandir, mettre en mosaïque et fermer.

![Un espace de travail flottant avec des fenêtres qui se chevauchent, chacune avec une barre de titre et des boutons pour réduire, agrandir, mettre en mosaïque et fermer](images/navigation-floating-workspace.webp)

- Cliquez sur une fenêtre pour la mettre au premier plan.
- Redimensionnez-la depuis n'importe quel bord ou coin.
- Double-cliquez sur une barre de titre pour agrandir la fenêtre tout en gardant la barre supérieure visible, et de nouveau pour retrouver son ancienne taille.
- `Super + M` réduit aussi la fenêtre ciblée. Une fenêtre réduite attend dans le dock ; cliquez sur son appli pour la ramener.

Chrome et les autres navigateurs basés sur Chromium reçoivent la même barre de titre, parce qu'Omarchy les configure pour utiliser la barre de titre du système. Un navigateur que vous avez repassé à son propre cadre ignore la barre de titre et utilise son propre en-tête à la place ; `Super + Alt + F` l'agrandit, et `Super + M` le réduit.

### Le dock

Chaque espace de travail a un dock, avec vos applis épinglées, tout ce qui est en cours d'exécution, et un bouton d'applis qui ouvre une grille de toutes les applis. `Super + Alt + Space` et _Applis_ dans le menu Omarchy ouvrent aussi cette grille. Le dock reste visible tant qu'un espace de travail est vide, et une fois que l'espace de travail a une fenêtre, il se masque jusqu'à ce que le pointeur atteigne son bord. Une fenêtre plein écran le masque complètement.

![Le dock affiché sur deux fenêtres en mosaïque, le gestionnaire de fichiers et Neovim](images/navigation-dock-windows.webp)

![La grille des applis avec un champ de recherche et une icône pour chaque appli installée](images/navigation-apps-grid.webp)

| Faites ceci | Pour |
| --- | --- |
| Cliquer sur une appli | L'ouvrir, ou mettre sa fenêtre au premier plan. Cliquez de nouveau pour faire défiler ses fenêtres |
| Cliquer avec le bouton du milieu sur une appli | Ouvrir une nouvelle fenêtre |
| Cliquer avec le bouton droit sur une appli | La garder dans le dock, l'en retirer, ou la quitter |
| Faire glisser une icône le long du dock | La déplacer. Faire glisser une appli en cours d'exécution parmi les autres la garde là |
| Faire glisser le bouton des applis vers un autre bord de l'écran | Déplacer le dock là |
| Cliquer avec le bouton droit sur le bouton des applis | Définir _Position_, _Disposition_, _Visibilité_ et _Arrière-plan_ |
| Cliquer avec le bouton droit sur une appli sur la grille, ou appuyer sur `Delete` | La désinstaller |

Quelques applis répondent différemment à un clic. Files ne ramène qu'une fenêtre de l'espace de travail où vous vous trouvez et en ouvre sinon une nouvelle. Terminal et Agent lancent toujours une autre fenêtre, même si une fenêtre réduite revient d'abord. Les applis que vous gardez dans le dock sont estompées tant qu'elles ne sont pas en cours d'exécution.

Le menu du bouton des applis, _Apparence_ dans le menu Omarchy, et les commandes dans un terminal modifient tous les mêmes réglages :

| Réglage | Ce qu'il fait | Dans le menu Omarchy | Depuis un terminal |
| --- | --- | --- | --- |
| _Position_ | Choisit le bord de l'écran où se trouve le dock | _Apparence > Dock > Position_ | `omarchy dock position left` |
| _Disposition_ | Définit [la disposition par défaut](#the-default-layout) | _Apparence > Disposition de l'espace de travail_ | `omarchy hyprland workspace layout default scrolling` |
| _Visibilité_ | Garde le dock toujours visible, fait que la première appli le masque, ou le garde toujours masqué | _Apparence > Dock > Visibilité_ | `omarchy dock visibility always` |
| _Arrière-plan_ | Garde les icônes _Glassy_ ou _Clear_ en permanence | _Apparence > Dock > Arrière-plan_ | `omarchy dock background glassy` |

Sauf si vous définissez un arrière-plan, les icônes se tiennent nues sur un espace de travail vide, et sur une étagère vitreuse qui floute ce qui se trouve derrière elles une fois que l'espace de travail a une fenêtre.

Pour désactiver le dock, utilisez _Apparence > Dock > Visibilité > Désactiver_ ou `omarchy dock visibility off`.

### Icônes du bureau

Le bureau est nu tel qu'il arrive. _Apparence > Icônes du bureau_ place des icônes le long du côté gauche ou droit, pour votre ordinateur, dossier personnel, documents, disque, réseau, navigateur, terminal, paramètres et corbeille. Double-cliquez sur l'une d'elles pour l'ouvrir.

Pour n'en avoir que certaines, nommez celles que vous voulez, dans l'ordre :

```bash
omarchy desktop icons left home documents trash
omarchy desktop icons off
```

### Grouper les fenêtres

Un groupe est constitué de plusieurs fenêtres partageant une même tuile, comme des onglets. Vous groupez les fenêtres à l'aide de `Super + G`. Une fois que vous êtes dans un groupe, chaque fenêtre que vous lancez pendant qu'il est actif appartiendra au groupe. Vous pouvez passer d'une de ces fenêtres groupées à l'autre à l'aide de `Super + Ctrl + Arrow Left/Right` ou de `Super + Alt + 1/2/3/4` pour aller directement aux fenêtres groupées dans l'ordre.

Vous pouvez sortir une fenêtre du groupe avec `Super + Alt + G` ou démonter tout le groupe en appuyant de nouveau sur `Super + G`. Enfin, vous pouvez déplacer des fenêtres extérieures au groupe vers celui-ci avec `Super + Alt + Arrows`.

### Détacher les fenêtres

Vous pouvez détacher une fenêtre de son affectation d'espace de travail avec `Super + O`. Cela l'épinglera comme une fenêtre flottante qui vous suit sur n'importe quel espace de travail où vous allez. Idéal pour les lecteurs vidéo et ce genre de choses.

![Le moniteur d'activité détaché et flottant au-dessus de deux fenêtres en mosaïque](images/navigation-popped-window.webp)

### Espace de travail scratchpad

Il existe un espace de travail scratchpad spécial en pleine taille qui se superpose à l'espace de travail où vous vous trouvez actuellement. Vous accédez à ce qui s'y trouve à l'aide de `Super + S`, et vous y placez des fenêtres à l'aide de `Super + Alt + S`.

C'est pratique pour des commandes ou un terminal avec lesquels vous voulez interagir rapidement sans quitter l'espace de travail actuel.

### Console Quake

Enfin, il existe une console Quake à mi-hauteur qui descend sur l'espace de travail où vous vous trouvez actuellement. Basculez-la avec `Super + the key above Tab` (accent grave sur les dispositions US), et placez-y une fenêtre à l'aide de `Super + Shift + the key above Tab`.

La première fois qu'elle s'ouvre, elle lance votre [agent](32-ai.md) par défaut, ou vous demande d'en choisir un si vous n'en avez pas encore choisi. Quand la console ne contient qu'une seule fenêtre, elle descend sous forme de panneau centré plutôt que de s'étendre sur tout l'écran. Placez-y une deuxième appli et elle repasse en pleine largeur, pour que les deux aient la place de se tenir côte à côte.

Pour déplacer une fenêtre hors du scratchpad ou de la console, envoyez-la directement vers un autre espace de travail avec quelque chose comme `Super + Shift + 1`.

### Il faut un peu de temps pour s'y habituer !

Il faut un peu de temps pour s'habituer à naviguer ainsi sur votre bureau, mais une fois que ce sera fait, il sera difficile de revenir à une expérience de bureau traditionnelle pilotée à la souris !
