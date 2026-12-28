# Fenêtres et espaces de travail

Omarchy est un bureau en mosaïque : les fenêtres s’arrangent pour remplir l’écran au lieu de se chevaucher, et vous passez de l’une à l’autre, et d’un espace de travail (bureau virtuel) à l’autre, depuis le clavier. Tout dans Omarchy se fait au clavier. _TOUT !_

Au premier démarrage du système, vous obtenez un espace de travail vide avec la barre supérieure et le dock, et vous pouvez cliquer sur une application dans le dock ou sur le logo Omarchy dans la barre supérieure. Mais la méthode rapide consiste à appuyer sur `Super + Space` pour afficher le menu Omarchy, et depuis là, vous pouvez faire à peu près tout.

![Un espace de travail vide avec la barre supérieure au-dessus et le dock des applications épinglées en dessous](images/navigation-dock.webp)

Mais le menu Omarchy n’est même pas censé être le principal moyen d’utiliser le système la plupart du temps. Vous pouvez faire encore plus rapide ! Toutes les applications les plus importantes sont liées directement à des raccourcis individuels. Vous lancez le terminal avec `Super + Return` et un navigateur avec `Super + Shift + Return`. Essayez de faire l’un après l’autre, et vous verrez la magie de la mosaïque de Hyprland en action :

![Un navigateur et un terminal en mosaïque côte à côte](images/navigation-browser-terminal.webp)

Vous pouvez ensuite appuyer sur `Super + J` pour les empiler l’un au-dessus de l’autre au lieu de les mettre côte à côte :

![Le navigateur empilé au-dessus du terminal](images/navigation-stacked.webp)

Appuyez de nouveau sur `Super + J` pour les replacer côte à côte. Essayez ensuite `Super + Shift + Arrow Right` depuis le navigateur pour échanger les fenêtres.

Essayez maintenant `Super + Shift + T` pour lancer le moniteur d’activité. Il apparaîtra comme une fenêtre flottante, avec une barre de titre pour le déplacer et des boutons pour le réduire, l’agrandir, le mettre en mosaïque et le fermer. Chaque fenêtre flottante en reçoit une, où qu’elle soit. Vous pouvez la mettre en mosaïque à l’aide de son bouton de mosaïque ou de `Super + T` (et appuyer de nouveau dessus pour la rendre de nouveau flottante, car une fenêtre en mosaïque n’a pas de barre de titre). Appuyez maintenant sur `Super + Shift + F` pour ouvrir le gestionnaire de fichiers. Vous obtiendrez une belle configuration à quatre :

![Quatre fenêtres en mosaïque : navigateur, terminal, moniteur d’activité et gestionnaire de fichiers](images/navigation-fourway-tiling.webp)

### Se déplacer

Ce sont les raccourcis que vous utiliserez toute la journée. La liste complète se trouve dans [raccourcis clavier](10-hotkeys.md), et `Super + K` l’affiche à l’écran.

| Raccourci | Fonction |
| --- | --- |
| `Super + Arrow` | Déplacer le focus vers la fenêtre dans cette direction. Le curseur se déplace en son centre, et au bord d’un écran, le focus continue vers le moniteur de ce côté |
| `Super + Shift + Arrow` | Échanger la fenêtre avec celle dans cette direction |
| `Super + 2` | Aller au deuxième espace de travail |
| `Super + Shift + 2` | Déplacer la fenêtre active vers le deuxième espace de travail (`Super + Shift + 1` la ramène) |
| `Super + Shift + Alt + 2` | Déplacer la fenêtre active vers le deuxième espace de travail sans y basculer |
| `Super + W` ou `Super + Q` | Fermer la fenêtre |
| `Ctrl + Alt + Delete` | Fermer toutes les fenêtres |
| `Super + F` | Plein écran |
| `Super + Alt + F` | Pleine largeur, en gardant la barre supérieure |
| `Super + Ctrl + F` | Plein écran à l’intérieur de la fenêtre (parfait pour YouTube !) |

Si vous maintenez `Super` enfoncée et que vous utilisez la souris pour cliquer sur une fenêtre, vous pourrez réorganiser sa place. Si vous maintenez `Super` et que vous utilisez le bouton droit de la souris, vous pouvez redimensionner librement la fenêtre.

### Plus d’un moniteur

Avec plus d’un moniteur, chaque moniteur possède ses propres espaces de travail 1 à 10, et la barre supérieure de chaque moniteur affiche ses propres espaces de travail et celui qu’il montre.

- `Super + 2` va au deuxième espace de travail du moniteur où vous vous trouvez.
- `Super + Tab` fait défiler les espaces de travail du moniteur où vous vous trouvez.
- `Super + Shift + Ctrl + Arrows` déplace la fenêtre où vous vous trouvez vers le moniteur dans cette direction, sur l’espace de travail qu’il affiche.
- `Super + Shift + Alt + Arrows` déplace l’espace de travail où vous vous trouvez vers le moniteur dans cette direction, où il prend le même numéro s’il est libre.

Un moniteur conserve ses espaces de travail lorsque vous le débranchez : ils rejoignent ceux d’un autre écran, numérotés après ceux qu’il possède déjà, et retrouvent leurs anciens numéros lorsque le moniteur revient.

### Disposition dwindle ou disposition défilante

La disposition par défaut de Omarchy s’appelle dwindle. Elle garde toutes les fenêtres que vous ouvrez sur un même espace de travail visibles en permanence, même si elle doit les réduire.

![La disposition dwindle avec trois fenêtres partageant un espace de travail](images/navigation-dwindle-layout.webp)

Mais vous pouvez aussi choisir de transformer un espace de travail en disposition défilante, où les fenêtres sont alignées côte à côte, au-delà du bord visible de l’écran. Ou vous pouvez le rendre flottant, où les fenêtres se chevauchent librement et où vous les placez vous-même.

![La disposition défilante avec deux fenêtres pleine hauteur et un avis indiquant que la disposition de l’espace de travail est définie sur défilante](images/navigation-scrolling-layout.webp)

Appuyer sur `Super + L` rend un seul espace de travail flottant, appuyer de nouveau le rend défilant, et une troisième pression le ramène à dwindle. `Super + Alt + L` parcourt ces dispositions dans l’autre sens.

La barre supérieure marque l’espace de travail où vous vous trouvez avec sa disposition : un carré pour dwindle, un triangle pour flottant, et un cercle pour défilant. Cliquer sur cette marque fait aussi défiler la disposition, de même que la touche d’affichage sur les ordinateurs portables qui en possèdent une.

Le choix est propre à chaque espace de travail, et il persiste. Vous pouvez donc garder l’espace de travail 1 en dwindle pour la navigation et l’espace de travail 2 en défilant pour le code, et ils reviendront ainsi après un redémarrage.

Une fenêtre qui flotte de toute façon (une que vous avez sortie avec `Super + T`, ou une application qui s’ouvre toujours en flottant) continue de flotter lorsque l’espace de travail repasse en mosaïque.

### La disposition par défaut

Les nouveaux espaces de travail, et tous ceux auxquels vous n’avez pas attribué leur propre disposition avec `Super + L`, utilisent la disposition par défaut. Choisissez-la sous _Appearance > Workspace Layout_ : Mosaïque, Flottante ou Défilante. `omarchy hyprland workspace layout default scrolling` la définit depuis un terminal.

Changer la disposition par défaut réinitialise à cette disposition chaque espace de travail sans fenêtre, tandis qu’un espace qui a des fenêtres conserve la disposition qu’il possède. Une fenêtre réduite dans le dock compte toujours comme une fenêtre sur l’espace de travail qu’elle a quitté.

### Espaces de travail flottants

Un espace de travail flottant fonctionne comme un bureau traditionnel : les fenêtres se chevauchent, et vous les déplacez et les dimensionnez vous-même. Chaque fenêtre reçoit une barre de titre aux couleurs de votre thème, avec des boutons pour réduire, agrandir, mettre en mosaïque et fermer.

![Un espace de travail flottant avec des fenêtres qui se chevauchent, chacune avec une barre de titre et des boutons réduire, agrandir, mosaïque et fermer](images/navigation-floating-workspace.webp)

- Cliquez sur une fenêtre pour la mettre au premier plan.
- Redimensionnez-la depuis n’importe quel bord ou coin.
- Double-cliquez sur une barre de titre pour agrandir la fenêtre tout en gardant la barre supérieure visible, et de nouveau pour retrouver son ancienne taille.
- `Super + M` réduit aussi la fenêtre active. Une fenêtre réduite attend dans le dock ; cliquez sur son application pour la ramener.

Chrome et les autres navigateurs basés sur Chromium reçoivent la même barre de titre, car Omarchy les configure pour utiliser la barre de titre du système. Un navigateur que vous avez repassé à son propre cadre ignore la barre de titre et utilise à la place son propre en-tête ; `Super + Alt + F` l’agrandit, et `Super + M` le réduit.

### Le dock

Chaque espace de travail possède un dock, avec vos applications épinglées, tout ce qui est en cours d’exécution, et un bouton applications qui ouvre une grille de toutes les applications. `Super + Alt + Space` et _Apps_ dans le menu Omarchy ouvrent aussi cette grille. Le dock reste visible tant qu’un espace de travail est vide, et dès que l’espace de travail a une fenêtre, il se cache jusqu’à ce que le pointeur atteigne son bord. Une fenêtre en plein écran le cache complètement.

![Le dock affiché au-dessus de deux fenêtres en mosaïque, le gestionnaire de fichiers et Neovim](images/navigation-dock-windows.webp)

![La grille des applications avec un champ de recherche et une icône pour chaque application installée](images/navigation-apps-grid.webp)

| Faites ceci | Pour |
| --- | --- |
| Cliquer sur une application | L’ouvrir, ou mettre sa fenêtre au premier plan. Cliquer de nouveau pour parcourir ses fenêtres |
| Cliquer avec le bouton du milieu sur une application | Ouvrir une nouvelle fenêtre |
| Cliquer avec le bouton droit sur une application | La garder dans le dock, la retirer, ou la quitter |
| Faire glisser une icône le long du dock | La déplacer. Faire glisser une application en cours d’exécution parmi les autres la garde là |
| Faire glisser le bouton applications vers un autre bord de l’écran | Déplacer le dock là |
| Cliquer avec le bouton droit sur le bouton applications | Définir _Position_, _Layout_, _Visibility_ et _Background_ |
| Cliquer avec le bouton droit sur une application dans la grille, ou appuyer sur `Delete` | La désinstaller |

Quelques applications répondent différemment à un clic. Files ne ramène qu’une fenêtre de l’espace de travail où vous vous trouvez et ouvre sinon une nouvelle fenêtre. Terminal et Agent lancent toujours une autre fenêtre, même si une fenêtre réduite revient d’abord. Les applications que vous gardez dans le dock sont estompées tant qu’elles ne sont pas en cours d’exécution.

Le menu du bouton applications, _Appearance_ dans le menu Omarchy, et les commandes dans un terminal modifient tous les mêmes réglages :

| Réglage | Ce qu’il fait | Dans le menu Omarchy | Depuis un terminal |
| --- | --- | --- | --- |
| _Position_ | Choisit le bord de l’écran où se trouve le dock | _Appearance > Dock > Position_ | `omarchy dock position left` |
| _Layout_ | Définit [la disposition par défaut](#the-default-layout) | _Appearance > Workspace Layout_ | `omarchy hyprland workspace layout default scrolling` |
| _Visibility_ | Garde le dock toujours visible, fait que la première application le cache, ou le garde toujours caché | _Appearance > Dock > Visibility_ | `omarchy dock visibility always` |
| _Background_ | Garde les icônes _Glassy_ ou _Clear_ en permanence | _Appearance > Dock > Background_ | `omarchy dock background glassy` |

Sauf si vous définissez un arrière-plan, les icônes reposent nues sur un espace de travail vide, et sur une étagère vitreuse qui floute ce qui se trouve derrière elles dès que l’espace de travail a une fenêtre.

Pour désactiver le dock, utilisez _Appearance > Dock > Visibility > Disable_ ou `omarchy dock visibility off`. Il ne ressort alors que lorsqu’une fenêtre est réduite, afin que vous puissiez récupérer cette fenêtre, sauf si la barre possède une [liste de fenêtres ou une barre de menus](09-the-top-bar.md#a-taskbar-or-a-menu-bar).

### Icônes du bureau

Le bureau est nu tel qu’il est livré. _Appearance > Desktop Icons_ place des icônes le long du côté gauche ou droit de celui-ci, pour votre ordinateur, dossier personnel, documents, disque, réseau, navigateur, terminal, réglages et corbeille. Double-cliquez sur l’une d’elles pour l’ouvrir.

Pour n’en avoir que certaines, nommez celles que vous voulez, dans l’ordre :

```bash
omarchy desktop icons left home documents trash
omarchy desktop icons off
```

### Regrouper les fenêtres

Un groupe est constitué de plusieurs fenêtres partageant une même tuile, comme des onglets. Vous regroupez les fenêtres à l’aide de `Super + G`. Une fois que vous êtes dans un groupe, chaque fenêtre que vous lancez pendant qu’il est actif appartiendra au groupe. Vous pouvez passer d’une fenêtre groupée à l’autre à l’aide de `Super + Ctrl + Arrow Left/Right` ou de `Super + Alt + 1/2/3/4` pour aller directement aux fenêtres groupées dans l’ordre.

Vous pouvez sortir une fenêtre du regroupement avec `Super + Alt + G` ou démonter tout le groupe en appuyant de nouveau sur `Super + G`. Enfin, vous pouvez déplacer des fenêtres extérieures au groupe vers celui-ci avec `Super + Alt + Arrows`.

### Sortir les fenêtres

Vous pouvez sortir une fenêtre de son attribution d’espace de travail avec `Super + O`. Cela l’épinglera comme une fenêtre flottante qui vous suit sur n’importe quel espace de travail où vous allez. Parfait pour les lecteurs vidéo et les applications du même genre.

![Le moniteur d’activité sorti et flottant au-dessus de deux fenêtres en mosaïque](images/navigation-popped-window.webp)

### Espace de travail scratchpad

Il existe un espace de travail scratchpad spécial en pleine taille qui se superpose à l’espace de travail où vous vous trouvez actuellement. Vous accédez à ce qui s’y trouve à l’aide de `Super + S`, et vous y placez des fenêtres à l’aide de `Super + Alt + S`.

Il fonctionne bien pour des contrôles ou un terminal avec lesquels vous voulez interagir rapidement sans quitter l’espace de travail actuel.

### Console Quake

Enfin, il existe une console Quake à mi-hauteur qui descend sur l’espace de travail où vous vous trouvez actuellement. Basculez-la avec `Super + the key above Tab` (accent grave sur les dispositions US), et placez-y une fenêtre à l’aide de `Super + Shift + the key above Tab`.

La première fois qu’elle s’ouvre, elle lance un terminal. Si vous préférez y avoir votre [agent](32-ai.md) par défaut, choisissez-le sous _Setup > Keyboard > Qconsole_. Les machines installées avant l’existence de ce réglage restent sur l’agent jusqu’à ce que vous le changiez.

Lorsque la console ne contient qu’une seule fenêtre, elle descend sous forme de panneau centré plutôt que de s’étendre sur tout l’écran. Placez-y une deuxième application et elle retrouve toute la largeur, afin que les deux aient la place de se tenir côte à côte.

Pour déplacer une fenêtre hors du scratchpad ou de la console, envoyez-la directement vers un autre espace de travail avec quelque chose comme `Super + Shift + 1`.

### Il faut un peu de temps pour s’y habituer !

Il faut un peu de temps pour s’habituer à naviguer sur votre bureau de cette façon, mais une fois que vous y serez habitué, il sera difficile de revenir à une expérience de bureau traditionnelle pilotée à la souris !
