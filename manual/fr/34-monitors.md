# Moniteurs

Presque tout ce qui concerne vos écrans se règle au même endroit : le panneau d’affichage dans la barre supérieure, que vous ouvrez en cliquant sur l’icône d’affichage ou en appuyant sur `Super + Ctrl + D`. Il règle l’échelle, la luminosité, la résolution, le taux de rafraîchissement, la rotation et la position de chaque moniteur, ainsi que la taille du texte pour l’ensemble du bureau. Ce chapitre couvre le panneau, les raccourcis clavier qui l’accompagnent, et le fichier de configuration pour les quelques choses que le panneau ne permet pas de régler.

![Le panneau d’affichage avec un curseur de taille du texte, des boutons d’échelle de 1x à 4x, et une disposition de deux moniteurs](images/monitors-display-panel.webp)

### Mise à l’échelle

L’échelle détermine la taille à laquelle tout est dessiné. Omarchy laisse Hyprland choisir une échelle pour chaque moniteur, afin qu’un écran de plus faible densité ne soit pas forcé à 2x. Si ce choix ne vous convient pas, par exemple sur un 27" ou un 32" 4K, changez-le :

- Choisissez une échelle dans le panneau d’affichage (`Super + Ctrl + D`), ou
- Parcourez les principales (1x, 1.25x, 1.6x, 2x, 3x, 4x) avec `Super + /` pour augmenter et `Super + Alt + /` pour diminuer.

Dans les deux cas, le changement ne s’applique qu’au moniteur sur lequel vous êtes, de sorte qu’un écran d’ordinateur portable et un écran externe peuvent chacun avoir leur propre échelle.

Vos choix dans le panneau sont enregistrés par moniteur physique dans `~/.local/state/omarchy/monitors/settings`, ils survivent donc à un redémarrage et suivent le moniteur quel que soit le port ou la station d’accueil auquel il sera branché ensuite.

#### Quand certaines applications s’affichent trop grandes

Les applications GTK et X11 sont l’exception à la mise à l’échelle par moniteur. Elles partagent une seule échelle pour tous les écrans, définie par une variable d’environnement appelée `GDK_SCALE`, et elles sont d’abord dessinées pour un écran 2x jusqu’à ce que vous choisissiez une échelle dans le panneau d’affichage. Sur un écran 1080p ou 1440p, elles peuvent donc s’afficher trop grandes.

La solution consiste à choisir 1x pour ce moniteur dans le panneau, puis à quitter et rouvrir les applications trop grandes, car le changement ne touche que les applications lancées après. (Vous pouvez fermer toutes les fenêtres d’un coup avec `Ctrl + Alt + Del` !)

Une fois que vous avez choisi une échelle, `GDK_SCALE` suit le moniteur ayant l’échelle la plus faible, de sorte qu’avec deux écrans différents, ces applications s’affichent un peu petites sur le plus dense plutôt que trop grandes sur l’autre.

### Agrandir ou réduire le texte

La mise à l’échelle du moniteur change la taille de tout. Si tout ce que vous voulez, c’est un _texte_ plus grand ou plus petit, utilisez le curseur de taille du texte dans le panneau d’affichage, ou la commande qui se cache derrière :

```
omarchy display text size 14
```

Elle prend une taille en pixels entre 9 et 20, et fait bouger ensemble le shell Omarchy, les applications GTK et votre terminal, afin que tout le bureau reste proportionné. Lancez-la sans argument pour voir où vous en êtes, et `omarchy display text size reset` pour revenir à la valeur par défaut. Foot est le seul retardataire : il n’a aucun moyen de recharger sa configuration, les terminaux en cours gardent donc leur ancienne taille jusqu’à ce que vous en ouvriez un nouveau.

### Contrôler la luminosité

La luminosité du moniteur se contrôle avec les touches de fonction dédiées pour augmenter ou diminuer la luminosité. Maintenez `Shift` en les appuyant pour aller à la luminosité maximale ou minimale. Ces touches contrôlent l’écran sur lequel vous êtes, de sorte que les moniteurs externes qui parlent DDC/CI (le standard pour contrôler un moniteur via son câble) se règlent de la même façon que l’écran de l’ordinateur portable.

### Étendre et dupliquer les écrans d’un ordinateur portable

Quand vous connectez un écran externe à votre ordinateur portable, l’affichage est automatiquement étendu. Vous pouvez passer à la duplication à la place avec _Extend_ | _Mirror_ dans le panneau d’affichage, _Trigger > Hardware_ dans le menu Omarchy, ou `Super + Ctrl + Alt + Delete`. C’est particulièrement utile si cet écran externe est un projecteur, et que vous voulez montrer quelque chose tout en travaillant.

Quand vous êtes en mode étendu, fermer le capot de l’ordinateur portable éteint automatiquement l’écran interne, et ouvrir le capot le rallume. Vous pouvez aussi contrôler cela manuellement via _Trigger > Hardware_ dans le menu Omarchy ou `Super + Ctrl + Delete`.

Ce que fait la fermeture du capot dépend de l’alimentation et des écrans :

| Situation | Fermeture du capot |
| --- | --- |
| Branché sur secteur, écran externe connecté | L’ordinateur portable reste éveillé, même si l’écran externe se déconnecte brièvement |
| Branché sur secteur, aucun écran externe | L’ordinateur portable se verrouille, mais ne se met pas en veille |
| Sur batterie | L’ordinateur portable se met en suspension comme d’habitude |

### Disposer plusieurs écrans

Le panneau d’affichage dessine vos écrans là où ils se trouvent : faites glisser l’un contre le côté d’un autre pour le déplacer là, et la disposition est enregistrée avec les autres réglages de chaque moniteur.

Pour tout ce que le panneau ne couvre pas, ajoutez des entrées `hl.monitor` à `~/.config/hypr/monitors.lua`. Le fichier est livré avec des exemples commentés pour garder un moniteur éteint, des modes que le panneau ne propose pas, la couleur 10-bit, et le taux de rafraîchissement variable, et [la documentation Hyprland sur les moniteurs](https://wiki.hypr.land/Configuring/Basics/Monitors/) contient le reste. Vous pouvez aussi jeter un œil à [Hyprmon](https://github.com/erans/hyprmon/), si vous voulez un TUI pour vous aider à positionner plusieurs écrans.

Omarchy ne modifie jamais `monitors.lua`, et les choix faits dans le panneau ont priorité sur toute règle pour le même moniteur qui s’y trouve. Si vous préférez régler vos moniteurs entièrement dans ce fichier, ajoutez-y `omarchy_monitor_panel_settings = false`, et les changements du panneau ne dureront que jusqu’à ce que Hyprland se recharge.

### Passer d’un écran à l’autre

Les touches fléchées fonctionnent d’un moniteur à l’autre lorsqu’ils partagent un bord dans votre disposition. Les écrans qui ne se touchent qu’à un coin, ou entre lesquels il y a un espace, ne sont pas voisins, utilisez donc `Ctrl + Alt + Tab` pour passer de l’un à l’autre.

| Hotkey | D’un moniteur à l’autre |
| --- | --- |
| `Super + Arrow` | Déplace le focus vers le moniteur de ce côté une fois qu’il n’y a plus de fenêtre dans cette direction |
| `Super + Shift + Arrow` | Échange avec une fenêtre sur le moniteur de ce côté |
| `Super + Alt + Arrow` | Déplace la fenêtre dans un groupe sur le moniteur de ce côté |
| `Super + Shift + Ctrl + Arrow` | Déplace la fenêtre vers le moniteur de ce côté, sur l’espace de travail qu’il affiche |
| `Super + Shift + Alt + Arrow` | Déplace l’espace de travail vers le moniteur de ce côté, en conservant son numéro s’il est libre |
| `Ctrl + Alt + Tab` / `Ctrl + Alt + Shift + Tab` | Déplace le focus vers le moniteur suivant ou précédent, quelle que soit la disposition |
| `Super + 1-0`, `Super + Tab`, `Super + Scroll Wheel` | Restent sur le moniteur où vous êtes |

### Espaces de travail sur chaque moniteur

Chaque moniteur a ses propres espaces de travail 1 à 10, de sorte que `Super + 1` signifie toujours le premier espace de travail du moniteur sur lequel vous êtes.

Vous n’avez besoin du reste que si vous écrivez des [règles d’espace de travail](https://wiki.hypr.land/Configuring/Basics/Workspace-Rules/) Hyprland ou des règles de fenêtre pour un moniteur précis. En coulisses, Hyprland numérote toujours les espaces de travail sur l’ensemble des moniteurs : votre écran d’ordinateur portable (ou premier moniteur) reçoit 1–10, le moniteur suivant 11–20, et ainsi de suite, et chaque moniteur conserve son bloc chaque fois que vous le rebranchez. Utilisez ces numéros dans vos règles, de sorte que l’espace de travail 12 est le deuxième espace de travail de votre deuxième moniteur. `~/.local/state/omarchy/monitors/workspaces` liste le bloc que possède chaque moniteur.

### Écrans Apple

Si vous utilisez un écran Apple, les touches de luminosité habituelles du clavier fonctionnent aussi automatiquement quand vous êtes dessus. Cela se fait via la commande `asdcontrol`.

Sur les machines Intel, connectez-vous aux écrans Apple avec un câble Thunderbolt ordinaire. Sur les autres machines sans Thunderbolt, il faudra généralement utiliser un [câble DP + USB-A -> USB-C](https://www.amazon.com/dp/B0BNX7MS6N) pour que cela fonctionne. C’est aussi ce câble qui fait fonctionner de manière fiable les haut-parleurs et la webcam d’un Studio Display.

Si vous utilisez un écran Apple 6K XDR, vous pouvez voir un écran fantôme dans votre listing `hyprctl monitors`. Vous pouvez le désactiver avec quelque chose comme `hl.monitor({ output = "DP-2", disabled = true })` dans `~/.config/hypr/monitors.lua`.

### Quel moniteur acheter

Omarchy est à son meilleur sur un écran de classe retina capable de 2x. C’est ce qu’il vous faut pour obtenir ces belles polices de programmeur bien nettes, et c’est pour cela que presque tous les nouveaux ordinateurs portables haut de gamme dotés d’écrans haute résolution sont optimisés. Sur un ordinateur de bureau, cela signifie un 27" 5K [Apple Studio Display](https://www.apple.com/studio-display/)/[ProArt PA27JCV](https://www.asus.com/us/displays-desktops/monitors/proart/proart-display-5k-pa27jcv/)/[Samsung S9](https://www.samsung.com/us/computing/monitors/5k/27-viewfinity-s9-5k-monitor-with-thunderbolt-4-matte-display-and-smart-features-ls27c900panxza/)/[Kuycon G27P](https://kuycon.us/monitors/G27P/) ou un 32" 6K [Apple XDR](https://www.apple.com/pro-display-xdr/)/[ProArt PA32QCV](https://www.asus.com/displays-desktops/monitors/proart/proart-display-6k-pa32qcv/)/[Kuycon G32P](https://kuycon.us/monitors/G32P/).
