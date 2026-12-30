# Moniteurs

Presque tout ce qui concerne vos écrans se règle au même endroit : le panneau d'affichage dans la barre supérieure, que vous ouvrez en cliquant sur l'icône d'affichage ou en appuyant sur `Super + Ctrl + D`. Il définit pour chaque moniteur l'échelle, la luminosité, la résolution, le taux de rafraîchissement, la rotation et la position, ainsi que la taille du texte pour l'ensemble du bureau. Ce chapitre couvre le panneau, les raccourcis clavier qui l'accompagnent et le fichier de configuration pour les quelques choses que le panneau ne couvre pas.

![Le panneau d'affichage avec un curseur de taille de texte, des boutons d'échelle de 1x à 4x et une disposition de deux moniteurs](images/monitors-display-panel.webp)

### Mise à l'échelle

L'échelle, c'est la taille à laquelle tout est dessiné. Omarchy laisse Hyprland choisir une échelle pour chaque moniteur, de sorte qu'un écran à plus faible densité n'est pas forcé en 2x. Si le choix ne vous convient pas, par exemple sur un 27" ou un 32" 4K, changez-le :

- Choisissez une échelle dans le panneau d'affichage (`Super + Ctrl + D`), ou
- Parcourez les principales (1x, 1.25x, 1.5x, 2x, 3x, 4x) avec `Super + /` pour monter et `Super + Alt + /` pour descendre.

Dans les deux cas, le changement ne s'applique qu'au moniteur sur lequel vous êtes focalisé, de sorte que l'écran d'un portable et un écran externe peuvent chacun avoir leur propre échelle.

Vos choix dans le panneau sont enregistrés par moniteur physique dans `~/.local/state/omarchy/monitors/settings`, de sorte qu'ils persistent après un redémarrage et suivent le moniteur vers le port ou la station d'accueil où il sera branché ensuite.

#### Quand certaines applications sortent surdimensionnées

Les applications GTK et X11 partagent une seule échelle pour tous les écrans. Omarchy définit `GDK_SCALE` à partir de l'échelle la plus basse parmi les moniteurs connectés, arrondie à un nombre entier, et ce avant même que vous ouvriez le panneau d'affichage. Sur deux écrans différents, ces applications peuvent paraître un peu petites sur le plus dense.

Si l'échelle automatique ne convient pas à votre écran, choisissez une échelle dans le panneau et redémarrez les applications qui semblent fausses. Si les applications ouvertes depuis le lanceur utilisent toujours l'ancienne échelle, déconnectez-vous puis reconnectez-vous. Vous pouvez aussi définir `GDK_SCALE` avec une ligne comme `hl.env("GDK_SCALE", "1")` dans `~/.config/hypr/monitors.lua`. Une échelle enregistrée dans le panneau pour un moniteur connecté a la priorité.

### Agrandir ou réduire le texte

La mise à l'échelle du moniteur change la taille de tout. Si tout ce que vous voulez, c'est un _texte_ plus grand ou plus petit, utilisez le curseur de taille de texte dans le panneau d'affichage, ou la commande qui se trouve derrière :

```
omarchy display text size 14
```

Elle prend une taille en pixels entre 9 et 20, et fait bouger ensemble le shell Omarchy, les applications GTK et votre terminal, de sorte que l'ensemble du bureau reste proportionné. Lancez-la sans argument pour voir où vous en êtes, et `omarchy display text size reset` pour revenir à la valeur par défaut. Foot est le seul retardataire : il n'a aucun moyen de recharger sa configuration, donc les terminaux en cours d'exécution gardent leur ancienne taille jusqu'à ce que vous en ouvriez un nouveau.

### Contrôler la luminosité

La luminosité du moniteur se contrôle avec les touches de fonction dédiées pour augmenter et diminuer la luminosité. Maintenez `Shift` en les pressant pour aller à la luminosité maximale ou minimale. Les touches contrôlent l'écran sur lequel vous êtes focalisé, de sorte que les moniteurs externes se règlent de la même façon que l'écran du portable, soit via un rétroéclairage noyau que le moniteur expose, soit via DDC/CI (la norme pour contrôler un moniteur via son câble).

### Étendre et dupliquer les écrans de portable

Quand vous connectez un écran externe à votre portable, l'affichage est automatiquement étendu. Vous pouvez passer en mode miroir à la place avec _Extend_ | _Mirror_ dans le panneau d'affichage, _Trigger > Hardware_ dans le menu Omarchy, ou `Super + Ctrl + Alt + Delete`. C'est particulièrement utile si cet écran externe est un vidéoprojecteur et que vous voulez montrer quelque chose tout en travaillant.

Quand vous êtes en mode étendu, fermer le capot du portable éteint automatiquement l'écran interne, et l'ouvrir le rallume. Vous pouvez aussi contrôler cela manuellement via _Trigger > Hardware_ dans le menu Omarchy ou `Super + Ctrl + Delete`.

Ce que fait la fermeture du capot dépend de l'alimentation et des écrans :

| Situation | Fermeture du capot |
| --- | --- |
| Branché, écran externe connecté | Le portable reste éveillé, même si l'écran externe se déconnecte brièvement |
| Branché, aucun écran externe | Le portable se verrouille, mais ne se met pas en veille |
| Sur batterie | Le portable se met en suspension comme d'habitude |

### Disposer plusieurs écrans

Le panneau d'affichage dessine vos écrans là où ils se trouvent : faites glisser l'un contre le côté d'un autre pour le déplacer là, et la disposition est enregistrée avec les autres réglages de chaque moniteur.

Pour tout ce que le panneau ne couvre pas, ajoutez des entrées `hl.monitor` à `~/.config/hypr/monitors.lua`. Le fichier est livré avec des exemples commentés pour garder un moniteur éteint, des modes que le panneau ne propose pas, la couleur 10 bits et le taux de rafraîchissement variable, et [la documentation Hyprland sur les moniteurs](https://wiki.hypr.land/Configuring/Basics/Monitors/) contient le reste. Vous pouvez aussi jeter un œil à [Hyprmon](https://github.com/erans/hyprmon/), si vous voulez un TUI pour vous aider à positionner plusieurs écrans.

Omarchy ne modifie jamais `monitors.lua`, et les choix faits dans le panneau ont la priorité sur toute règle pour le même moniteur dans ce fichier. Si vous préférez régler vos moniteurs entièrement dans ce fichier, ajoutez-y `omarchy_monitor_panel_settings = false`, et les changements du panneau ne dureront que jusqu'au rechargement de Hyprland.

### Passer d'un écran à l'autre

Les touches fléchées fonctionnent entre les moniteurs qui partagent un bord dans votre disposition. Les écrans qui ne se touchent qu'à un coin, ou qui ont un espace entre eux, ne sont pas voisins, donc utilisez `Ctrl + Alt + Tab` pour passer de l'un à l'autre.

| Raccourci clavier | Entre les moniteurs |
| --- | --- |
| `Super + Arrow` | Déplace le focus vers le moniteur de ce côté une fois qu'il n'y a plus de fenêtre dans cette direction |
| `Super + Shift + Arrow` | Échange avec une fenêtre sur le moniteur de ce côté |
| `Super + Alt + Arrow` | Déplace la fenêtre dans un groupe sur le moniteur de ce côté |
| `Super + Shift + Ctrl + Arrow` | Déplace la fenêtre vers le moniteur de ce côté, sur l'espace de travail qu'il affiche |
| `Super + Shift + Alt + Arrow` | Déplace l'espace de travail vers le moniteur de ce côté, en gardant son numéro s'il est libre |
| `Ctrl + Alt + Tab` / `Ctrl + Alt + Shift + Tab` | Déplace le focus vers le moniteur suivant ou précédent, quelle que soit la disposition |
| `Super + 1-0`, `Super + Tab`, `Super + Scroll Wheel` | Restent sur le moniteur où vous êtes |

### Les espaces de travail sur chaque moniteur

Chaque moniteur a ses propres espaces de travail 1 à 10, de sorte que `Super + 1` signifie toujours le premier espace de travail du moniteur où vous êtes.

Vous n'avez besoin du reste que si vous écrivez des [règles d'espaces de travail](https://wiki.hypr.land/Configuring/Basics/Workspace-Rules/) Hyprland ou des règles de fenêtres pour un moniteur précis. En coulisses, Hyprland numérote toujours les espaces de travail sur l'ensemble des moniteurs : l'écran de votre portable (ou le premier moniteur) reçoit 1–10, le moniteur suivant 11–20, et ainsi de suite, et chaque moniteur garde son bloc à chaque fois que vous le branchez. Utilisez ces numéros dans vos règles, de sorte que l'espace de travail 12 est le deuxième espace de travail de votre deuxième moniteur. `~/.local/state/omarchy/monitors/workspaces` indique quel bloc possède chaque moniteur.

### Écrans Apple

Si vous utilisez un écran Apple, les touches de luminosité habituelles du clavier fonctionnent aussi automatiquement quand vous êtes focalisé dessus. Cela passe par le rétroéclairage noyau quand l'écran en expose un, et par la commande `asdcontrol` dans le cas contraire.

Sur les machines Intel, connectez-vous aux écrans Apple avec un câble Thunderbolt ordinaire. Sur les autres machines sans Thunderbolt, vous devrez généralement utiliser un [câble DP + USB-A -> USB-C](https://www.amazon.com/dp/B0BNX7MS6N) pour que cela fonctionne. C'est aussi ce câble qui fait fonctionner de façon fiable les haut-parleurs et la webcam d'un Studio Display.

Si vous utilisez un écran Apple 6K XDR, vous pouvez voir un écran fantôme dans la liste de `hyprctl monitors`. Vous pouvez le désactiver avec quelque chose comme `hl.monitor({ output = "DP-2", disabled = true })` dans `~/.config/hypr/monitors.lua`.

### Quel moniteur acheter

Omarchy donne le meilleur de lui-même sur un écran de classe retina capable de 2x. C'est ce qu'il vous faut pour obtenir ces belles polices de programmeur bien nettes, et c'est pour cela que presque tous les nouveaux portables premium avec écrans haute résolution sont optimisés. Sur un ordinateur de bureau, cela signifie un 27" 5K [Apple Studio Display](https://www.apple.com/studio-display/)/[ProArt PA27JCV](https://www.asus.com/us/displays-desktops/monitors/proart/proart-display-5k-pa27jcv/)/[Samsung S9](https://www.samsung.com/us/computing/monitors/5k/27-viewfinity-s9-5k-monitor-with-thunderbolt-4-matte-display-and-smart-features-ls27c900panxza/)/[Kuycon G27P](https://kuycon.us/monitors/G27P/) ou un 32" 6K [Apple XDR](https://www.apple.com/pro-display-xdr/)/[ProArt PA32QCV](https://www.asus.com/displays-desktops/monitors/proart/proart-display-6k-pa32qcv/)/[Kuycon G32P](https://kuycon.us/monitors/G32P/).
