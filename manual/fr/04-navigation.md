# Navigation

Tout dans Omarchy se fait au clavier — _TOUT !_ Quand le système démarre pour la première fois, vous ne pouvez littéralement rien faire avec la seule souris. Mais vous pouvez appuyer sur `Super + Space` pour afficher le menu Omarchy, et à partir de là, vous pouvez faire à peu près tout.

Mais le menu Omarchy n'est même pas censé être le principal moyen d'utiliser le système la plupart du temps. On peut faire plus rapide ! Toutes les applications les plus importantes sont directement associées à des raccourcis individuels. Vous lancez le terminal avec `Super + Return` et un navigateur avec `Super + Shift + Return`. Essayez de faire l'un après l'autre, et vous verrez la magie du tiling de Hyprland en action :

 ![navigation-browser-terminal](images/navigation-browser-terminal.webp)

Vous pouvez ensuite appuyer sur `Super + J` pour les empiler l'une sur l'autre au lieu de les mettre côte à côte :

 ![navigation-stacked](images/navigation-stacked.webp)

Appuyez de nouveau sur `Super + J` pour les remettre côte à côte. Essayez ensuite `Super + Shift + Arrow Right` dans le navigateur pour échanger les fenêtres.

Essayez maintenant `Super + Shift + T` pour lancer le moniteur Activity. Il apparaîtra sous forme de fenêtre flottante, avec une barre de titre pour le faire glisser et des boutons pour le minimiser, le maximiser, le mettre en mosaïque et le fermer. Chaque fenêtre flottante en a une, où qu'elle se trouve. Vous pouvez la mettre en mosaïque à l'aide de son bouton de mosaïque ou de `Super + T` (et appuyer de nouveau dessus pour la rendre à nouveau flottante, puisqu'une fenêtre en mosaïque n'a pas de barre de titre). Appuyez maintenant sur `Super + Shift + F` pour ouvrir le gestionnaire de fichiers. Vous aurez une belle configuration en quatre parties :

 ![navigation-fourway-tiling](images/navigation-fourway-tiling.webp)

Vous naviguez entre les fenêtres pour choisir celle que vous voulez rendre active avec `Super + Arrow`. Cela changera de focus et déplacera le curseur au centre de la nouvelle application. Au bord d'un écran, cela continue vers le moniteur de ce côté.

Si vous appuyez sur `Super + Shift + 2`, vous déplacerez l'application actuellement active vers le deuxième espace de travail. `Super + Shift + 1` la ramène. (Et `Super + Shift + Alt + 2` déplacera l'application actuellement active vers le deuxième espace de travail sans basculer dessus).

Avec plus d'un moniteur, chaque moniteur possède ses propres espaces de travail 1 à 10. `Super + 2` va au deuxième espace de travail du moniteur sur lequel vous vous trouvez, et la barre supérieure de chaque moniteur affiche ses propres espaces de travail et celui qu'il affiche. `Super + Tab` fait défiler les espaces de travail du moniteur sur lequel vous vous trouvez. `Super + Shift + Ctrl + Arrows` déplace la fenêtre sur laquelle vous vous trouvez vers le moniteur dans cette direction, sur l'espace de travail qu'il affiche, et `Super + Shift + Alt + Arrows` déplace l'espace de travail sur lequel vous vous trouvez vers le moniteur dans cette direction, où il prend le même numéro s'il est libre. Un moniteur conserve ses espaces de travail lorsque vous le débranchez : ils rejoignent ceux d'un autre écran, numérotés après ceux qu'il possède déjà, et retrouvent leurs anciens numéros lorsque le moniteur revient.

Si vous maintenez `Super` enfoncé et utilisez la souris pour cliquer sur une fenêtre, vous pourrez réorganiser sa position. Si vous maintenez `Super` et utilisez le bouton droit de la souris, vous pouvez redimensionner librement la fenêtre.

Vous fermez une fenêtre avec `Super + W` ou `Super + Q` (et fermez toutes les fenêtres avec `Ctrl + Alt + Delete`).

Vous pouvez aussi passer en plein écran avec `Super + F` ou même simplement en pleine largeur (en conservant la barre supérieure) avec `Super + Alt + F` ou en plein écran à l'intérieur d'une fenêtre avec `Super + Ctrl + F` (parfait pour YouTube !).

### Disposition dwindle contre disposition scrolling

La disposition par défaut d'Omarchy s'appelle dwindle. Elle garde toutes les fenêtres que vous ouvrez sur un même espace de travail visibles en permanence, même si elle doit les réduire.

 ![navigation-dwindle-layout](images/navigation-dwindle-layout.webp)

Mais vous pouvez aussi choisir de transformer un espace de travail en disposition scrolling, où les fenêtres sont alignées côte à côte, au-delà du bord visible de l'écran. Ou vous pouvez le rendre flottant, où les fenêtres se chevauchent librement et où vous les placez vous-même.

Appuyer sur `Super + L` rend un seul espace de travail flottant, appuyer de nouveau le rend scrolling, et une troisième pression le ramène à dwindle. `Super + Alt + L` parcourt ces dispositions dans l'autre sens. Une fenêtre qui flotte de toute façon — celle que vous avez détachée avec `Super + T`, ou une application qui s'ouvre toujours en mode flottant — reste flottante lorsque l'espace de travail revient en mosaïque. La barre supérieure marque l'espace de travail sur lequel vous vous trouvez avec sa disposition : un carré pour dwindle, un triangle pour flottant, et un cercle pour scrolling. Cliquer sur cette marque fait aussi défiler les dispositions, tout comme la touche d'affichage sur les ordinateurs portables qui en ont une.

 ![navigation-scrolling-layout](images/navigation-scrolling-layout.webp)

Le choix se fait par espace de travail, et il persiste. Vous pouvez donc garder l'espace de travail 1 en dwindle pour la navigation et l'espace de travail 2 en scrolling pour le code, et ils reviendront ainsi après un redémarrage.

Si vous souhaitez utiliser la disposition scrolling par défaut, vous pouvez le définir dans `~/.config/hypr/looknfeel.lua` :

```lua
hl.config({
  general = {
    layout = "scrolling",
  },
})
```

### Espaces de travail flottants

Un espace de travail flottant fonctionne comme un bureau traditionnel : les fenêtres se chevauchent, et vous les déplacez et les dimensionnez vous-même. Chaque fenêtre reçoit une barre de titre aux couleurs de votre thème, avec des boutons pour minimiser, maximiser, mettre en mosaïque et fermer. `Super + M` minimise aussi la fenêtre active. Une fenêtre minimisée attend dans le dock ; cliquez sur son application pour la ramener. Cliquez sur une fenêtre pour la mettre au premier plan. Redimensionnez-la depuis n'importe quel bord ou coin. Double-cliquez sur une barre de titre pour maximiser la fenêtre tout en gardant la barre supérieure visible, et de nouveau pour retrouver sa taille précédente. Chrome et les autres navigateurs basés sur Chromium, Disks et Document Viewer ignorent la barre de titre et utilisent leur propre en-tête à la place ; `Super + Alt + F` les maximise, et `Super + M` les minimise.

Chaque espace de travail possède un dock, avec vos applications épinglées, tout ce qui est en cours d'exécution, et une grille de toutes les applications derrière le bouton des applications, que `Super + Alt + Space` et _Apps_ dans le menu Omarchy ouvrent également. Faites un clic droit sur une application dans la grille, ou appuyez sur `Delete`, pour la désinstaller. Cliquez sur une application pour l'ouvrir, ou pour mettre sa fenêtre au premier plan ; cliquez de nouveau pour parcourir ses fenêtres. Files ramène uniquement une fenêtre depuis l'espace de travail sur lequel vous vous trouvez et en ouvre sinon une nouvelle, et Terminal et Agent en lancent toujours une autre, bien qu'une fenêtre minimisée revienne d'abord. Un clic du milieu ouvre une nouvelle fenêtre. Faites glisser une icône le long du dock pour la déplacer ; faire glisser une application en cours d'exécution parmi les autres la conserve à cet endroit. Faites un clic droit pour conserver une application dans le dock, l'en retirer, ou la quitter. Le dock reste visible tant qu'un espace de travail est vide, et une fois que l'espace de travail contient une fenêtre, il se masque jusqu'à ce que le pointeur atteigne son bord. Une fenêtre en plein écran le masque complètement. Faites glisser le bouton des applications vers un autre bord de l'écran pour y déplacer le dock. Faites un clic droit dessus pour _Position_, afin de choisir un bord, _Layout_, afin de définir la disposition par défaut comme le fait _Appearance > Workspace Layout_, et _Visibility_, afin de garder le dock toujours visible, de le faire masquer par la première application, ou de le garder toujours masqué. `omarchy dock visibility always` définit cela depuis un terminal. La position se trouve aussi sous _Appearance > Dock > Dock Position_, et `omarchy dock position left` la définit depuis un terminal. Les applications que vous conservez dans le dock sont estompées lorsqu'elles ne sont pas en cours d'exécution. Pour désactiver le dock, utilisez _Appearance > Dock > Dock Visibility > Disable Dock_ ou `omarchy dock visibility off`.

Les nouveaux espaces de travail, et ceux auxquels vous n'avez pas donné leur propre disposition avec `Super + L`, utilisent la disposition par défaut. Changer la disposition par défaut la réapplique à chaque espace de travail sans fenêtres, tandis qu'un espace de travail contenant des fenêtres conserve la disposition qu'il a. Une fenêtre minimisée dans le dock compte toujours comme une fenêtre sur l'espace de travail qu'elle a quitté. Choisissez-la sous _Appearance > Workspace Layout_ : Tiling, Floating ou Scrolling. `omarchy hyprland workspace layout default scrolling` la définit depuis un terminal.

### Regrouper les fenêtres

Les fenêtres peuvent être regroupées à l'aide de `Super + G`. Une fois que vous êtes dans un groupe, chaque fenêtre que vous lancez pendant qu'il est actif appartiendra au groupe. Vous pouvez passer d'une de ces fenêtres regroupées à l'autre à l'aide de `Super + Ctrl + Arrow Left/Right` ou de `Super + Alt + 1/2/3/4` pour aller directement aux fenêtres regroupées dans l'ordre.

Vous pouvez sortir une fenêtre du groupe avec `Super + Alt + G` ou démonter l'ensemble du groupe en appuyant de nouveau sur `Super + G`. Enfin, vous pouvez déplacer des fenêtres extérieures au groupe vers celui-ci avec `Super + Alt + Arrows`.

### Détacher les fenêtres

Vous pouvez détacher une fenêtre de son espace de travail avec `Super + O`. Cela l'épinglera comme une fenêtre flottante qui vous suit sur n'importe quel espace de travail où vous allez. Parfait pour les lecteurs vidéo et ce genre de choses.

 ![navigation-popped-window](images/navigation-popped-window.webp)

### Espace de travail scratchpad

Il existe un espace de travail scratchpad spécial, plein écran, qui se superpose à l'espace de travail sur lequel vous vous trouvez actuellement. Vous accédez à ce qu'il contient avec `Super + S`, et vous y placez des fenêtres avec `Super + Alt + S`.

Il convient bien aux contrôles ou à un terminal avec lesquels vous voulez interagir rapidement sans quitter l'espace de travail actuel.

### Console Quake

Enfin, il existe une console Quake à mi-hauteur qui descend par-dessus l'espace de travail sur lequel vous vous trouvez actuellement. Basculez-la avec `Super + the key above Tab` (accent grave sur les dispositions US), et placez-y une fenêtre avec `Super + Shift + the key above Tab`.

La première fois qu'elle s'ouvre, elle lance votre agent par défaut, ou vous demande d'en choisir un si vous ne l'avez pas encore fait. Lorsque la console ne contient qu'une seule fenêtre, elle descend comme un panneau centré plutôt que de s'étendre sur tout l'écran. Placez-y une deuxième application et elle reprend toute la largeur, afin que les deux aient la place de se tenir côte à côte.

Pour déplacer une fenêtre hors du scratchpad ou de la console, envoyez-la directement vers un autre espace de travail avec quelque chose comme `Super + Shift + 1`.

### Il faut un peu de temps pour s'y habituer !

Il faut un peu de temps pour s'habituer à naviguer sur votre bureau de cette façon, mais une fois que vous y serez habitué, il sera difficile de revenir à une expérience de bureau traditionnelle pilotée à la souris !
