# Navigation

Tout dans Omarchy se fait au clavier — _TOUT !_ Au premier démarrage du système, vous ne pouvez littéralement rien faire avec la seule souris. Mais vous pouvez appuyer sur `Super + Space` pour afficher le menu Omarchy et, à partir de là, vous pouvez faire à peu près tout.

Mais le menu Omarchy n'est même pas censé être le principal moyen d'utiliser le système la plupart du temps. On peut faire encore plus rapide ! Toutes les applications les plus importantes sont liées directement à des raccourcis clavier individuels. Vous lancez le terminal avec `Super + Return` et un navigateur avec `Super + Shift + Return`. Essayez de faire l'un après l'autre, et vous verrez la magie du pavage de Hyprland en action :

 ![navigation-browser-terminal](images/navigation-browser-terminal.webp)

Vous pouvez ensuite appuyer sur `Super + J` pour les empiler l'une sur l'autre au lieu de les mettre côte à côte :

 ![navigation-stacked](images/navigation-stacked.webp)

Appuyez à nouveau sur `Super + J` pour les remettre côte à côte. Essayez ensuite `Super + Shift + Arrow Right` pendant que vous êtes dans le navigateur pour intervertir les fenêtres.

Essayez maintenant `Super + Shift + T` pour lancer le moniteur Activity. Il apparaîtra sous forme de fenêtre flottante, avec une barre de titre pour le faire glisser et des boutons pour le réduire, l'agrandir, le mettre en pavage et le fermer. Chaque fenêtre flottante en reçoit une, où qu'elle se trouve. Vous pouvez la mettre en pavage à l'aide de son bouton de pavage ou de `Super + T` (et appuyer à nouveau dessus pour la rendre à nouveau flottante, puisqu'une fenêtre en pavage n'a pas de barre de titre). Appuyez maintenant sur `Super + Shift + F` pour ouvrir le gestionnaire de fichiers. Vous obtiendrez une belle configuration à quatre fenêtres :

 ![navigation-fourway-tiling](images/navigation-fourway-tiling.webp)

Vous naviguez entre les fenêtres pour choisir celle que vous voulez rendre active avec `Super + Arrow`. Cela changera le focus et déplacera le curseur au centre de la nouvelle application. Au bord d'un écran, cela continue vers le moniteur situé de ce côté.

Si vous appuyez sur `Super + Shift + 2`, vous déplacerez l'application actuellement ciblée vers le deuxième espace de travail. `Super + Shift + 1` la ramène. (Et `Super + Shift + Alt + 2` déplacera l'application actuellement ciblée vers le deuxième espace de travail sans basculer vers celui-ci).

Avec plus d'un moniteur, chaque moniteur possède ses propres espaces de travail 1 à 10. `Super + 2` va au deuxième espace de travail du moniteur sur lequel vous vous trouvez, et la barre supérieure de chaque moniteur affiche ses propres espaces de travail et celui qu'il affiche. `Super + Tab` fait défiler les espaces de travail du moniteur sur lequel vous vous trouvez. `Super + Shift + Ctrl + Arrows` déplace la fenêtre sur laquelle vous vous trouvez vers le moniteur situé dans cette direction, sur l'espace de travail qu'il affiche, et `Super + Shift + Alt + Arrows` déplace l'espace de travail sur lequel vous vous trouvez vers le moniteur situé dans cette direction, où il prend le même numéro s'il est libre. Un moniteur conserve ses espaces de travail lorsque vous le débranchez : ils rejoignent ceux d'un autre écran, numérotés après ceux qu'il possède déjà, et retrouvent leurs anciens numéros lorsque le moniteur revient.

Si vous maintenez `Super` enfoncée et utilisez la souris pour cliquer sur une fenêtre, vous pourrez réorganiser sa position. Si vous maintenez `Super` enfoncée et utilisez le bouton droit de la souris, vous pouvez redimensionner librement la fenêtre.

Vous fermez une fenêtre avec `Super + W` ou `Super + Q` (et vous fermez toutes les fenêtres avec `Ctrl + Alt + Delete`).

Vous pouvez aussi passer en plein écran avec `Super + F`, ou même simplement en pleine largeur (en conservant la barre supérieure) avec `Super + Alt + F`, ou en plein écran à l'intérieur d'une fenêtre avec `Super + Ctrl + F` (parfait pour YouTube !).

### Disposition dwindle contre disposition scrolling

La disposition par défaut de Omarchy s'appelle dwindle. Elle garde toutes les fenêtres que vous ouvrez sur un même espace de travail visibles en permanence, même si elle doit les réduire pour cela.

 ![navigation-dwindle-layout](images/navigation-dwindle-layout.webp)

Mais vous pouvez aussi choisir de transformer un espace de travail en disposition scrolling, où les fenêtres sont alignées côte à côte, au-delà du bord visible de l'écran. Ou vous pouvez le rendre flottant, où les fenêtres se chevauchent librement et où vous les placez vous-même.

Appuyer sur `Super + L` rend un espace de travail individuel flottant, appuyer à nouveau dessus le rend défilant, et une troisième pression le ramène à dwindle. `Super + Alt + L` les parcourt dans l'autre sens. Une fenêtre qui flotte de toute façon — une que vous avez détachée avec `Super + T`, ou une application qui s'ouvre toujours en mode flottant — reste flottante lorsque l'espace de travail repasse en pavage. La barre supérieure marque l'espace de travail sur lequel vous vous trouvez avec sa disposition : un carré pour dwindle, un triangle pour le mode flottant et un cercle pour le mode défilant. Cliquer sur cette marque fait aussi défiler les dispositions, tout comme la touche d'affichage sur les ordinateurs portables qui en possèdent une.

 ![navigation-scrolling-layout](images/navigation-scrolling-layout.webp)

Le choix se fait par espace de travail, et il est conservé. Vous pouvez donc garder l'espace de travail 1 en dwindle pour la navigation et l'espace de travail 2 en scrolling pour le code, et ils reviendront ainsi après un redémarrage.

Si vous souhaitez utiliser la disposition scrolling par défaut, vous pouvez la définir dans `~/.config/hypr/looknfeel.lua` :

```lua
hl.config({
  general = {
    layout = "scrolling",
  },
})
```

### Espaces de travail flottants

Un espace de travail flottant fonctionne comme un bureau traditionnel : les fenêtres se chevauchent, et vous les déplacez et les dimensionnez vous-même. Chaque fenêtre reçoit une barre de titre aux couleurs de votre thème, avec des boutons pour la réduire, l'agrandir, la mettre en pavage et la fermer. `Super + M` réduit aussi la fenêtre ciblée. Une fenêtre réduite attend dans le dock ; cliquez sur son application pour la ramener. Cliquez sur une fenêtre pour la mettre au premier plan. Redimensionnez-la depuis n'importe quel bord ou coin. Double-cliquez sur une barre de titre pour agrandir la fenêtre tout en gardant la barre supérieure visible, et à nouveau pour retrouver son ancienne taille. Chrome et les autres navigateurs basés sur Chromium, Disks et Document Viewer ignorent la barre de titre et utilisent leur propre en-tête à la place ; `Super + Alt + F` les agrandit, et `Super + M` les réduit.

Chaque espace de travail possède un dock, avec vos applications épinglées, tout ce qui est en cours d'exécution, et une grille de toutes les applications derrière le bouton des applications, que `Super + Alt + Space` et _Apps_ dans le menu Omarchy ouvrent aussi. Cliquez avec le bouton droit sur une application de la grille, ou appuyez sur `Delete`, pour la désinstaller. Cliquez sur une application pour l'ouvrir, ou pour mettre sa fenêtre au premier plan ; cliquez à nouveau pour faire défiler ses fenêtres. Files ne ramène une fenêtre que depuis l'espace de travail sur lequel vous vous trouvez et en ouvre sinon une nouvelle, et Terminal et Agent en lancent toujours une autre, même si une fenêtre réduite revient d'abord. Un clic du milieu ouvre une nouvelle fenêtre. Faites glisser une icône le long du dock pour la déplacer ; faire glisser une application en cours d'exécution parmi les autres la conserve à cet endroit. Cliquez avec le bouton droit pour conserver une application dans le dock, l'en retirer ou la quitter. Le dock reste visible tant qu'un espace de travail est vide, et une fois que l'espace de travail possède une fenêtre, il se masque jusqu'à ce que le pointeur atteigne son bord. Une fenêtre en plein écran le masque complètement. Faites glisser le bouton des applications vers un autre bord de l'écran pour y déplacer le dock. Cliquez dessus avec le bouton droit pour _Position_, afin de choisir un bord, _Layout_, afin de définir la disposition par défaut comme le fait _Appearance > Workspace Layout_, et _Visibility_, afin de garder le dock toujours visible, de le faire masquer par la première application, ou de le garder toujours masqué. `omarchy dock visibility always` définit cela depuis un terminal. La position se trouve aussi sous _Appearance > Dock > Dock Position_, et `omarchy dock position left` la définit depuis un terminal. Les applications que vous conservez dans le dock sont estompées lorsqu'elles ne sont pas en cours d'exécution. Pour limiter le dock aux espaces de travail flottants, utilisez _Appearance > Dock > Dock Only on Floating_ ou `omarchy dock tiling off`.

Les nouveaux espaces de travail, et tous ceux auxquels vous n'avez pas attribué leur propre disposition avec `Super + L`, utilisent la disposition par défaut. Changer la disposition par défaut réinitialise vers celle-ci tous les espaces de travail sans fenêtres, tandis qu'un espace de travail avec des fenêtres conserve la disposition qu'il possède. Une fenêtre réduite dans le dock compte toujours comme une fenêtre sur l'espace de travail qu'elle a quitté. Choisissez-la sous _Appearance > Workspace Layout_ : Tiling, Floating ou Scrolling. `omarchy hyprland workspace layout default scrolling` la définit depuis un terminal.

### Grouper les fenêtres

Les fenêtres peuvent être groupées à l'aide de `Super + G`. Une fois que vous êtes dans un groupe, chaque fenêtre que vous lancez tant que celui-ci est actif appartiendra au groupe. Vous pouvez vous déplacer entre ces fenêtres groupées à l'aide de `Super + Ctrl + Arrow Left/Right` ou de `Super + Alt + 1/2/3/4` pour aller directement aux fenêtres groupées dans l'ordre.

Vous pouvez sortir une fenêtre du groupe avec `Super + Alt + G` ou dissoudre l'ensemble du groupe en appuyant à nouveau sur `Super + G`. Enfin, vous pouvez déplacer des fenêtres situées en dehors du groupe vers celui-ci avec `Super + Alt + Arrows`.

### Détacher les fenêtres

Vous pouvez détacher une fenêtre de son attribution d'espace de travail avec `Super + O`. Cela l'épinglera comme une fenêtre flottante qui vous suit sur n'importe quel espace de travail où vous allez. Parfait pour les lecteurs vidéo et ce genre de choses.

 ![navigation-popped-window](images/navigation-popped-window.webp)

### Espace de travail scratchpad

Il existe un espace de travail scratchpad spécial en pleine taille qui se superpose à l'espace de travail sur lequel vous vous trouvez actuellement. Vous accédez à ce qui s'y trouve à l'aide de `Super + S`, et vous y placez des fenêtres à l'aide de `Super + Alt + S`.

Il fonctionne bien pour des contrôles ou un terminal avec lesquels vous voulez interagir rapidement sans quitter l'espace de travail actuel.

### Console Quake

Enfin, il existe une console Quake à mi-hauteur qui descend sur l'espace de travail sur lequel vous vous trouvez actuellement. Basculez-la avec `Super + the key above Tab` (accent grave sur les dispositions US), et placez-y une fenêtre à l'aide de `Super + Shift + the key above Tab`.

La première fois qu'elle s'ouvre, elle lance votre agent par défaut, ou vous demande d'en choisir un si vous n'en avez pas encore choisi. Lorsque la console ne contient qu'une seule fenêtre, elle descend sous forme de panneau centré plutôt que de s'étendre sur tout l'écran. Placez-y une deuxième application et elle retrouve sa pleine largeur, afin que les deux aient la place de se tenir côte à côte.

Pour déplacer une fenêtre hors du scratchpad ou de la console, envoyez-la directement vers un autre espace de travail avec quelque chose comme `Super + Shift + 1`.

### Il faut un peu de temps pour s'y habituer !

Il faut un peu de temps pour s'habituer à naviguer ainsi sur votre bureau, mais une fois que vous y serez habitué, il sera difficile de revenir à une expérience de bureau traditionnelle pilotée à la souris !
