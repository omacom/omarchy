# Ajustements courants

Ce sont les petits changements que les gens apportent le plus souvent à l'apparence d'Omarchy. Pour savoir où se trouvent les fichiers de configuration et comment ils fonctionnent, consultez les [fichiers de configuration](44-dotfiles.md).

Il arrive qu'une mise à jour du système doive restaurer un fichier de configuration dans son état d'origine. Si cela se produit, vos changements ne sont pas perdus, mais placés dans un fichier `.bak.<timestamp>` à côté de l'original.

Si vous cassez quelque chose, vous pouvez restaurer un fichier de configuration individuel via _Mise à jour > Configuration_ dans le menu Omarchy (`Super + Space`). Si vous cassez _vraiment_ tout, consultez [réinitialiser aux valeurs par défaut](44-dotfiles.md#resetting-to-the-defaults).

### Afficher toutes les icônes de la zone de notification en permanence

Par défaut, les icônes de la zone de notification, comme Dropbox, 1Password ou Steam, sont cachées derrière la flèche d'extension de la zone de notification dans la barre supérieure, qui les révèle lorsque vous la survolez. Si vous souhaitez les garder visibles en permanence, cliquez avec le bouton droit sur la flèche d'extension pour ouvrir le gestionnaire des icônes de la zone de notification, puis épinglez les icônes que vous voulez garder visibles. Vous pouvez aussi masquer celles que vous ne voulez jamais voir.

### Coins de fenêtre arrondis

Le design par défaut d'Omarchy repose sur des coins carrés, mais si vous aimez adoucir un peu tout ça, choisissez _Apparence > Fenêtres > Coins de fenêtre > Coins arrondis_ dans le menu Omarchy, ou exécutez `omarchy hyprland corners rounded`. _Coins du thème_ revient à ce que le thème utilise.

Pour choisir votre propre rayon, restez sur _Coins du thème_ (`omarchy hyprland corners theme`), car Arrondi et Carré se chargent après votre configuration et la remplacent. Décommentez ensuite l'arrondi dans `~/.config/hypr/looknfeel.lua` :

```lua
hl.config({
  decoration = {
    -- Use round window corners.
    rounding = 8,
  },
})
```

### Supprimer les espaces entre les fenêtres

Sur les écrans d'ordinateurs portables, certaines personnes préfèrent ne gaspiller aucun pixel pour les espaces entre les fenêtres (ni même pour une barre supérieure, que vous pouvez désactiver avec `Super + Shift + Space`). Désactivez tous les espaces et toutes les bordures avec _Apparence > Fenêtres > Espaces entre les fenêtres désactivés_ dans le menu Omarchy, ou avec `Super + Shift + Backspace`. Ils restent désactivés jusqu'à ce que vous les réactiviez.

### Rendre les choses plus faciles à voir

Omarchy propose quelques réglages pour les moments où l'écran est difficile à lire ou trop chargé :

- **Zoomer sur tout l'écran.** `Super + Ctrl + Z` zoome à l'endroit où se trouve le pointeur, et la vue suit le pointeur lorsque vous le déplacez. Appuyez à nouveau pour zoomer davantage, et sur `Super + Ctrl + Alt + Z` pour revenir complètement en arrière.
- **Du texte plus grand partout.** Le panneau d'affichage dans la barre supérieure dispose d'un réglage de taille de texte qui met à l'échelle le texte dans les propres menus et panneaux d'Omarchy, dans les applications et dans les terminaux, sans agrandir tout le reste. `omarchy display text size 16` le fait depuis un terminal, et `omarchy display text size reset` revient en arrière.
- **Tout agrandir.** `Super + /` augmente la mise à l'échelle de l'affichage et `Super + Alt + /` la diminue. Consultez [moniteurs](34-monitors.md).
- **Aucune animation.** _Apparence > Animations désactivées_ dans le menu Omarchy désactive les animations, le flou et les ombres.
- **Fenêtres opaques.** _Apparence > Fenêtres > Opacité des fenêtres > Fenêtres opaques_ empêche quoi que ce soit de transparaître derrière ce que vous êtes en train de lire.
- **La dictée au lieu de taper.** Maintenez `Right Alt` et parlez. Consultez [dictée](15-text-extraction-dictation.md).

Omarchy n'est pas livré avec un lecteur d'écran, un clavier à l'écran ni des touches rémanentes.
