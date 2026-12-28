# Bascules, inactivité et l’économiseur d’écran

Beaucoup de ce que vous changez au quotidien n’est pas vraiment un réglage. C’est un mode que vous activez pour une heure, puis que vous désactivez : l’éclairage nocturne quand vous travaillez tard, le mode ne pas déranger quand vous faites une présentation, rester éveillé quand vous regardez quelque chose. Omarchy appelle ça des bascules, et elles fonctionnent toutes de la même façon : une touche de raccourci, une entrée de menu et une commande qui agissent toutes sur le même interrupteur.

Ce chapitre couvre aussi ce qui se passe quand vous vous éloignez : l’économiseur d’écran, le verrouillage en cas d’inactivité et l’écran de verrouillage.

### Le menu des bascules

`Super + Ctrl + O` ouvre directement _Déclencheur > Bascule_, ou vous pouvez y accéder depuis le menu Omarchy (`Super + Space`). Les interrupteurs qui concernent l’apparence du bureau se trouvent juste à côté, sous _Apparence_.

Depuis le terminal, les mêmes interrupteurs sont `omarchy toggle <thing>`. Lancez `omarchy toggle` tout seul pour voir tout le groupe.

| Bascule | Touche de raccourci | Commande |
| ------ | ------ | ------- |
| Lumière nocturne | — | `omarchy toggle nightlight` |
| Silence des notifications | `Super + Ctrl + Alt + ,` | `omarchy toggle notification silencing` |
| Rester éveillé (pas de verrouillage en cas d’inactivité) | `Super + Ctrl + I` | `omarchy toggle idle` |
| Capture des plantages | — | `omarchy toggle crash-capture` |
| Économiseur d’écran | — | `omarchy toggle screensaver` |
| Synchronisation du thème [Herdr](https://herdr.dev) | — | `omarchy toggle theme sync` |
| Barre supérieure | `Super + Shift + Space` | `omarchy toggle bar` |
| Bureau plein écran (pas de barre, pas d’espaces) | `Super + Ctrl + Alt + F` | `omarchy toggle fullscreen desktop` |
| Animations, flou et ombres | — | `omarchy toggle animations` |
| Pavé tactile | touche `Touchpad Toggle` | `omarchy device touchpad` |
| Écran tactile | — | `omarchy device touchscreen` |
| Mise en veille | — | `omarchy toggle suspend` |
| GPU hybride | — | `omarchy device gpu hybrid` |

Les interrupteurs du pavé tactile, de l’écran tactile et du GPU hybride se trouvent sous _Déclencheur > Matériel_ (`Super + Ctrl + H`) plutôt que sous Bascule, puisqu’ils ne s’affichent que quand vous possédez réellement ce matériel. Un pavé tactile ou un écran tactile que vous désactivez reste désactivé après un redémarrage.

_Apparence_ contient la barre supérieure (sous _Barre de menus_) et les animations, plus quelques éléments qui ne sont pas des commandes `omarchy toggle` mais qui se comportent de la même façon : le pourcentage de la batterie dans la barre supérieure, la disposition par défaut des espaces de travail, et sous _Fenêtres_, les espaces entre les fenêtres (`Super + Shift + Backspace`) et le format carré pour 1 fenêtre (`Super + Ctrl + Backspace`).

Quand le bureau n’a aucun GPU pour dessiner et doit dessiner avec le CPU à la place, comme sur les Mac dont le GPU n’est pas encore pris en charge, dans la plupart des machines virtuelles, ou quand un pilote graphique ne se charge pas, Omarchy désactive les animations, le flou et les ombres pour cette session et vous le signale une fois par une notification. _Apparence > Animations activées_ les rétablit, et Omarchy s’en souvient aussi pour les sessions suivantes.

Pour vérifier une bascule depuis un script, utilisez `omarchy toggle enabled`, qui répond avec son code de sortie :

```bash
omarchy toggle enabled screensaver-off && echo "screensaver is off"
```

La plupart des bascules sont un fichier drapeau sous `~/.local/state/omarchy/toggles/`. Les drapeaux sont nommés d’après l’état désactivé (`screensaver-off`, `suspend-off`, `bar-off`), donc leur présence signifie que la fonctionnalité est désactivée.

### Indicateurs dans la barre supérieure

Quand un mode est activé, vous obtenez un petit glyphe au milieu de la barre supérieure, à côté de l’horloge. Cliquez dessus pour désactiver le mode. Voir [indicateurs](09-the-top-bar.md#indicators) pour savoir ce que chacun signifie et comment les garder toujours visibles.

### Lumière nocturne

La lumière nocturne réchauffe l’écran à 4000K, et la basculer à nouveau le ramène à 6500K. Basculez-la depuis le menu des bascules (`Super + Ctrl + O`) ou avec `omarchy toggle nightlight`. Elle est pilotée par un programme appelé hyprsunset, que la bascule démarre pour vous s’il n’est pas déjà en cours d’exécution.

Par défaut, l’écran reste inchangé jusqu’à ce que vous demandiez de la chaleur. Si vous préférez qu’il bascule selon l’horloge, ouvrez _Configuration > Config > Hyprsunset_ et remplacez le profil par un profil horaire :

```
profile {
    time = 20:00
    temperature = 4000
}
```

Ensuite, démarrez hyprsunset à la connexion en ajoutant `o.launch_on_start("hyprsunset")` à `~/.config/hypr/autostart.lua`. La paire 4000K/6500K utilisée par la bascule est fixe, donc _Configuration > Config > Hyprsunset_ est aussi l’endroit où aller si vous voulez une autre température.

### Ne pas déranger

`Super + Ctrl + Alt + ,` met les notifications en silence, et l’indicateur en forme de cloche barrée reste dans la barre supérieure pendant qu’il est actif. Rien n’est perdu : les notifications mises en silence sont retenues, et `Super + Shift + Alt + ,` remet les dernières à l’écran. Voir [mise en silence des notifications](12-notices.md#silencing-notifications) pour savoir ce qui passe quand même.

### Inactivité

Quand vous cessez d’utiliser la machine, l’économiseur d’écran démarre après deux minutes et demie et l’écran se verrouille après cinq minutes. Les délais sont un bloc `idle` de niveau supérieur dans `~/.config/omarchy/shell.json` :

```json
{
  "version": 1,
  "idle": {
    "screensaver": 150,
    "lock": 300
  }
}
```

Les deux nombres sont des secondes comptées à partir du moment où vous êtes devenu inactif, pas l’un à partir de l’autre. Donc, avec les valeurs par défaut, l’écran de verrouillage prend le relais à cinq minutes, que l’économiseur d’écran se soit lancé ou non. Enregistrez le fichier et le shell récupère tout de suite les nouveaux délais.

Si vous fermez l’économiseur d’écran avant l’échéance du verrouillage, cela compte comme une activité et le verrouillage en attente est annulé. Vous ne vous retrouvez pas verrouillé dehors pour avoir jeté un coup d’œil à votre machine.

Pour arrêter complètement le verrouillage en cas d’inactivité, `Super + Ctrl + I` (ou `omarchy toggle idle`) active le mode rester éveillé, et l’indicateur en forme de tasse de café apparaît dans la barre supérieure. C’est celui qu’il faut activer avant une longue présentation ou une compilation que vous voulez surveiller. Appuyez à nouveau pour revenir à la normale. `omarchy toggle idle status` affiche l’état actuel en JSON si vous en avez besoin depuis un script.

Il s’agit ici du verrouillage et de l’économiseur d’écran, pas de l’alimentation. La mise en veille et l’hibernation ont leur propre configuration dans [veille du système](37-system-sleep.md).

### L’économiseur d’écran

L’économiseur d’écran d’Omarchy est de l’art ASCII qui passe par des effets de texte aléatoires, une instance par moniteur. N’importe quelle touche, clic, défilement ou mouvement de la souris le ferme.

Vous pouvez le démarrer à la demande depuis _Système > Économiseur d’écran_ (`Super + Esc` ouvre le menu Système), ce qui le force à s’afficher même si vous avez désactivé l’économiseur d’écran en cas d’inactivité. Il n’a pas de touche de raccourci propre par défaut.

`omarchy toggle screensaver` est ce qui désactive celui en cas d’inactivité, si vous préférez passer directement du travail au verrouillage.

Le logo qu’il dessine vous appartient et peut être changé, sous _Apparence > Image de marque > Économiseur d’écran_. Téléversez un png ou un svg et Omarchy le convertit en ASCII. Voir [image de marque](42-branding.md).

Celui-là s’appelle Terminal Effects, et c’est celui par défaut, mais ce n’est pas le seul. Choisissez _Medusa_ sous _Apparence > Économiseur d’écran_ pour des méduses translucides qui nagent vers la lumière, aux couleurs de votre thème. En choisir un l’affiche tout de suite.

_Installer_ sous la liste en ajoute un depuis un dépôt git (`omarchy screensaver install <url>`), et _Mettre à jour_ et _Supprimer_ apparaissent une fois que vous en avez à vous. Ou demandez à votre agent d’en créer un de zéro : demandez des grille-pains volants, un champ d’étoiles, ou ce dont vous vous souvenez avec tendresse, et la compétence omarchy-make-screensaver s’en charge à partir de là. Un économiseur d’écran fait par quelqu’un d’autre est du code qui s’exécute sur votre machine, comme un [plugin](46-shell-plugins.md), donc installez-en uniquement provenant de personnes en qui vous avez confiance. Sur une machine sans GPU pour dessiner, comme la plupart des machines virtuelles, Omarchy affiche Terminal Effects quel que soit votre choix.

### L’écran de verrouillage

`Super + Ctrl + L` verrouille la machine. Cela lance l’écran de verrouillage depuis le shell Omarchy, éteint l’affichage, réinitialise la disposition de votre clavier sur la première afin que vous ne tapiez pas votre mot de passe dans le mauvais alphabet, et, si vous l’avez en cours d’exécution, verrouille 1Password au passage.

L’écran de verrouillage accepte un mot de passe, et il acceptera aussi une empreinte digitale une fois que vous en aurez configuré une. Cela, et les autres façons de s’authentifier, sont couverts dans [authentification matérielle](38-hardware-authentication.md).

`omarchy lock screen layout` choisit son apparence : `field` pour le champ de mot de passe seul, `clock` pour une grande horloge par-dessus, `corner` pour une petite horloge dans le coin, ou `splash` pour le même écran que celui qui déverrouille votre disque. `omarchy lock screen blur off` laisse le papier peint net, et `omarchy-shell lock preview` montre le résultat sans verrouiller. Certains thèmes apportent leur propre écran de verrouillage, et le vôtre revient quand vous passez au thème suivant.
