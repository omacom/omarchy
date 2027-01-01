# Ajustements courants

Voici les petits changements que les gens apportent le plus souvent à Omarchy. Pour savoir où se trouvent les fichiers de configuration et comment ils fonctionnent, consultez [fichiers de configuration](44-dotfiles.md).

Il arrive qu'une mise à jour du système doive restaurer une configuration dans son état d'origine. Dans ce cas, vos changements ne sont pas perdus, mais placés dans un fichier `.bak.<timestamp>` à côté de l'original.

Si vous cassez quelque chose, vous pouvez restaurer une configuration particulière via _Mise à jour > Configuration_ dans le menu Omarchy (`Super + Space`). Si vous cassez _vraiment_ tout, consultez [réinitialisation aux valeurs par défaut](44-dotfiles.md#resetting-to-the-defaults).

### Afficher toutes les icônes de la zone de notification en permanence

Par défaut, les icônes de la zone de notification, comme Dropbox, 1Password ou Steam, sont masquées derrière la flèche d'extension de la zone de notification dans la barre supérieure, qui les révèle quand vous la survolez. Si vous voulez qu'elles restent visibles en permanence, cliquez avec le bouton droit sur la flèche d'extension pour ouvrir le gestionnaire d'icônes de la zone de notification, puis épinglez les icônes que vous voulez garder visibles. Vous pouvez aussi masquer celles que vous ne voulez jamais voir.

### Coins de fenêtre arrondis

Le design par défaut d'Omarchy repose sur des coins carrés, mais si vous voulez adoucir un peu tout ça, choisissez _Apparence > Fenêtres > Coins > Arrondis_ dans le menu Omarchy, ou exécutez `omarchy hyprland corners rounded`. _Thème_ revient à ce que le thème utilise.

Pour choisir votre propre rayon, restez sur _Thème_ (`omarchy hyprland corners theme`), car Arrondis et Nets se chargent après votre configuration et la remplacent. Décommentez ensuite l'arrondi dans `~/.config/hypr/looknfeel.lua` :

```lua
hl.config({
  decoration = {
    -- Use round window corners.
    rounding = 8,
  },
})
```

### Supprimer les espaces entre les fenêtres

Sur les écrans d'ordinateurs portables, certaines personnes préfèrent ne gaspiller aucun pixel pour les espaces entre les fenêtres (ni même pour une barre supérieure, que vous pouvez désactiver avec `Super + Shift + Space`). Désactivez tous les espaces et toutes les bordures avec _Apparence > Fenêtres > Espaces désactivés_ dans le menu Omarchy, ou avec `Super + Shift + Backspace`. Ils restent désactivés jusqu'à ce que vous les réactiviez.

### Rendre les choses plus faciles à voir

Omarchy propose quelques réglages pour les moments où l'écran est difficile à lire ou trop chargé :

- **Zoomer sur tout l'écran.** `Super + Ctrl + Z` zoome à l'endroit où se trouve le pointeur, et la vue suit le pointeur quand vous le déplacez. Appuyez à nouveau pour zoomer davantage, et sur `Super + Ctrl + Alt + Z` pour revenir complètement en arrière.
- **Du texte plus grand partout.** Le panneau d'affichage dans la barre supérieure propose un réglage de taille de texte qui met à l'échelle le texte dans les menus et panneaux d'Omarchy, dans les applications et dans les terminaux, sans agrandir tout le reste. `omarchy display text size 16` le fait depuis un terminal, et `omarchy display text size reset` revient en arrière.
- **Tout agrandir.** `Super + /` augmente la mise à l'échelle de l'affichage par paliers et `Super + Alt + /` la diminue. Consultez [écrans](34-monitors.md).
- **Aucun mouvement.** _Apparence > Animations désactivées_ dans le menu Omarchy désactive les animations, le flou et les ombres.
- **Fenêtres opaques.** _Apparence > Fenêtres > Opacité > Opaque_ empêche quoi que ce soit de transparaître derrière ce que vous lisez.
- **Dicter au lieu de taper.** Maintenez `Right Alt` et parlez. Consultez [dictée](15-text-extraction-dictation.md).

Omarchy n'est pas livré avec un lecteur d'écran, un clavier à l'écran ni de touches rémanentes.

### Langue et région

Omarchy parle 50 langues, le même ensemble que omarchy.org, et l'anglais est la langue par défaut. Pour en changer, ouvrez le menu Omarchy et allez dans _Configuration > Région > Langue_, ou exécutez `omarchy language <code>` dans un terminal (`omarchy language list` affiche les codes). Le menu, le bureau et les notifications d'Omarchy changent de langue immédiatement, et chaque application que vous ouvrez ensuite fait de même. Les applications déjà ouvertes changent une fois que vous les redémarrez.

![Le menu Omarchy basculant entre l'anglais, le catalan, le grec, le polonais et le cinghalais](images/language-menu.webp)

Pour garder la langue mais écrire les dates, les heures, les nombres, la monnaie, les unités et les formats de papier comme le fait une autre région (de l'anglais avec des dates européennes et une horloge sur 24 heures, par exemple), choisissez une région sous _Configuration > Région > Formats_, où chaque choix affiche un exemple, ou exécutez `omarchy region formats <code>` (`omarchy region formats list` affiche les codes). _Identique à la langue_ revient aux formats propres à la langue. Comme pour un changement de langue, cela s'applique aux applications que vous ouvrez ensuite.

Omarchy existe en deux éditions. L'édition China comprend les miroirs chinois d'Omarchy (les serveurs depuis lesquels les mises à jour sont téléchargées) et des applications qui fonctionnent en Chine continentale à la place de celles qui sont bloquées, avec leurs raccourcis clavier. L'édition Global correspond à tout le reste. Le programme d'installation choisit l'édition China à partir d'un fuseau horaire de Chine continentale.

Pour en changer, choisissez _China_ ou _Global_ sous _Configuration > Région > Édition_, ou exécutez `omarchy region set cn` ou `omarchy region set global`. Cela ajoute immédiatement les applications et les raccourcis clavier de l'édition et met le système à jour depuis ses miroirs ; les outils de développement tels que npm, pip et Go suivent après votre prochain redémarrage.
