# Plugins du shell

Presque tout ce que vous voyez sur le bureau Omarchy est un plugin : la barre supérieure et chacun des widgets qu'elle affiche, les panneaux qui descendent depuis celle-ci, les overlays plein écran comme le sélecteur d'emoji et le gestionnaire de presse-papiers, le menu Omarchy lui-même, l'écran de verrouillage et les services en arrière-plan qui surveillent votre batterie et réchauffent votre écran le soir. Tous fonctionnent à l'intérieur d'un seul programme de longue durée appelé `omarchy-shell`, construit sur Quickshell.

C'est important pour vous parce que cela signifie que vous pouvez désactiver des parties du bureau, les remplacer, ajouter des plugins créés par d'autres personnes ou écrire les vôtres, sans toucher à une seule ligne du code source d'Omarchy.

Il y en a de deux sortes :

- **Les plugins intégrés** sont fournis avec Omarchy et se trouvent dans `$OMARCHY_PATH/shell/plugins/`. Leurs ids commencent tous par `omarchy.`, comme `omarchy.clock`, `omarchy.network` et `omarchy.notifications`. Ce préfixe est réservé, donc aucun plugin d'une autre personne ne peut le revendiquer.
- **Les plugins tiers** sont tout ce que vous ajoutez vous-même, vos propres expériences ou quelque chose que vous avez trouvé en ligne. Ils se trouvent dans `~/.config/omarchy/plugins/` et disposent d'une vue du shell plus limitée que celle des plugins intégrés.

## Voir ce que vous avez

```
omarchy plugin list
```

Cela affiche chaque plugin avec son id, s'il est activé, s'il est intégré ou tiers, ses kinds et son nom d'affichage. Ajoutez `--json` si vous transmettez le résultat à autre chose.

## Les activer et les désactiver

Utilisez _Setup > Plugins_ dans le menu Omarchy (`Super + Space`), qui propose Enable, Disable, Add, Clone et Remove, chacun avec un sélecteur qui ne propose que les plugins qui ont du sens pour cette action. Ou depuis le terminal :

```
omarchy plugin enable omarchy.tailscale
omarchy plugin disable omarchy.weather
```

La barre elle-même est un plugin sans état désactivé. Il y a toujours exactement une barre, donc vous la remplacez en en activant une autre. L'emplacement des widgets sur la barre est décrit dans [la barre supérieure](09-the-top-bar.md).

Les demandes d'autorisation du bureau d'Omarchy (Polkit) ont besoin de l'écran de verrouillage pour confirmer que vous êtes déverrouillé. Si vous désactivez `omarchy.lock` sans remplacement fonctionnel, le bureau rejette les demandes sans afficher d'invite, même pendant que vous utilisez le bureau. Exécutez `omarchy plugin enable omarchy.lock` et réessayez l'action. Cela ne change pas la façon dont `sudo` fonctionne dans un terminal.

## Ajouter un plugin créé par quelqu'un d'autre

Commencez sur [plugins.omarchy.org](https://plugins.omarchy.org), la place de marché des plugins du shell Omarchy. Un plugin tiers n'est qu'un dépôt git avec un `manifest.json` à sa racine, donc vous en ajoutez un avec son URL, depuis _Setup > Plugins > Add_ ou depuis le terminal :

```
omarchy plugin add https://github.com/acme/omarchy-weather.git --enable
```

Avant de faire quoi que ce soit, il vous montre l'URL et vous demande de confirmer. Prenez cela au sérieux : un plugin est du code non sandboxé qui s'exécute à l'intérieur de votre bureau, avec tout ce que votre compte utilisateur peut atteindre. Omarchy garde ses services d'authentification hors de portée d'un plugin tiers, mais c'est le seul mur. N'ajoutez que des dépôts que vous êtes prêt à exécuter, et lisez-les avant de les activer.

Ajouter un plugin ne fait que copier des fichiers. Il télécharge le dépôt, vérifie qu'il s'agit d'un plugin valide, refuse si un autre plugin revendique déjà le même id et le déplace dans `~/.config/omarchy/plugins/<id>/`. Il n'exécute jamais rien depuis le plugin, n'exécute jamais de hook d'installation et ne demande jamais sudo. Sans `--enable`, il demande si vous voulez l'activer maintenant, et vous pouvez dire non et aller lire le code d'abord.

Pour indiquer où un widget de barre doit aller, donnez-lui un placement : `--section tray`, `--index 2`, ou `--before`/`--after` un autre widget. Cela l'active directement là, sans demander.

### Mise à jour

```
omarchy plugin update acme.weather
omarchy plugin update
```

Sans id, il met à jour tous les plugins que vous avez ajoutés depuis git. Il vous montre le diff avant de l'appliquer, refuse de mettre à jour si vous avez des modifications locales qu'il ne peut pas dépasser en fast-forward et fait un rollback si la nouvelle version échoue à la validation.

### Suppression

```
omarchy plugin remove acme.weather
```

La suppression désactive d'abord le plugin, puis le supprime s'il provient de git (le dépôt est toujours en ligne), ou le délie s'il s'agit d'un symlink. Un dossier de plugin créé à la main sans dépôt git est déplacé vers une sauvegarde horodatée à l'intérieur du répertoire des plugins au lieu d'être supprimé définitivement.

## Cloner un plugin intégré pour le modifier

C'est ma partie préférée. Si vous voulez changer le comportement d'un widget intégré, ne modifiez pas les fichiers sous `$OMARCHY_PATH`. Ils appartiennent au package et la prochaine mise à jour les écrasera. Clonez-le à la place :

```
omarchy plugin clone omarchy.clock
```

Cela copie l'intégralité du plugin dans `~/.config/omarchy/plugins/dhh.clock` (votre nom d'utilisateur, pas le mien), le renomme en "My Clock", l'active et fait passer le shell du plugin intégré à votre copie, tout en conservant la position et les réglages d'un widget de barre existant. Ajoutez `--edit` pour ouvrir immédiatement le nouveau répertoire dans votre `$EDITOR`, ce que le _Setup > Plugins > Clone_ du menu fait pour vous.

Le préfixe du nom d'utilisateur garde l'id de votre clone pour vous, donc le partager n'entre en collision avec celui de personne d'autre. Tout ce qui référençait `omarchy.clock` est routé vers votre clone, donc rien d'autre n'a besoin d'être mis à jour. Et si vous en faites un désastre, `omarchy plugin remove dhh.clock` remet le plugin intégré en place.

Enregistrer un fichier n'importe où sous `~/.config/omarchy/plugins/` recharge automatiquement le plugin, donc vous pouvez laisser l'éditeur ouvert et regarder vos modifications arriver.

## Écrire le vôtre

Un plugin est un répertoire avec un `manifest.json` et un peu de QML, le langage dans lequel les interfaces Quickshell sont écrites. Le manifeste déclare `schemaVersion: 1`, un `id`, un `name`, une `version`, un ou plusieurs `kinds` et un objet `entryPoints` pointant vers le fichier QML de chaque kind :

| Kind | Ce que c'est |
|------|------------|
| `bar-widget` | Un composant que la barre active peut déposer dans une section |
| `panel` | Une fenêtre flottante persistante ou invoquée |
| `overlay` | Un overlay plein écran |
| `menu` | Une surface de menu invoquée |
| `service` | Un singleton headless sans UI |
| `bar` | Une barre complète qui remplace la barre intégrée |

Un plugin peut déclarer plusieurs kinds à la fois : le plugin média est à la fois un `service` et un `bar-widget`. Les widgets de barre reçoivent un bloc `barWidget` supplémentaire avec un nom d'affichage, une catégorie, un `defaultSection` optionnel et `allowMultiple`, qui indique s'il est logique d'en avoir plus d'un sur la barre. La plupart des widgets le définissent à `false` ; les spacers et les indicators le définissent à `true`.

Avant de publier quoi que ce soit, vérifiez-le :

```
omarchy plugin validate ./my-plugin
```

Cela exécute les mêmes vérifications que le shell au moment du chargement : la version du schéma, les champs requis, un id qui n'est pas réservé, des entry points qui sont des chemins relatifs sûrs et qui existent réellement, un entry point pour chaque kind que vous avez revendiqué et aucun symlink nulle part à l'intérieur du dossier.

Pour le développement de plugins, consultez la [référence du shell](https://github.com/omacom/omarchy/blob/quattro/docs/omarchy-shell.md) et le [catalogue des plugins first-party](https://github.com/omacom/omarchy/blob/quattro/shell/plugins/README.md).

### Ce que les plugins tiers peuvent et ne peuvent pas faire

- Un plugin tiers reçoit une interface limitée à son propre service et à son cycle de vie, sans accès direct aux services d'authentification. Les plugins visuels partagent toujours la scène QML du shell, et tout le code de plugin s'exécute avec tout ce que votre compte utilisateur peut atteindre.
- Un clone d'un plugin intégré ne conserve que les appels de configuration et d'UI dont son original avait besoin.
- Une barre de remplacement peut afficher les widgets installés, mais un widget tiers qui dépend de son propre service en arrière-plan peut avoir des fonctionnalités réduites à cet endroit, parce que la barre n'est pas autorisée à demander le service actif d'un autre plugin. Revenez à la barre intégrée `omarchy.bar` si un tel widget a besoin de son service compagnon.

### Comment l'état activé est stocké

L'état activé se trouve dans `~/.config/omarchy/shell.json`. Un plugin tiers est activé exactement lorsque son id apparaît quelque part dans ce fichier : comme entrée de la disposition de la barre, comme entrée dans `plugins[]` ou comme `bar.id`. Les plugins intégrés qui ne sont pas des widgets de barre fonctionnent dans l'autre sens : ils sont activés par défaut et ne se désactivent qu'en étant listés dans `disabledPlugins[]`.

## Partager le vôtre avec le monde

Une fois que vous avez créé quelque chose qui vous plaît, mettez-le dans un dépôt git public. C'est tout le mécanisme de distribution : n'importe qui peut alors exécuter `omarchy plugin add` avec votre URL et l'avoir en fonctionnement en quelques secondes.

Pour aider les gens à le trouver réellement, listez-le sur [plugins.omarchy.org](https://plugins.omarchy.org). C'est aussi le premier endroit où regarder quand vous vous demandez si quelqu'un a déjà créé le widget que vous êtes sur le point d'écrire. Parcourez-le avant de commencer !
