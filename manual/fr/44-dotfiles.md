# Fichiers de configuration (Dotfiles)

Presque tout dans Omarchy se règle dans des fichiers texte brut, et modifier votre installation revient à en éditer un. Sous Linux, on les appelle dotfiles, parce qu'ils vivent dans des dossiers cachés dont le nom commence par un point. Il y a deux endroits à connaître :

- `~/.config` contient vos fichiers, pour vos modifications. Les mises à jour les laissent tranquilles, sauf dans le rare cas où une mise à jour doit restaurer une configuration à son état d'origine, et alors votre version est conservée à côté sous forme de fichier `.bak.<timestamp>`.
- `/usr/share/omarchy` contient les paramètres par défaut d'Omarchy. Ne les modifiez pas : ils appartiennent au paquet Omarchy, donc vos modifications seront simplement écrasées à la prochaine mise à jour. Pour changer une valeur par défaut, remplacez sa valeur dans `~/.config` à la place.

Le moyen le plus simple d'y entrer est le menu Omarchy (`Super + Space`) : _Setup > Keyboard > Keybindings_, _Setup > Hardware > Input_ et _Setup > Config > [file]_ ouvrent les configurations clés dans votre éditeur (Plain sur les nouvelles installations, Neovim sur les machines installées avant la 4.6 ; changez-le sous _Setup > Defaults > Editor_). Quand vous modifiez un fichier de cette façon, tout ce qui doit redémarrer est redémarré pour vous quand vous fermez l'éditeur.

### Les fichiers clés

| Fichier                  | Rôle              |
| ----------------------- | --------------------- |
| `~/.config/hypr/hyprland.lua` | La configuration principale de Hyprland. Charge les paramètres par défaut d'Omarchy ainsi que vos fichiers de remplacement ci-dessous. [En savoir plus sur les configurations Hyprland](https://wiki.hypr.land/Configuring/).  |
| `~/.config/hypr/bindings.lua` | Vos propres raccourcis clavier et vos remplacements des valeurs par défaut. |
| `~/.config/hypr/monitors.lua` | Les réglages d'écran que le panneau des écrans ne couvre pas, comme la rotation, les modes supplémentaires, ou le fait de garder un écran éteint. |
| `~/.config/hypr/input.lua` | Contrôle la disposition de votre clavier, votre souris et les réglages de votre pavé tactile. |
| `~/.config/hypr/looknfeel.lua` | Contrôle les espacements, les bordures, les animations et le reste de l'apparence. |
| `~/.config/hypr/autostart.lua` | Contrôle les processus supplémentaires lancés avec la session. |
| `~/.config/omarchy/shell.json` | Contrôle le shell Omarchy : position de la barre, disposition et widgets, plus l'économiseur d'écran, le verrouillage et les délais d'inactivité. |
| `~/.config/foot/foot.ini` | Contrôle votre terminal (foot est le terminal par défaut). |
| `~/.XCompose` | Définit vos emoji à accès rapide et la saisie semi-automatique de nom/e-mail. Pensez à exécuter `omarchy restart xcompose` après avoir fait des modifications. |

Si vous finissez par faire beaucoup de modifications pour peaufiner votre propre installation, c'est une bonne idée de sauvegarder tous ces dotfiles. [Stow est un excellent moyen de le faire](https://www.youtube.com/watch?v=NoFiYOqnC4o).

### Réinitialiser aux valeurs par défaut

Si vous mettez le bazar dans votre configuration, il y a trois niveaux d'annulation, du plus doux au plus radical :

| Quoi | Comment | Ce que ça fait |
| --- | --- | --- |
| Une configuration | _Update > Config_ dans le menu Omarchy | Réinitialise la configuration que vous choisissez à la valeur par défaut d'Omarchy |
| Toutes les configurations | `omarchy reinstall configs` | Réinitialise chaque configuration à sa valeur par défaut |
| Configurations et paquets | `omarchy reinstall` | Réinstalle tous les paquets Omarchy par défaut, vous place sur le canal stable (edge sur Apple Silicon), rétrograde les paquets trop récents, et réinitialise tous les fichiers de configuration |

Les trois écrasent vos propres modifications sur les configurations qu'ils réinitialisent, donc copiez d'abord tout ce que vous voulez garder.

Si le problème vient d'une mise à jour plutôt que de vos propres modifications, [revenez à un instantané](48-system-snapshots.md) à la place.

### Changer un raccourci clavier

Vous pouvez changer presque toutes les valeurs par défaut depuis `~/.config`, comme les raccourcis clavier par défaut. Modifiez `~/.config/hypr/bindings.lua` pour, disons, remplacer [Obsidian](https://obsidian.md/) par [Joplin](https://joplinapp.org/) (à installer avec `omarchy pkg add joplin-bin`) :

```lua
o.rebind("SUPER + SHIFT + O", "Joplin", "joplin-desktop")
```

`o.rebind` supprime le raccourci existant avant d'ajouter son remplaçant. Il prend les mêmes arguments que `o.bind`, y compris les aides au lancement et les options de raccourci. Utilisez `o.bind` pour ajouter un raccourci, ou `hl.unbind` pour en supprimer un sans le remplacer.

### Lancer vos propres applications avec la session

Si vous voulez que quelque chose s'exécute à chaque fois que vous vous connectez, comme un démon de synchronisation, une application de discussion ou votre propre script, mettez-le dans `~/.config/hypr/autostart.lua` :

```lua
o.launch_on_start("my-service")
```

Cela lance la commande comme partie intégrante de la session, donc elle est proprement nettoyée quand vous vous déconnectez à nouveau.

### Ajouter vos propres exports, fonctions et alias du shell

Omarchy est livré avec un paquet d'alias ergonomiques et de fonctions utiles, mais il est très courant de vouloir ajouter les vôtres. Ajoutez alias, fonctions et exports dans `~/.bashrc`. Ce fichier ne sera pas écrasé lors des mises à jour. Si vous voulez changer l'une des valeurs par défaut d'Omarchy, vous pouvez aussi le faire ici en toute sécurité.

### Définir des variables d'environnement pour le bureau

Les variables que tout le bureau doit voir, y compris les applications graphiques, ont leur place dans des fichiers sous `~/.config/uwsm/env.d/`. L'assistant de session d'Omarchy lit ces fichiers Bash avant de démarrer Hyprland. Gardez un terminal fonctionnel ouvert pendant que vous les modifiez. Pour désactiver un remplacement, déplacez-le hors de `env.d`. Voir [récupération de connexion](50-troubleshooting.md#my-password-is-accepted-but-i-return-to-the-login-screen) si une modification empêche la connexion.

### Ajouter vos propres entrées de menu

Le menu Omarchy (`Super + Space`) peut être étendu avec vos propres lignes en modifiant `~/.config/omarchy/extensions/omarchy-menu.jsonc`. Les entrées sont indexées par un id à points, et c'est l'id qui les place dans l'arborescence, donc `personal` apparaît dans le menu racine et `personal.notes` apparaît à l'intérieur :

```jsonc
"personal": {"icon":"","label":"Personal"},
"personal.notes": {"icon":"󰎞","label":"Notes","action":"omarchy-launch-editor ~/notes"},
```

Réutilisez un id existant et vous remplacerez cette ligne au lieu d'en ajouter une nouvelle. Le fichier est livré avec tous les champs disponibles documentés sous forme de commentaires.

### Exécuter des scripts lors d'événements système

Omarchy déclenche des hooks à quelques moments précis, et vous pouvez y accrocher vos propres scripts. Ils vivent dans `~/.config/omarchy/hooks/<event>.d/`, un répertoire par événement, et chaque fichier qui s'y trouve et qui ne se termine pas par `.sample` s'exécute avec bash, sous votre utilisateur, quand l'événement se produit :

| Événement | Quand il s'exécute |
| ----- | ------------ |
| `post-boot` | Juste après le démarrage du bureau |
| `post-update` | Vers la fin de `omarchy update`, après les paquets, les migrations et les redémarrages de services, avant la mise à jour des outils mise |
| `pre-refresh-pacman` | Après que `omarchy refresh pacman` a resynchronisé la configuration des paquets, avant qu'il mette les paquets à jour ; un changement de canal l'exécute pendant cette même étape de rafraîchissement |
| `theme-set` | Après un changement de thème (nom du thème dans `$1`) |
| `font-set` | Après un changement de police (nom de la police dans `$1`) |
| `battery-low` | Quand la batterie devient faible (pourcentage dans `$1`) |

Chacun de ces répertoires contient déjà un fichier `.sample` qui montre la forme d'un hook. Retirez le `.sample` du nom pour le mettre au travail. Pour installer un script que vous avez écrit ailleurs, utilisez `omarchy hook install post-boot ~/my-hook`, qui le copie à cet endroit et le rend exécutable.

Deux remarques pour les hooks de paquets :

- `pre-refresh-pacman` est l'endroit où les dépôts personnalisés ou les lignes `IgnorePkg` ont leur place, puisqu'il s'exécute avant la transaction de paquets.
- Un hook qui utilise `sudo` ne vous redemandera pas votre mot de passe : `post-update` s'exécute alors que l'autorisation sudo de `omarchy update` est encore fraîche, et `pre-refresh-pacman` s'exécute juste après que `omarchy refresh pacman` a lui-même utilisé sudo.

### Bidouiller Omarchy lui-même

Écoutez, c'est votre ordinateur. Vous pouvez en faire ce que vous voulez. Mais si vous insistez pour modifier les fichiers internes d'Omarchy, ne modifiez pas `/usr/share/omarchy`. Passez plutôt au canal dev via _Update > Channel > Dev_. Cela relie Omarchy à un checkout git du code source dans `~/omarchy`, que vous êtes libre de modifier à votre guise. Il n'y a personne ici pour vous dire quoi faire !
