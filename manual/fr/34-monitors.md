# Écrans

Presque tout ce qui concerne vos écrans se règle au même endroit : le panneau d'affichage dans la barre supérieure, que vous ouvrez en cliquant sur l'icône d'affichage ou en appuyant sur `Super + Ctrl + D`. Il règle l'échelle, la luminosité, la résolution, le taux de rafraîchissement, la rotation et la position de chaque écran, ainsi que la taille du texte pour l'ensemble du bureau. Ce chapitre couvre le panneau, les raccourcis clavier qui l'accompagnent et le fichier de configuration pour les quelques choses que le panneau ne permet pas de régler.

![Le panneau d'affichage avec un curseur de taille du texte, des boutons d'échelle de 1x à 4x et une disposition de deux écrans](images/monitors-display-panel.webp)

### Mise à l'échelle

L'échelle détermine la taille à laquelle tout est dessiné. Omarchy laisse Hyprland choisir une échelle pour chaque écran, afin qu'un écran à plus faible densité ne soit pas forcé à 2x. Si le choix ne vous convient pas, par exemple sur un 4K de 27" ou 32", modifiez-le :

- Choisissez une échelle dans le panneau d'affichage (`Super + Ctrl + D`), ou
- Parcourez les principales (1x, 1.25x, 1.5x, 2x, 3x, 4x) avec `Super + /` pour augmenter et `Super + Alt + /` pour diminuer.

Dans les deux cas, le changement ne s'applique qu'à l'écran sur lequel vous êtes concentré, de sorte qu'un écran d'ordinateur portable et un écran externe peuvent chacun avoir leur propre échelle.

Vos choix dans le panneau sont enregistrés par écran physique dans `~/.local/state/omarchy/monitors/settings`, ils survivent donc à un redémarrage et suivent l'écran quel que soit le port ou la station d'accueil sur lequel il sera branché ensuite.

#### Quand certaines applications s'affichent en trop grand

Les applications GTK et X11 font exception à la mise à l'échelle par écran. Elles partagent une seule échelle pour tous les écrans, définie par une variable d'environnement appelée `GDK_SCALE`, et elles s'affichent au départ comme pour un écran 2x jusqu'à ce que vous choisissiez une échelle dans le panneau d'affichage. Sur un écran 1080p ou 1440p, elles peuvent donc s'afficher en trop grand.

La solution consiste à choisir 1x pour cet écran dans le panneau, puis à quitter et rouvrir les applications trop grandes, car le changement ne concerne que les applications lancées après lui. (Vous pouvez fermer toutes les fenêtres d'un coup avec `Ctrl + Alt + Del` !)

Une fois que vous avez choisi une échelle, `GDK_SCALE` suit l'écran ayant l'échelle la plus faible, donc avec deux écrans différents, ces applications s'afficheront un peu petites sur le plus dense plutôt que trop grandes sur l'autre.

### Agrandir ou réduire le texte

La mise à l'échelle de l'écran modifie la taille de tout. Si vous voulez seulement un texte plus grand ou plus petit, utilisez le curseur de taille du texte dans le panneau d'affichage, ou la commande qui se cache derrière :

```
omarchy display text size 14
```

Elle prend une taille en pixels entre 9 et 20, et modifie ensemble le shell Omarchy, les applications GTK et votre terminal, de sorte que l'ensemble du bureau reste proportionné. Lancez-la sans argument pour voir où vous en êtes, et `omarchy display text size reset` pour revenir à la valeur par défaut. Foot est le seul retardataire : il n'a aucun moyen de recharger sa configuration, donc les terminaux déjà ouverts conservent leur ancienne taille jusqu'à ce que vous en ouvriez un nouveau.

### Contrôler la luminosité

La luminosité de l'écran se contrôle avec les touches de fonction dédiées pour augmenter ou diminuer la luminosité. Maintenez `Shift` en les appuyant pour passer directement à la luminosité maximale ou minimale. Les touches contrôlent l'écran sur lequel vous êtes concentré, donc les écrans externes se règlent de la même manière que l'écran de l'ordinateur portable, soit via un rétroéclairage noyau exposé par l'écran, soit via DDC/CI (la norme pour contrôler un écran via son câble).

### Étendre et dupliquer les écrans d'ordinateur portable

Quand vous connectez un écran externe à votre ordinateur portable, l'affichage est automatiquement étendu. Vous pouvez passer en duplication à la place avec _Étendre_ | _Dupliquer_ dans le panneau d'affichage, _Déclencheur > Matériel_ dans le menu Omarchy, ou `Super + Ctrl + Alt + Delete`. C'est particulièrement utile si cet écran externe est un projecteur et que vous voulez montrer quelque chose tout en travaillant.

En mode étendu, fermer le capot de l'ordinateur portable éteint automatiquement l'écran interne, et l'ouvrir le rallume. Vous pouvez aussi contrôler cela manuellement via _Déclencheur > Matériel_ dans le menu Omarchy ou avec `Super + Ctrl + Delete`.

Ce que fait la fermeture du capot dépend de l'alimentation et des écrans :

| Situation | Fermeture du capot |
| --- | --- |
| Branché, écran externe connecté | L'ordinateur portable reste éveillé, même si l'écran externe se déconnecte brièvement |
| Branché, aucun écran externe | L'ordinateur portable se verrouille, mais ne se met pas en veille |
| Sur batterie | L'ordinateur portable se met en suspension comme d'habitude |

### Disposer plusieurs écrans

Le panneau d'affichage dessine vos écrans là où ils se trouvent : faites glisser un écran contre le bord d'un autre pour le placer là, et la disposition est enregistrée avec les autres réglages de chaque écran.

Pour tout ce que le panneau ne couvre pas, ajoutez des entrées `hl.monitor` dans `~/.config/hypr/monitors.lua`. Le fichier est livré avec des exemples commentés pour garder un écran éteint, des modes que le panneau ne propose pas, la couleur 10 bits et le taux de rafraîchissement variable, et [la documentation Hyprland sur les écrans](https://wiki.hypr.land/Configuring/Basics/Monitors/) contient le reste. Vous pouvez aussi jeter un œil à [Hyprmon](https://github.com/erans/hyprmon/), si vous voulez un TUI pour vous aider à positionner plusieurs écrans.

Omarchy ne modifie jamais `monitors.lua`, et les choix faits dans le panneau ont priorité sur toute règle pour le même écran qui s'y trouve. Si vous préférez régler vos écrans entièrement dans ce fichier, ajoutez `omarchy_monitor_panel_settings = false` dedans, et les changements du panneau ne dureront que jusqu'au prochain rechargement de Hyprland.

### Passer d'un écran à l'autre

Les touches fléchées fonctionnent entre les écrans qui partagent un bord dans votre disposition. Les écrans qui ne se touchent qu'à un coin, ou qui ont un espace entre eux, ne sont pas voisins, utilisez donc `Ctrl + Alt + Tab` pour passer de l'un à l'autre.

| Raccourci clavier | Entre les écrans |
| --- | --- |
| `Super + Arrow` | Déplace le focus vers l'écran de ce côté une fois qu'il n'y a plus de fenêtre dans cette direction |
| `Super + Shift + Arrow` | Échange avec une fenêtre sur l'écran de ce côté |
| `Super + Alt + Arrow` | Déplace la fenêtre dans un groupe sur l'écran de ce côté |
| `Super + Shift + Ctrl + Arrow` | Déplace la fenêtre vers l'écran de ce côté, sur l'espace de travail qu'il affiche |
| `Super + Shift + Alt + Arrow` | Déplace l'espace de travail vers l'écran de ce côté, en conservant son numéro s'il est libre |
| `Ctrl + Alt + Tab` / `Ctrl + Alt + Shift + Tab` | Déplace le focus vers l'écran suivant ou précédent, quelle que soit la disposition |
| `Super + 1-0`, `Super + Tab`, `Super + Scroll Wheel` | Restent sur l'écran où vous êtes |

### Les espaces de travail sur chaque écran

Chaque écran a ses propres espaces de travail 1 à 10, donc `Super + 1` signifie toujours le premier espace de travail de l'écran où vous êtes.

Vous n'avez besoin de la suite que si vous écrivez des [règles d'espaces de travail](https://wiki.hypr.land/Configuring/Basics/Workspace-Rules/) Hyprland ou des règles de fenêtres pour un écran précis. En coulisses, Hyprland numérote toujours les espaces de travail sur l'ensemble des écrans : votre écran d'ordinateur portable (ou premier écran) reçoit 1–10, l'écran suivant 11–20, et ainsi de suite, et chaque écran conserve son bloc chaque fois que vous le branchez. Utilisez ces numéros dans vos règles, de sorte que l'espace de travail 12 est le deuxième espace de travail de votre deuxième écran. `~/.local/state/omarchy/monitors/workspaces` indique quel bloc possède chaque écran.

### Écrans Apple

Si vous utilisez un écran Apple, les touches clavier habituelles de luminosité fonctionnent aussi automatiquement quand vous êtes concentré dessus. Cela passe par le rétroéclairage noyau quand l'écran en expose un, et par la commande `asdcontrol` sinon.

Sur les machines Intel, connectez-vous aux écrans Apple avec un câble Thunderbolt ordinaire. Sur les autres machines sans Thunderbolt, vous devrez généralement utiliser un [câble DP + USB-A -> USB-C](https://www.amazon.com/dp/B0BNX7MS6N) pour que cela fonctionne. C'est aussi ce câble qui fait fonctionner de manière fiable les haut-parleurs et la webcam d'un Studio Display.

Si vous utilisez un écran Apple 6K XDR, vous risquez de voir un écran fantôme dans votre listing `hyprctl monitors`. Vous pouvez le désactiver avec quelque chose comme `hl.monitor({ output = "DP-2", disabled = true })` dans `~/.config/hypr/monitors.lua`.

### Quel écran acheter

Omarchy est à son meilleur sur un écran de classe retina capable de 2x. C'est ce qu'il vous faut pour obtenir ces belles polices de programmeur bien nettes, et c'est pour cela que presque tous les nouveaux ordinateurs portables haut de gamme avec des écrans haute résolution sont optimisés. Sur un bureau, cela signifie un 27" 5K [Apple Studio Display](https://www.apple.com/studio-display/)/[ProArt PA27JCV](https://www.asus.com/us/displays-desktops/monitors/proart/proart-display-5k-pa27jcv/)/[Samsung S9](https://www.samsung.com/us/computing/monitors/5k/27-viewfinity-s9-5k-monitor-with-thunderbolt-4-matte-display-and-smart-features-ls27c900panxza/)/[Kuycon G27P](https://kuycon.us/monitors/G27P/) ou un 32" 6K [Apple XDR](https://www.apple.com/pro-display-xdr/)/[ProArt PA32QCV](https://www.asus.com/displays-desktops/monitors/proart/proart-display-6k-pa32qcv/)/[Kuycon G32P](https://kuycon.us/monitors/G32P/).
