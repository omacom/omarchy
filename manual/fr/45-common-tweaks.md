# Ajustements courants

Ce sont les petits changements que les gens apportent le plus souvent à l'apparence d'Omarchy. Pour savoir où se trouvent les fichiers de configuration et comment ils fonctionnent, consultez [fichiers de configuration](44-dotfiles.md).

Il arrive qu'une mise à jour du système doive restaurer un fichier de configuration dans son état d'origine. Si cela se produit, vos modifications ne sont pas perdues, mais placées dans un fichier `.bak.<timestamp>` à côté de l'original.

Si vous faites une bêtise, vous pouvez restaurer un fichier de configuration individuel via _Update > Config_ dans le menu Omarchy (`Super + Space`). Si vous avez _vraiment_ tout cassé, consultez [réinitialisation aux valeurs par défaut](44-dotfiles.md#resetting-to-the-defaults).

### Afficher toutes les icônes de la zone de notification en permanence

Par défaut, les icônes de la zone de notification, comme Dropbox, 1Password ou Steam, sont masquées derrière la flèche d'extension de la zone de notification dans la barre supérieure, qui les révèle lorsque vous la survolez. Si vous souhaitez qu'elles restent visibles en permanence, cliquez avec le bouton droit sur la flèche d'extension pour ouvrir le gestionnaire d'icônes de la zone de notification, puis épinglez les icônes que vous voulez garder visibles. Vous pouvez aussi masquer celles que vous ne voulez jamais voir.

### Coins de fenêtre arrondis

Le design par défaut d'Omarchy utilise des coins carrés, mais si vous préférez adoucir un peu l'ensemble, choisissez _Appearance > Windows > Corners > Rounded_ dans le menu Omarchy, ou exécutez `omarchy hyprland corners rounded`. _Theme_ revient à ce qu'utilise le thème.

Pour choisir votre propre rayon, restez sur _Theme_ (`omarchy hyprland corners theme`), car Rounded et Sharp se chargent après votre configuration et la remplacent. Décommentez ensuite l'arrondi dans `~/.config/hypr/looknfeel.lua` :

```lua
hl.config({
  decoration = {
    -- Use round window corners.
    rounding = 8,
  },
})
```

### Supprimer les espaces entre les fenêtres

Sur les écrans d'ordinateurs portables, certaines personnes préfèrent ne gaspiller aucun pixel pour les espaces entre les fenêtres (ni même pour une barre supérieure, que vous pouvez désactiver avec `Super + Shift + Space`). Désactivez tous les espaces et toutes les bordures avec _Appearance > Windows > Gaps Off_ dans le menu Omarchy, ou `Super + Shift + Backspace`. Ils restent désactivés jusqu'à ce que vous les réactiviez.

### Rendre les choses plus faciles à voir

Omarchy propose quelques réglages pour les moments où l'écran est difficile à lire ou trop chargé :

- **Zoomer sur tout l'écran.** `Super + Ctrl + Z` zoome à l'endroit où se trouve le pointeur, et la vue suit le pointeur lorsque vous le déplacez. Appuyez à nouveau pour zoomer davantage, et `Super + Ctrl + Alt + Z` pour revenir complètement en arrière.
- **Un texte plus grand partout.** Le panneau d'affichage dans la barre supérieure dispose d'un réglage de taille de texte qui met à l'échelle le texte dans les menus et panneaux propres à Omarchy, dans les applications et dans les terminaux, sans agrandir tout le reste. `omarchy display text size 16` le fait depuis un terminal, et `omarchy display text size reset` permet de revenir en arrière.
- **Tout agrandir.** `Super + /` augmente la mise à l'échelle de l'affichage par paliers et `Super + Alt + /` la réduit par paliers. Consultez [moniteurs](34-monitors.md).
- **Aucun mouvement.** _Appearance > Animations Off_ dans le menu Omarchy désactive les animations, le flou et les ombres.
- **Fenêtres opaques.** _Appearance > Windows > Opacity > Opaque_ empêche quoi que ce soit de se voir à travers ce que vous êtes en train de lire.
- **La dictée au lieu de la saisie.** Maintenez `Right Alt` enfoncé et parlez. Consultez [dictée](15-text-extraction-dictation.md).

Omarchy n'est pas livré avec un lecteur d'écran, un clavier visuel ou des touches rémanentes.
