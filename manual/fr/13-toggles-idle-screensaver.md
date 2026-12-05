# Bascules, inactivité et l’économiseur d’écran

Beaucoup de ce que vous changez au quotidien n’est pas vraiment un réglage. C’est un mode que vous activez pour une heure, puis que vous désactivez : l’éclairage nocturne quand vous travaillez tard, ne pas déranger quand vous présentez, rester éveillé quand vous regardez quelque chose. Omarchy appelle cela des bascules, et elles fonctionnent toutes de la même façon — un raccourci clavier, une entrée de menu et une commande, qui agissent tous sur le même interrupteur.

### Le menu des bascules

`Super + Ctrl + O` ouvre _Trigger > Toggle_ directement, ou vous pouvez vous y rendre depuis le menu Omarchy (`Super + Space`). Tout ce qui se trouve dans cette liste est un interrupteur que vous pouvez basculer sans réfléchir à l’endroit où vit l’état. Les interrupteurs pour l’apparence du bureau se trouvent juste à côté, sous _Appearance_.

Depuis le terminal, les mêmes interrupteurs sont `omarchy toggle <thing>`. Lancez `omarchy toggle` tout seul pour voir l’ensemble du groupe.

| Bascule | Raccourci clavier | Commande |
| ------ | ------ | ------- |
| Éclairage nocturne | — | `omarchy toggle nightlight` |
| Silence des notifications | `Super + Ctrl + Alt + ,` | `omarchy toggle notification silencing` |
| Rester éveillé (pas de verrouillage en cas d’inactivité) | `Super + Ctrl + I` | `omarchy toggle idle` |
| Capture des plantages | — | `omarchy toggle crash-capture` |
| Économiseur d’écran | — | `omarchy toggle screensaver` |
| Synchronisation du thème [Herdr](https://herdr.dev) | — | `omarchy toggle theme sync` |
| Barre de menu | `Super + Shift + Space` | `omarchy toggle bar` |
| Bureau plein écran (sans barre, sans espaces) | `Super + Ctrl + Alt + F` | `omarchy toggle fullscreen desktop` |
| Animations, flou et ombres | — | `omarchy toggle animations` |
| Pavé tactile | `XF86TouchpadToggle` | `omarchy device touchpad` |
| Écran tactile | — | `omarchy device touchscreen` |
| Suspension | — | `omarchy toggle suspend` |
| GPU hybride | — | `omarchy device gpu hybrid` |

Les interrupteurs du pavé tactile, de l’écran tactile et du GPU hybride se trouvent sous _Trigger > Hardware_ (`Super + Ctrl + H`) plutôt que sous Toggle, puisqu’ils n’apparaissent que lorsque vous disposez réellement de ce matériel. Ceux du pavé tactile et de l’écran tactile survivent à un rechargement de Hyprland — le nom de l’appareil désactivé est enregistré dans un petit fichier d’état que Hyprland lit au démarrage pour le désactiver à nouveau.

_Appearance_ contient la barre de menu et les animations, ainsi que quelques éléments qui ne sont pas des commandes `omarchy toggle` mais qui se comportent de la même façon : le pourcentage de batterie dans la barre, la disposition par défaut des espaces de travail, et sous _Windows_, les espaces entre fenêtres (`Super + Shift + Backspace`) et le format carré pour 1 fenêtre (`Super + Ctrl + Backspace`).

Lorsque Hyprland n’a aucun GPU pour dessiner et effectue le rendu sur le CPU à la place (llvmpipe), comme sur les Mac dont le GPU n’est pas encore pris en charge, dans la plupart des machines virtuelles, ou lorsqu’un pilote graphique ne se charge pas, Omarchy désactive les animations, le flou et les ombres pour cette session et vous en informe une fois par une notification. _Appearance > Animations On_ les réactive, et Omarchy s’en souvient aussi pour les sessions ultérieures.

La plupart ne sont qu’un fichier drapeau sous `~/.local/state/omarchy/toggles/`. Si vous voulez tester l’un d’eux dans un script, `omarchy-toggle-enabled` vous donne un code de sortie au lieu de vous obliger à aller chercher :

```bash
omarchy-toggle-enabled screensaver-off && echo "screensaver is off"
```

Les drapeaux sont nommés d’après l’état désactivé — `screensaver-off`, `suspend-off`, `bar-off` — donc leur présence signifie que la fonction est désactivée.

### Indicateurs dans la barre

Quand un mode est actif, vous obtenez un petit glyphe au milieu de la barre supérieure, à côté de l’horloge. C’est le widget des indicateurs, et il regroupe l’enregistrement d’écran, les rappels en attente, l’éclairage nocturne, ne pas déranger et rester éveillé, plus des avertissements lorsque sudo sans mot de passe ou la connexion sans mot de passe est activée, ou lorsque quelqu’un est connecté à une session à distance.

Les indicateurs inactifs sont masqués. Survolez juste à côté des actifs, là où les masqués se trouveraient, et ils apparaissent en fondu, atténués, pour que vous puissiez cliquer sur l’un d’eux pour l’activer sans connaître son raccourci clavier. Cliquez sur un indicateur actif pour le désactiver. Si vous préférez tous les voir en permanence, définissez `alwaysShow` à `true` sur l’entrée `omarchy.indicators` dans `~/.config/omarchy/shell.json` — voir [la barre supérieure](05-the-top-bar.md) pour savoir comment les widgets de la barre sont configurés.

### Éclairage nocturne

L’éclairage nocturne réchauffe l’écran à 4000K, et le basculer à nouveau le ramène à 6500K. Activez-le depuis le menu des bascules (`Super + Ctrl + O`) ou avec `omarchy toggle nightlight`. Il est piloté par hyprsunset, que la bascule démarre pour vous s’il n’est pas déjà en cours d’exécution.

Par défaut, hyprsunset ne fait absolument rien à votre écran. `~/.config/hypr/hyprsunset.conf` est livré avec un profil d’identité précisément pour que l’affichage reste intact jusqu’à ce que vous demandiez de la chaleur. Si vous préférez qu’il bascule selon l’horloge, remplacez cela par un profil horaire :

```
profile {
    time = 20:00
    temperature = 4000
}
```

Démarrez ensuite hyprsunset à la connexion en ajoutant `o.launch_on_start("hyprsunset")` à `~/.config/hypr/autostart.lua`. La paire 4000K/6500K utilisée par la bascule est fixe, donc c’est dans le fichier de configuration que vous devez aller si vous voulez une température différente.

### Ne pas déranger

`Super + Ctrl + Alt + ,` met les notifications en silence. Aucun toast n’apparaît tant qu’il est actif, et l’indicateur en forme de cloche barrée se trouve dans la barre pour vous rappeler pourquoi le bureau est devenu silencieux.

Rien n’est perdu pour autant. Les notifications silencieuses sont retenues : remettez les dernières à l’écran avec `Super + Shift + Alt + ,`. Voir [notifications](10-notices.md) pour le reste.

Trois types de messages passent encore : les toasts de confirmation propres à Omarchy pour quelque chose que vous venez de faire ("Theme changed", "Screenshot saved"), les alertes critiques envoyées depuis la ligne de commande, et les codes de vérification. Les applications de discussion qui marquent tout comme critique pour se forcer un passage devant vous ne sont pas concernées.

### Inactivité

Le shell Omarchy gère le comportement en cas d’inactivité, et les délais se trouvent dans un bloc `idle` de premier niveau dans `~/.config/omarchy/shell.json` :

```json
{
  "version": 1,
  "idle": {
    "screensaver": 150,
    "lock": 300
  }
}
```

Les deux nombres sont des secondes comptées à partir du moment où vous êtes devenu inactif — et non l’un à partir de l’autre. Donc avec les valeurs par défaut, l’économiseur d’écran apparaît après deux minutes et demie et l’écran de verrouillage prend le relais à cinq minutes, que l’économiseur d’écran se soit lancé ou non. Enregistrez le fichier et le shell prend en compte les nouveaux délais immédiatement.

Si vous fermez l’économiseur d’écran avant l’échéance du verrouillage, cela compte comme une activité et le verrouillage en attente est annulé. Vous ne vous retrouvez pas verrouillé dehors pour avoir jeté un coup d’œil à votre machine.

Pour arrêter complètement le verrouillage en cas d’inactivité, `Super + Ctrl + I` — ou `omarchy toggle idle` — active le mode rester éveillé, et l’indicateur en forme de tasse de café apparaît dans la barre. C’est celui à activer avant une longue présentation ou une compilation que vous voulez surveiller. Appuyez à nouveau pour revenir à la normale. `omarchy toggle idle status` affiche l’état actuel en JSON si vous en avez besoin depuis un script.

Il s’agit du verrouillage et de l’économiseur d’écran, pas de l’alimentation. La mise en veille et l’hibernation ont leur propre configuration dans [veille du système](36-system-sleep.md).

### L’économiseur d’écran

L’économiseur d’écran d’Omarchy est un art ASCII qui passe par des effets de texte aléatoires, une instance par moniteur. N’importe quelle touche ou n’importe quel mouvement de souris le quitte.

Vous pouvez le démarrer à la demande depuis _System > Screensaver_ (`Super + Esc`), ce qui le force à apparaître même si vous avez désactivé l’économiseur d’écran lié à l’inactivité. Aucun raccourci clavier ne lui est attribué par défaut.

`omarchy toggle screensaver` est ce qui désactive celui lié à l’inactivité, si vous préférez passer directement du travail au verrouillage. N’importe quelle touche, n’importe quel clic, défilement ou mouvement de souris le ferme.

Le logo qu’il dessine vous appartient et peut être changé, sous _Appearance > Branding > Screensaver_. Téléversez un png ou un svg et Omarchy le convertit en ASCII. Voir [image de marque](41-branding.md).

### L’écran de verrouillage

`Super + Ctrl + L` verrouille la machine. Cela lance l’écran de verrouillage du shell Omarchy, éteint l’affichage, réinitialise la disposition de votre clavier sur la première pour que vous ne tapiez pas votre mot de passe dans le mauvais alphabet, et — si vous l’avez en cours d’exécution — verrouille 1Password au passage.

L’écran de verrouillage accepte un mot de passe, et il acceptera aussi une empreinte digitale une fois que vous en aurez configuré une. Cela, et les autres façons de s’authentifier, sont traités dans [authentification matérielle](37-hardware-authentication.md).
