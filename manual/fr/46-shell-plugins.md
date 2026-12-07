# Plugins du shell

Presque tout ce que vous voyez sur le bureau Omarchy est un plugin : la barre supérieure et chaque widget qu'elle contient, les panneaux qui se déploient depuis celle-ci, les superpositions plein écran comme le sélecteur d'emoji et le gestionnaire de presse-papiers, le menu Omarchy lui-même, l'écran de verrouillage, et les services en arrière-plan qui surveillent votre batterie et réchauffent votre écran la nuit. Ils fonctionnent tous au sein d'un seul programme de longue durée appelé `omarchy-shell`, construit sur Quickshell.

C'est important pour vous, car cela signifie que vous pouvez désactiver des parties du bureau, les remplacer, en ajouter que d'autres ont créées, ou écrire les vôtres, sans toucher à une seule ligne du code source d'Omarchy.

Il en existe deux types :

- **Plugins intégrés** : ils sont livrés avec Omarchy et vivent dans `$OMARCHY_PATH/shell/plugins/`. Leurs ids commencent tous par `omarchy.`, comme `omarchy.clock`, `omarchy.network` et `omarchy.notifications`. Ce préfixe est réservé, donc le plugin de personne d'autre ne peut le revendiquer.
- **Plugins tiers** : tout ce que vous ajoutez vous-même, vos propres expériences ou quelque chose que vous avez trouvé en ligne. Ils vivent dans `~/.config/omarchy/plugins/` et disposent d'une vue plus limitée du shell que les plugins intégrés.

## Voir ce que vous avez

```
omarchy plugin list
```

Cela affiche chaque plugin avec son id, s'il est activé, s'il est intégré ou tiers, ses types et son nom d'affichage. Ajoutez `--json` si vous l'alimentez dans autre chose.

## Les activer et les désactiver

Utilisez _Configuration > Plugins_ dans le menu Omarchy (`Super + Space`), qui propose Activer, Désactiver, Ajouter, Cloner et Supprimer, chacun avec un sélecteur qui ne propose que les plugins qui ont du sens pour cette action. Ou depuis le terminal :

```
omarchy plugin enable omarchy.tailscale
omarchy plugin disable omarchy.weather
```

La barre elle-même est un plugin sans état désactivé. Il y a toujours exactement une barre, donc vous la remplacez en en activant une autre. L'emplacement des widgets sur la barre est couvert dans [la barre supérieure](09-the-top-bar.md).

## Ajouter un plugin créé par quelqu'un d'autre

Commencez sur [plugins.omarchy.org](https://plugins.omarchy.org), la place de marché des plugins du shell Omarchy. Un plugin tiers est simplement un dépôt git avec un `manifest.json` à sa racine, donc vous en ajoutez un avec son URL, depuis _Configuration > Plugins > Ajouter un plugin_ ou le terminal :

```
omarchy plugin add https://github.com/acme/omarchy-weather.git --enable
```

Avant de faire quoi que ce soit, il vous montre l'URL et vous demande de confirmer. Prenez cela au sérieux : un plugin est du code non isolé qui s'exécute au sein de votre bureau, avec tout ce que votre compte utilisateur peut atteindre. Omarchy garde ses services d'authentification hors de portée d'un plugin tiers, mais c'est le seul mur. N'ajoutez que des dépôts que vous êtes prêt à exécuter, et lisez-les avant de les activer.

Ajouter un plugin ne fait que copier des fichiers. Il télécharge le dépôt, vérifie qu'il s'agit d'un plugin valide, refuse si un autre plugin revendique déjà le même id, et le déplace dans `~/.config/omarchy/plugins/<id>/`. Il n'exécute jamais rien depuis le plugin, n'exécute jamais de hook d'installation et ne demande jamais sudo. Sans `--enable`, il demande si vous voulez l'activer maintenant, et vous pouvez dire non et aller d'abord lire le code.

Pour indiquer où va un widget de barre, donnez-lui un placement : `--section tray`, `--index 2`, ou `--before`/`--after` un autre widget. Cela l'active directement là, sans demander.

### Mettre à jour

```
omarchy plugin update acme.weather
omarchy plugin update
```

Sans id, il met à jour chaque plugin que vous avez ajouté depuis git. Il vous montre le diff avant de l'appliquer, refuse de mettre à jour si vous avez des modifications locales qu'il ne peut pas dépasser en fast-forward, et annule si la nouvelle version échoue à la validation.

### Supprimer

```
omarchy plugin remove acme.weather
```

La suppression désactive d'abord le plugin, puis le supprime s'il provenait de git (le dépôt est toujours en ligne), ou supprime le lien s'il s'agit d'un lien symbolique. Un dossier de plugin fait main sans dépôt git est déplacé vers une sauvegarde horodatée à l'intérieur du répertoire des plugins au lieu d'être supprimé purement et simplement.

## Cloner un plugin intégré pour le modifier

C'est ma partie préférée. Si vous voulez changer le comportement d'un widget intégré, n'éditez pas les fichiers sous `$OMARCHY_PATH`. Ils appartiennent au paquet et la prochaine mise à jour les écrasera. Clonez-le à la place :

```
omarchy plugin clone omarchy.clock
```

Cela copie l'ensemble du plugin dans `~/.config/omarchy/plugins/dhh.clock` (votre nom d'utilisateur, pas le mien), le renomme en "Mon Horloge", l'active, et fait basculer le shell du plugin intégré vers votre copie, en conservant la position et les réglages d'un widget de barre existant. Ajoutez `--edit` pour ouvrir le nouveau répertoire dans votre `$EDITOR` immédiatement, ce que fait pour vous le menu _Configuration > Plugins > Cloner un plugin_.

Le préfixe du nom d'utilisateur fait que l'id de votre clone reste le vôtre, donc le partager n'entre en collision avec celui de personne d'autre. Tout ce qui référençait `omarchy.clock` est acheminé vers votre clone, donc rien d'autre n'a besoin d'être mis à jour. Et si vous en faites un désastre, `omarchy plugin remove dhh.clock` remet le plugin intégré en place.

Enregistrer un fichier n'importe où sous `~/.config/omarchy/plugins/` recharge le plugin automatiquement, donc vous pouvez laisser l'éditeur ouvert et regarder vos modifications arriver.

## Écrire les vôtres

Un plugin est un répertoire avec un `manifest.json` et du QML, le langage dans lequel les interfaces Quickshell sont écrites. Le manifeste déclare `schemaVersion: 1`, un `id`, `name`, `version`, un ou plusieurs `kinds`, et un objet `entryPoints` pointant vers le fichier QML pour chaque type :

| Type | Ce que c'est |
|------|------------|
| `bar-widget` | Un composant que la barre active peut déposer dans une section |
| `panel` | Une fenêtre flottante persistante ou invoquée |
| `overlay` | Une superposition plein écran |
| `menu` | Une surface de menu invoquée |
| `service` | Un singleton sans interface, en arrière-plan |
| `bar` | Une barre complète qui remplace celle intégrée |

Un plugin peut déclarer plusieurs types à la fois : le plugin média est à la fois un `service` et un `bar-widget`. Les widgets de barre reçoivent un bloc `barWidget` supplémentaire avec un nom d'affichage, une catégorie, un `defaultSection` optionnel, et `allowMultiple`, qui indique s'il est sensé d'en avoir plus d'un sur la barre. La plupart des widgets le définissent à `false` ; les espaceurs et les indicateurs le définissent à `true`.

Avant de publier quoi que ce soit, vérifiez-le :

```
omarchy plugin validate ./my-plugin
```

Cela exécute les mêmes vérifications que le shell effectue au moment du chargement : la version du schéma, les champs requis, un id qui n'est pas réservé, des points d'entrée qui sont des chemins relatifs sûrs et qui existent réellement, un point d'entrée pour chaque type que vous avez revendiqué, et aucun lien symbolique nulle part à l'intérieur du dossier.

Pour le développement de plugins, voir la [référence du shell](https://github.com/omacom/omarchy/blob/quattro/docs/omarchy-shell.md) et le [catalogue des plugins officiels](https://github.com/omacom/omarchy/blob/quattro/shell/plugins/README.md).

### Ce que les plugins tiers peuvent et ne peuvent pas faire

- Un plugin tiers reçoit une interface limitée à son propre service et à son cycle de vie, sans accès direct aux services d'authentification. Les plugins visuels partagent toujours la scène QML du shell, et tout le code des plugins s'exécute avec tout ce que votre compte utilisateur peut atteindre.
- Un clone d'un plugin intégré ne conserve que la configuration et les appels d'interface utilisateur dont son original avait besoin.
- Une barre de remplacement peut afficher les widgets installés, mais un widget tiers qui dépend de son propre service en arrière-plan peut y avoir des fonctionnalités réduites, car la barre n'est pas autorisée à demander le service en direct d'un autre plugin. Revenez à la barre intégrée `omarchy.bar` si un tel widget a besoin de son service compagnon.

### Comment l'état activé est stocké

L'état activé vit dans `~/.config/omarchy/shell.json`. Un plugin tiers est activé exactement quand son id apparaît quelque part dans ce fichier : comme entrée de disposition de barre, comme entrée dans `plugins[]`, ou comme `bar.id`. Les plugins intégrés qui ne sont pas des widgets de barre fonctionnent dans l'autre sens : ils sont activés par défaut et ne se désactivent qu'en étant listés dans `disabledPlugins[]`.

## Partager les vôtres avec le monde

Une fois que vous avez créé quelque chose qui vous plaît, mettez-le dans un dépôt git public. C'est tout le mécanisme de distribution : n'importe qui peut alors exécuter `omarchy plugin add` sur votre URL et le faire fonctionner en quelques secondes.

Pour aider les gens à le trouver réellement, listez-le sur [plugins.omarchy.org](https://plugins.omarchy.org). C'est aussi le premier endroit où regarder quand vous vous demandez si quelqu'un a déjà construit le widget que vous êtes sur le point d'écrire. Parcourez-le avant de commencer !
