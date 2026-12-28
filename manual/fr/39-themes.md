# Thèmes

Un thème définit les couleurs et l'arrière-plan de tout le système en une seule fois. Omarchy est livré avec vingt-trois magnifiques thèmes. Vous pouvez choisir parmi eux via _Apparence > Thème > Choisir_ dans le menu Omarchy (`Super + Space`) ou accéder directement au sélecteur de thème à l'aide de `Super + Ctrl + T`.

Chaque thème habille le bureau, le terminal, Neovim, le Moniteur d'activité (btop), votre navigateur (Chrome, Chromium, Edge ou Brave), et l'ensemble de l'interface Omarchy : barre supérieure, menu, notifications, fenêtres contextuelles de volume et de luminosité, et écran de verrouillage. Pour Obsidian, vous devez sélectionner manuellement le thème Omarchy via _Apparence > Thèmes_ dans l'application.

Les thèmes disposent d'un ensemble d'images d'arrière-plan entre lesquelles vous pouvez choisir à l'aide de `Super + Ctrl + W`. Voir [arrière-plans](40-backgrounds.md) pour ajouter les vôtres.

Vous trouverez encore plus de thèmes sur [la page des thèmes supplémentaires](https://omarchy.org/themes/) ou même [créer votre propre thème](43-making-your-own-theme.md).

### Curseurs de souris

Ouvrez _Apparence > Curseurs > Choisir_ pour prévisualiser les ensembles dans vos couleurs actuelles. **Kite**, celui par défaut, a un pointeur plié et un anneau qui tourne. **Arcade** associe des bords en escalier et un sablier en pixels aux icônes Arcade. **Monolith** est le sobre : un coin sans queue, des bords droits et des angles vifs partout, et un anneau de blocs pour l'attente. Tous les trois suivent vos couleurs lorsque vous changez de thème. Choisissez **Adwaita** pour revenir au curseur standard.

Les thèmes de curseur que vous installez vous-même, depuis un paquet ou dans `~/.local/share/icons`, apparaissent dans le même sélecteur avec leur propre aperçu. Ils conservent leurs propres couleurs.

Vous pouvez aussi exécuter `omarchy cursors list`, `omarchy cursors current` et `omarchy cursors set Kite`. Installez un ensemble depuis un dépôt Git via _Apparence > Curseurs > Installer_ ou avec `omarchy cursors install <git-url>`. Pour en supprimer un, utilisez _Apparence > Curseurs > Supprimer_ ou `omarchy cursors remove <name>`. La suppression de l'ensemble actif ramène Kite.

Le pointeur du bureau change immédiatement. Si une fenêtre affiche encore le pointeur précédent, quittez et rouvrez l'application depuis le lanceur. Les applications Qt, Electron, XWayland et Flatpak peuvent conserver le curseur qu'elles ont chargé au démarrage. Un terminal que vous aviez déjà ouvert peut transmettre le choix précédent à ses processus enfants.

### Icônes d'applications

Les icônes du lanceur d'applications et du dock sont dessinées aux couleurs de votre thème, donc elles changent avec lui. Elles proviennent d'un ensemble d'icônes, que vous choisissez séparément du thème via _Apparence > Icônes > Choisir_, à partir d'aperçus de chaque ensemble, de la même façon que vous choisissez un thème :

- _Papercraft_ est celui par défaut : tout ce qui est installé, dessiné dans un seul style. Les applications connues par leur logo, comme Chrome, HEY ou YouTube, en gardent la forme et adoptent les couleurs du thème.
- _Arcade_ dessine les mêmes applications en pixel art 8-bit, comme le ferait une vieille console de jeu.
- _Original_ affiche chaque application avec l'icône que son créateur lui a donnée.

#### Installer et créer des ensembles d'icônes

Vous pouvez installer un ensemble d'icônes créé par quelqu'un d'autre avec _Apparence > Icônes > Installer_ (ou `omarchy icons install <git url>`), et le supprimer à nouveau via _Apparence > Icônes > Supprimer_. _Apparence > Icônes > Mettre à jour_ récupère la dernière version des ensembles que vous avez installés.

Pour créer le vôtre, placez vos icônes dans `~/.config/omarchy/icons/<name>/`, un fichier par application, nommé d'après la ligne `Icon=` du fichier `.desktop` de l'application (son entrée de lanceur) :

- Un fichier se terminant par `.svg` est affiché tel quel.
- Un fichier se terminant par `.svg.tpl` est dessiné aux couleurs du thème : écrivez `{{ icon_main }}`, `{{ icon_mark }}`, `{{ icon_paper }}`, `{{ icon_body }}`, `{{ icon_edge }}`, `{{ icon_ink }}`, `{{ icon_shadow }}`, `{{ icon_red }}` ou `{{ icon_orange }}` là où va une couleur.
- Ajoutez un `preview.png` pour afficher votre ensemble dans le sélecteur. Sans cela, Omarchy dessine un aperçu à partir de vos icônes.

L'ensemble par défaut dans `/usr/share/omarchy/icons/papercraft/` est un bon point de départ. Pour modifier une seule icône de l'ensemble par défaut, placez votre version dans `~/.config/omarchy/icons/papercraft/`.

### Démarrage et connexion

L'écran qui vous demande le mot de passe de votre disque au démarrage de l'ordinateur, et l'écran de connexion, suivent aussi le thème. À chaque changement de thème, ils adoptent son arrière-plan, ses couleurs de texte, d'accent et de rouge, et sa propre image à la place du logo Omarchy s'il en a une, donc il n'y a pas de design de déverrouillage séparé à choisir. Un thème peut aussi avoir une image pour l'écran d'extinction. Sur les Mac Apple Silicon, l'écran du mot de passe du disque conserve l'apparence par défaut d'Omarchy quel que soit le thème.

![L'écran du mot de passe du disque dans trois thèmes, chacun avec le logo Omarchy et le champ de mot de passe aux couleurs de ce thème](images/themes-login.webp)

### Les thèmes

 ![tokyo-night](../themes/tokyo-night/preview.png)
_Tokyo Night_

 ![catppuccin](../themes/catppuccin/preview.png)
_Catppuccin_

 ![lumon](../themes/lumon/preview.png)
_Lumon_

 ![ethereal](../themes/ethereal/preview.png)
_Ethereal_

 ![everforest](../themes/everforest/preview.png)
_Everforest_

 ![gruvbox](../themes/gruvbox/preview.png)
_Gruvbox_

 ![miasma](../themes/miasma/preview.png)
_Miasma_

 ![hackerman](../themes/hackerman/preview.png)
_Hackerman_

 ![jade-horse](../themes/jade-horse/preview.png)
_Jade Horse_

 ![kanagawa](../themes/kanagawa/preview.png)
_Kanagawa_

 ![nord](../themes/nord/preview.png)
_Nord_

 ![matte-black](../themes/matte-black/preview.png)
_Matte Black_

 ![vantablack](../themes/vantablack/preview.png)
_Vantablack_

 ![ristretto](../themes/ristretto/preview.png)
_Ristretto_

 ![afterglow](../themes/afterglow/preview.png)
_Afterglow_

 ![flexoki-light](../themes/flexoki-light/preview.png)
_Flexoki Light_

 ![rose-pine](../themes/rose-pine/preview.png)
_Rose Pine_

 ![catppuccin-latte](../themes/catppuccin-latte/preview.png)
_Catppuccin Latte_

 ![white](../themes/white/preview.png)
_White_

 ![last-horizon](../themes/last-horizon/preview.png)
_Last Horizon_

 ![lupine](../themes/lupine/preview.png)
_Lupine_

 ![solitude](../themes/solitude/preview.png)
_Solitude_

 ![starship](../themes/starship/preview.png)
_Starship_
