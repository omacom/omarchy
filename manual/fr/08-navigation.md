# Fenêtres et espaces de travail

Omarchy est un bureau en mosaïque : les fenêtres s'organisent d'elles-mêmes pour remplir l'écran au lieu de se chevaucher, et vous passez de l'une à l'autre, et d'un espace de travail à l'autre (des bureaux virtuels), depuis le clavier. Tout dans Omarchy se fait au clavier. _TOUT !_

Au premier démarrage du système, vous arrivez sur un espace de travail vide avec la barre supérieure et le dock, et vous pouvez cliquer sur une application dans le dock ou sur le logo Omarchy dans la barre supérieure. Mais le moyen rapide, c'est d'appuyer sur `Super + Space` pour afficher le menu Omarchy, et à partir de là, vous pouvez faire à peu près tout.

![Un espace de travail vide avec la barre supérieure au-dessus et le dock des applications épinglées en dessous](images/navigation-dock.webp)

Mais le menu Omarchy n'est même pas censé être le principal moyen d'utiliser le système la plupart du temps. Vous pouvez aller plus vite que ça ! Toutes les applications les plus importantes sont liées directement à des raccourcis clavier individuels. Vous lancez le terminal avec `Super + Return` et un navigateur avec `Super + Shift + Return`. Essayez de faire l'un après l'autre, et vous verrez la magie de la mosaïque de Hyprland en action :

![Un navigateur et un terminal en mosaïque côte à côte](images/navigation-browser-terminal.webp)

Vous pouvez ensuite appuyer sur `Super + J` pour les empiler l'un sur l'autre au lieu de les mettre côte à côte :

![Le navigateur empilé au-dessus du terminal](images/navigation-stacked.webp)

Appuyez à nouveau sur `Super + J` pour les remettre côte à côte. Essayez ensuite `Super + Shift + Arrow Right` pendant que vous êtes dans le navigateur pour échanger les fenêtres.

Essayez maintenant `Super + Shift + T` pour lancer Activity Monitor. Il apparaîtra sous forme de fenêtre flottante, avec une barre de titre pour le déplacer et des boutons pour le réduire, l'agrandir, le mettre en mosaïque et le fermer. Chaque fenêtre flottante en a une, où qu'elle se trouve. Vous pouvez la mettre en mosaïque avec son bouton de mosaïque ou avec `Super + T` (et appuyer à nouveau dessus pour la rendre flottante, puisqu'une fenêtre en mosaïque n'a pas de barre de titre). Appuyez maintenant sur `Super + Shift + F` pour ouvrir le gestionnaire de fichiers. Vous obtiendrez une belle configuration en quatre parties :

![Quatre fenêtres en mosaïque : navigateur, terminal, moniteur d'activité et gestionnaire de fichiers](images/navigation-fourway-tiling.webp)

### Se déplacer

Ce sont les raccourcis clavier que vous utiliserez toute la journée. La liste complète se trouve dans [raccourcis clavier](10-hotkeys.md), et `Super + K` l'affiche à l'écran.

| Raccourci clavier | Fonction |
| --- | --- |
| `Super + Arrow` | Déplacer le focus vers la fenêtre dans cette direction. Le curseur se déplace en son centre et, au bord d'un écran, le focus continue vers le moniteur de ce côté |
| `Super + Shift + Arrow` | Échanger la fenêtre avec celle dans cette direction |
| `Super + 2` | Aller au deuxième espace de travail |
| `Super + Shift + 2` | Déplacer la fenêtre qui a le focus vers le deuxième espace de travail (`Super + Shift + 1` la ramène) |
| `Super + Shift + Alt + 2` | Déplacer la fenêtre qui a le focus vers le deuxième espace de travail sans y basculer |
| `Super + W` ou `Super + Q` | Fermer la fenêtre |
| `Ctrl + Alt + Delete` | Fermer toutes les fenêtres |
| `Super + F` | Plein écran |
| `Super + Alt + F` | Pleine largeur, en conservant la barre supérieure |
| `Super + Ctrl + F` | Plein écran dans la fenêtre (parfait pour YouTube !) |

Si vous maintenez `Super` enfoncée et utilisez la souris pour cliquer sur une fenêtre, vous pourrez réorganiser sa place. Si vous maintenez `Super` et utilisez le bouton droit de la souris, vous pouvez redimensionner la fenêtre librement.

### Plus d'un moniteur

Avec plus d'un moniteur, chaque moniteur a ses propres espaces de travail 1 à 10, et la barre supérieure de chaque moniteur affiche ses propres espaces de travail et celui qu'il affiche.

- `Super + 2` va au deuxième espace de travail du moniteur sur lequel vous vous trouvez.
- `Super + Tab` fait défiler les espaces de travail du moniteur sur lequel vous vous trouvez.
- `Super + Shift + Ctrl + Arrows` déplace la fenêtre sur laquelle vous vous trouvez vers le moniteur dans cette direction, sur l'espace de travail qu'il affiche.
- `Super + Shift + Alt + Arrows` déplace l'espace de travail sur lequel vous vous trouvez vers le moniteur dans cette direction, où il prend le même numéro s'il est libre.

Un moniteur conserve ses espaces de travail lorsque vous le débranchez : ils rejoignent ceux d'un autre écran, numérotés après ceux qu'il a déjà, et reprennent leurs anciens numéros lorsque le moniteur revient.

### Disposition dwindle contre disposition défilante

La disposition par défaut d'Omarchy s'appelle dwindle. Elle garde toutes les fenêtres que vous ouvrez sur un même espace de travail visibles en permanence, même si elle doit les rétrécir.

![La disposition dwindle avec trois fenêtres partageant un espace de travail](images/navigation-dwindle-layout.webp)

Mais vous pouvez aussi choisir de transformer un espace de travail en disposition défilante, où les fenêtres sont alignées côte à côte, au-delà du bord visible de l'écran. Ou vous pouvez le rendre flottant, où les fenêtres se chevauchent librement et où vous les placez vous-même.

![La disposition défilante avec deux fenêtres pleine hauteur et un avis indiquant que la disposition de l'espace de travail est réglée sur défilante](images/navigation-scrolling-layout.webp)

Appuyer sur `Super + L` rend un espace de travail flottant, appuyer à nouveau le rend défilant, et un troisième appui le ramène à dwindle. `Super + Alt + L` les parcourt dans l'autre sens.

La barre supérieure marque l'espace de travail sur lequel vous vous trouvez avec sa disposition : un carré pour dwindle, un triangle pour flottant et un cercle pour défilant. Cliquer sur cette marque fait aussi défiler la disposition, tout comme la touche d'affichage sur les ordinateurs portables qui en ont une.

Le choix est par espace de travail, et il persiste. Vous pouvez donc garder l'espace de travail 1 en dwindle pour naviguer et l'espace de travail 2 en défilant pour coder, et ils reviendront ainsi après un redémarrage.

Une fenêtre qui flotte de toute façon (une que vous avez fait sortir avec `Super + T`, ou une application qui s'ouvre toujours en flottant) continue de flotter lorsque l'espace de travail revient à la mosaïque.

### La disposition par défaut

Les nouveaux espaces de travail, et ceux auxquels vous n'avez pas donné leur propre disposition avec `Super + L`, utilisent la disposition par défaut. Choisissez-la sous _Appearance > Workspace Layout_ : Mosaïque, Flottante ou Défilante. `omarchy hyprland workspace layout default scrolling` la définit depuis un terminal.

Changer la valeur par défaut réinitialise à cette disposition chaque espace de travail sans fenêtre, tandis qu'un espace qui a des fenêtres conserve la disposition qu'il a. Une fenêtre réduite dans le dock compte toujours comme une fenêtre sur l'espace de travail qu'elle a quitté.

### Espaces de travail flottants

Un espace de travail flottant fonctionne comme un bureau traditionnel : les fenêtres se chevauchent, et vous les déplacez et les dimensionnez vous-même. Chaque fenêtre reçoit une barre de titre aux couleurs de votre thème, avec des boutons pour la réduire, l'agrandir, la mettre en mosaïque et la fermer.

![Un espace de travail flottant avec des fenêtres qui se chevauchent, chacune avec une barre de titre et des boutons pour la réduire, l'agrandir, la mettre en mosaïque et la fermer](images/navigation-floating-workspace.webp)

- Cliquez sur une fenêtre pour la mettre au premier plan.
- Redimensionnez-la depuis n'importe quel bord ou coin.
- Double-cliquez sur une barre de titre pour agrandir la fenêtre tout en gardant la barre supérieure visible, et à nouveau pour retrouver son ancienne taille.
- `Super + M` réduit aussi la fenêtre qui a le focus. Une fenêtre réduite attend dans le dock ; cliquez sur son application pour la ramener.

Chrome et les autres navigateurs basés sur Chromium reçoivent la même barre de titre, car Omarchy les configure pour utiliser la barre de titre du système. Un navigateur que vous avez ramené à son propre cadre ignore la barre de titre et utilise à la place son propre en-tête ; `Super + Alt + F` l'agrandit, et `Super + M` le réduit.

### Le dock

Chaque espace de travail a un dock, avec vos applications épinglées, tout ce qui est en cours d'exécution, et un bouton d'applications qui ouvre une grille de toutes les applications. `Super + Alt + Space` et _Apps_ dans le menu Omarchy ouvrent aussi cette grille. Le dock reste visible tant qu'un espace de travail est vide, et une fois que l'espace de travail a une fenêtre, il se cache jusqu'à ce que le pointeur atteigne son bord. Une fenêtre en plein écran le cache complètement.

![Le dock affiché au-dessus de deux fenêtres en mosaïque, le gestionnaire de fichiers et Neovim](images/navigation-dock-windows.webp)

![La grille des applications avec un champ de recherche et une icône pour chaque application installée](images/navigation-apps-grid.webp)

| Faites ceci | Pour |
| --- | --- |
| Cliquez sur une application | L'ouvrir, ou mettre sa fenêtre au premier plan. Cliquez à nouveau pour faire défiler ses fenêtres |
| Cliquez avec le bouton du milieu sur une application | Ouvrir une nouvelle fenêtre |
| Cliquez avec le bouton droit sur une application | La garder dans le dock, l'en retirer, ou la quitter |
| Faites glisser une icône le long du dock | La déplacer. Faire glisser une application en cours d'exécution parmi les autres la conserve là |
| Faites glisser le bouton des applications vers un autre bord de l'écran | Déplacer le dock là |
| Cliquez avec le bouton droit sur le bouton des applications | Définir _Position_, _Layout_, _Visibility_ et _Background_ |
| Cliquez avec le bouton droit sur une application dans la grille, ou appuyez sur `Delete` | La désinstaller |

Quelques applications répondent différemment à un clic. Files ne ramène qu'une fenêtre de l'espace de travail sur lequel vous vous trouvez et sinon en ouvre une nouvelle. Terminal et Agent démarrent toujours une autre fenêtre, même si une fenêtre réduite revient d'abord. Les applications que vous gardez dans le dock sont estompées tant qu'elles ne sont pas en cours d'exécution.

Le menu du bouton des applications, _Appearance_ dans le menu Omarchy, et les commandes dans un terminal modifient tous les mêmes réglages :

| Réglage | Ce qu'il fait | Dans le menu Omarchy | Depuis un terminal |
| --- | --- | --- | --- |
| _Position_ | Choisit le bord de l'écran où se trouve le dock | _Appearance > Dock > Dock Position_ | `omarchy dock position left` |
| _Layout_ | Définit [la disposition par défaut](#the-default-layout) | _Appearance > Workspace Layout_ | `omarchy hyprland workspace layout default scrolling` |
| _Visibility_ | Garde le dock toujours visible, fait que la première application le cache, ou le garde toujours caché | _Appearance > Dock > Dock Visibility_ | `omarchy dock visibility always` |
| _Background_ | Garde les icônes _Glassy_ ou _Clear_ en permanence | _Appearance > Dock > Dock Background_ | `omarchy dock background glassy` |

À moins de définir un arrière-plan, les icônes se tiennent nues sur un espace de travail vide, et sur une étagère vitreuse qui floute tout ce qui se trouve derrière elles une fois que l'espace de travail a une fenêtre.

Pour désactiver le dock, utilisez _Appearance > Dock > Dock Visibility > Disable Dock_ ou `omarchy dock visibility off`.

### Regrouper les fenêtres

Un groupe, c'est plusieurs fenêtres partageant une même tuile, comme des onglets. Vous regroupez les fenêtres avec `Super + G`. Une fois dans un groupe, chaque fenêtre que vous lancez pendant que celui-ci est actif lui appartiendra. Vous pouvez passer d'une fenêtre regroupée à l'autre avec `Super + Ctrl + Arrow Left/Right` ou `Super + Alt + 1/2/3/4` pour aller directement aux fenêtres regroupées dans l'ordre.

Vous pouvez sortir une fenêtre du groupe avec `Super + Alt + G` ou démonter tout le groupe en appuyant à nouveau sur `Super + G`. Enfin, vous pouvez déplacer des fenêtres extérieures au groupe vers celui-ci avec `Super + Alt + Arrows`.

### Faire sortir les fenêtres

Vous pouvez faire sortir une fenêtre de son attribution à un espace de travail avec `Super + O`. Cela l'épinglera comme une fenêtre flottante qui vous suit sur n'importe quel espace de travail où vous allez. Parfait pour les lecteurs vidéo et tout ce qui y ressemble.

![Le moniteur d'activité sorti et flottant au-dessus de deux fenêtres en mosaïque](images/navigation-popped-window.webp)

### Espace de travail scratchpad

Il existe un espace de travail scratchpad plein format spécial qui se superpose à l'espace de travail sur lequel vous vous trouvez. Vous accédez à ce qui s'y trouve avec `Super + S`, et vous y placez des fenêtres avec `Super + Alt + S`.

Il fonctionne bien pour des contrôles ou un terminal avec lesquels vous voulez interagir rapidement sans quitter l'espace de travail actuel.

### Console Quake

Enfin, il existe une console Quake à mi-hauteur qui descend au-dessus de l'espace de travail sur lequel vous vous trouvez. Basculez-la avec `Super + the key above Tab` (accent grave sur les dispositions US), et placez-y une fenêtre avec `Super + Shift + the key above Tab`.

La première fois qu'elle s'ouvre, elle lance votre [agent](32-ai.md) par défaut, ou vous demande d'en choisir un si vous n'en avez pas encore choisi. Tant que la console ne contient qu'une seule fenêtre, elle descend sous forme de panneau centré plutôt que de s'étendre sur tout l'écran. Mettez-y une deuxième application et elle retrouve sa pleine largeur, pour que les deux aient la place de se tenir côte à côte.

Pour retirer une fenêtre du scratchpad ou de la console, envoyez-la directement vers un autre espace de travail avec quelque chose comme `Super + Shift + 1`.

### Il faut un peu de temps pour s'y habituer !

Il faut un peu de temps pour s'habituer à naviguer sur votre bureau comme ça, mais une fois que ce sera fait, il vous sera difficile de revenir à une expérience de bureau traditionnelle pilotée à la souris !
