# Moniteurs

Omarchy donne le meilleur de lui-même sur un écran de classe retina capable de 2x. C’est ce qu’il vous faut pour obtenir ces belles polices de programmeur bien nettes. C’est pour cela que presque tous les nouveaux portables haut de gamme dotés d’écrans haute résolution sont optimisés. C’est ce que vous voudriez utiliser sur un 27" 5K [Apple Studio Display](https://www.apple.com/studio-display/)/[ProArt PA27JCV](https://www.asus.com/us/displays-desktops/monitors/proart/proart-display-5k-pa27jcv/)/[Samsung S9](https://www.samsung.com/us/computing/monitors/5k/27-viewfinity-s9-5k-monitor-with-thunderbolt-4-matte-display-and-smart-features-ls27c900panxza/)/[Kuycon G27P](https://kuycon.us/monitors/G27P/) ou un 32" 6K [Apple XDR](https://www.apple.com/pro-display-xdr/)/[ProArt PA32QCV](https://www.asus.com/displays-desktops/monitors/proart/proart-display-6k-pa32qcv/)/[Kuycon G32P](https://kuycon.us/monitors/G32P/).

Omarchy laisse Hyprland choisir une échelle pour chaque moniteur, de sorte qu’un écran à plus faible densité n’est pas forcé en 2x. Si ce choix ne vous convient pas, disons sur un 27" ou un 32" 4K, choisissez une échelle fractionnaire depuis le panneau d’affichage dans la barre du haut (`Super + Ctrl + D`), ou définissez la valeur par défaut pour tous les moniteurs en ouvrant `~/.config/hypr/monitors.lua` et en optant pour la recommandation adaptée à cette combinaison :

```lua
hl.monitor({ output = "", mode = "preferred", position = "auto", scale = 1.6 })
```

Les applications GTK et X11 font exception : elles sont d’abord dessinées pour un écran 2x jusqu’à ce que vous choisissiez une échelle dans le panneau d’affichage. Si vous utilisez un écran 1080p ou 1440p et qu’elles s’affichent en trop grand, choisissez 1x dans le panneau, ou définissez-le vous-même :

```lua
hl.monitor({ output = "", mode = "preferred", position = "auto", scale = 1 })
hl.env("GDK_SCALE", "1")
```

Les modifications apportées à `GDK_SCALE` s’appliquent aux applications lancées après le changement (et GTK ne prend en charge que les nombres entiers, donc gardez-le à l’entier le plus proche de l’échelle de votre moniteur). Veillez donc à quitter les fenêtres surdimensionnées que vous avez après le changement (ou fermez toutes les fenêtres avec `Ctrl + Alt + Del` !).

Vous pouvez aussi parcourir rapidement les principaux ratios de mise à l’échelle des moniteurs (1x, 1.25x, 1.6x, 2x, 3x, 4x) à l’aide de `Super + /` pour monter et de `Super + Alt + /` pour descendre, ou en choisir un depuis le panneau d’affichage dans la barre du haut. Ceux-ci ne modifient que le moniteur sur lequel vous êtes, de sorte que l’écran d’un portable et un écran externe peuvent chacun avoir leur propre échelle. Le panneau définit aussi la luminosité, la résolution, le taux de rafraîchissement et la rotation de chaque moniteur, et il comporte le curseur de taille de texte décrit ci-dessous. Vos choix sont enregistrés pour ce moniteur physique dans `~/.local/state/omarchy/monitors/settings`, de sorte qu’ils persistent après un redémarrage et suivent le moniteur sur le port ou la station d’accueil où il sera branché ensuite. Ils ont priorité sur toute règle concernant le même moniteur dans `~/.config/hypr/monitors.lua`, qu’Omarchy ne modifie jamais. Si vous préférez configurer vos moniteurs entièrement dans ce fichier, ajoutez-y `omarchy_monitor_panel_settings = false`, et les modifications du panneau ne dureront que jusqu’au prochain rechargement de Hyprland. Comme `GDK_SCALE` est une valeur unique pour tous les écrans, une échelle choisie la définit à partir du moniteur ayant l’échelle la plus basse, de sorte que les applications X11 s’affichent un peu petites sur l’écran le plus dense plutôt que surdimensionnées sur l’autre.

### Agrandir ou réduire le texte

La mise à l’échelle du moniteur modifie la taille de tout. Si tout ce que vous voulez, c’est un _texte_ plus grand ou plus petit, il y a un seul réglage pour cela :

```
omarchy display text size 14
```

Elle prend une taille en pixels entre 9 et 20, et fait évoluer ensemble le shell Omarchy, les applications GTK et votre terminal, de sorte que l’ensemble du bureau reste proportionné. Exécutez-la sans argument pour voir où vous en êtes, et `omarchy display text size reset` pour revenir à la valeur par défaut. Foot est le seul retardataire : il n’a aucun moyen de recharger sa configuration, donc les terminaux en cours d’exécution conservent leur ancienne taille jusqu’à ce que vous en ouvriez un nouveau.

### Étendre et dupliquer les écrans de portable

Lorsque vous connectez un écran externe à votre portable, l’affichage est automatiquement étendu. Mais vous pouvez passer en duplication à la place avec _Extend_ | _Mirror_ dans le panneau d’affichage dans la barre du haut, _Trigger > Hardware_ dans le menu Omarchy, ou `Super + Ctrl + Alt + Delete`. C’est particulièrement utile si cet écran externe est un projecteur, et que vous voulez montrer quelque chose tout en travaillant.

Lorsque vous êtes en mode extension, fermer le capot du portable éteint automatiquement l’écran interne. Ouvrir le capot le rallume. Vous pouvez aussi contrôler cela manuellement via _Trigger > Hardware_ dans le menu Omarchy ou `Super + Ctrl + Delete`.

Tant que le portable est branché, fermer le capot ne le met jamais en veille, donc un portable sur station d’accueil reste éveillé même si l’écran externe se déconnecte brièvement. Sans écran externe connecté, fermer le capot sur secteur le verrouille simplement. Sur batterie, fermer le capot le met en veille comme d’habitude.

### Disposer plusieurs écrans

Hyprland fonctionne très bien avec plusieurs écrans. Le panneau d’affichage dans la barre du haut les dessine là où ils se trouvent : faites-en glisser un contre le côté d’un autre pour l’y déplacer, et la disposition est enregistrée avec les autres réglages de chaque moniteur. Pour tout ce que le panneau ne couvre pas, lisez-en plus sur la façon de les disposer dans [la documentation Hyprland sur les moniteurs](https://wiki.hypr.land/Configuring/Basics/Monitors/). Dans Omarchy, cela se place dans `~/.config/hypr/monitors.lua` sous forme d’entrées `hl.monitor` — le fichier est livré avec des exemples commentés pour garder un moniteur éteint, des modes que le panneau ne propose pas, la couleur 10 bits et le taux de rafraîchissement variable.

Chaque moniteur dispose de ses propres espaces de travail 1 à 10, donc `Super + 1` désigne toujours le premier espace de travail du moniteur sur lequel vous vous trouvez. En coulisses, Hyprland numérote quand même les espaces de travail sur l’ensemble des moniteurs : l’écran de votre portable (ou le premier moniteur) reçoit 1–10, le moniteur suivant 11–20, et ainsi de suite, et chaque moniteur conserve son bloc chaque fois que vous le branchez. Utilisez ces numéros si vous écrivez des [règles d’espace de travail](https://wiki.hypr.land/Configuring/Basics/Workspace-Rules/) ou des règles de fenêtre pour un moniteur précis, de sorte que l’espace de travail 12 est le deuxième espace de travail de votre deuxième moniteur. `~/.local/state/omarchy/monitors/workspaces` indique quel bloc possède chaque moniteur.

Les touches fléchées fonctionnent entre les moniteurs qui partagent un bord dans votre disposition. Les écrans qui ne se touchent qu’à un coin, ou entre lesquels il y a un écart, ne sont pas voisins, donc utilisez `Ctrl + Alt + Tab` pour passer de l’un à l’autre.

| Raccourci clavier | D’un moniteur à l’autre |
| --- | --- |
| `Super + Arrow` | Déplace le focus vers le moniteur de ce côté une fois qu’il n’y a plus de fenêtre dans cette direction |
| `Super + Shift + Arrow` | Échange avec une fenêtre sur le moniteur de ce côté |
| `Super + Alt + Arrow` | Déplace la fenêtre dans un groupe sur le moniteur de ce côté |
| `Super + Shift + Ctrl + Arrow` | Déplace la fenêtre vers le moniteur de ce côté, sur l’espace de travail qu’il affiche |
| `Super + Shift + Alt + Arrow` | Déplace l’espace de travail vers le moniteur de ce côté, en conservant son numéro s’il est libre |
| `Ctrl + Alt + Tab` / `Ctrl + Alt + Shift + Tab` | Déplace le focus vers le moniteur suivant ou précédent, quelle que soit la disposition |
| `Super + 1-0`, `Super + Tab`, `Super + Scroll Wheel` | Restent sur le moniteur où vous vous trouvez |

Vous pouvez aussi jeter un œil à [Hyprmon](https://github.com/erans/hyprmon/), si vous voulez un TUI pour vous aider à positionner plusieurs écrans.

### Contrôler la luminosité

La luminosité du moniteur se contrôle avec les touches de fonction dédiées pour augmenter/diminuer la luminosité. Si vous maintenez shift enfoncée tout en appuyant sur ces touches, vous irez à la luminosité maximale ou minimale. Les touches contrôlent l’écran sur lequel vous êtes, donc les moniteurs externes qui parlent DDC/CI se règlent de la même façon que l’écran du portable.

### Écrans Apple

Si vous utilisez un écran Apple, les touches de luminosité habituelles du clavier fonctionneront aussi automatiquement, si vous êtes sur l’écran Apple. Cela se fait via la commande `asdcontrol`.

Notez que si vous utilisez un écran Apple 6K XDR, vous pouvez voir un écran fantôme dans la liste de `hyprctl monitors`. Vous pouvez le désactiver avec quelque chose comme `hl.monitor({ output = "DP-2", disabled = true })` dans `~/.config/hypr/monitors.lua`.

Sur les machines Intel, vous devriez connecter les écrans Apple à l’aide d’un câble Thunderbolt ordinaire. Sur les autres machines sans Thunderbolt, vous devrez généralement utiliser un [câble DP + USB-A -> USB-C](https://www.amazon.com/dp/B0BNX7MS6N) pour que cela fonctionne.
