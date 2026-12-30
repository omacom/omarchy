# Bascules, inactivité et l'économiseur d'écran

Une bonne partie de ce que tu changes au quotidien n'est pas vraiment un réglage. C'est un mode que tu actives pour une heure, puis que tu désactives : la lumière nocturne quand tu travailles tard, le mode ne pas déranger pendant une présentation, le maintien de l'éveil quand tu regardes quelque chose. Omarchy appelle ça des bascules, et elles fonctionnent toutes de la même façon : un raccourci clavier, une entrée de menu et une commande qui actionnent le même interrupteur.

Ce chapitre couvre aussi ce qui se passe quand tu t'éloignes : l'économiseur d'écran, le verrouillage en cas d'inactivité et l'écran de verrouillage.

### Le menu des bascules

`Super + Ctrl + O` ouvre directement _Trigger > Toggle_, ou tu peux y accéder depuis le menu Omarchy (`Super + Space`). Les interrupteurs qui concernent l'apparence du bureau se trouvent juste à côté, sous _Appearance_.

Depuis le terminal, les mêmes interrupteurs s'utilisent avec `omarchy toggle <thing>`. Lance `omarchy toggle` tout seul pour voir tout le groupe.

| Bascule | Raccourci clavier | Commande |
| ------ | ------ | ------- |
| Lumière nocturne | — | `omarchy toggle nightlight` |
| Mettre les notifications en silence | `Super + Ctrl + Alt + ,` | `omarchy toggle notification silencing` |
| Rester éveillé (pas de verrouillage en cas d'inactivité) | `Super + Ctrl + I` | `omarchy toggle idle` |
| Capture de plantage | — | `omarchy toggle crash-capture` |
| Économiseur d'écran | — | `omarchy toggle screensaver` |
| Synchronisation du thème de [Herdr](https://herdr.dev) | — | `omarchy toggle theme sync` |
| Barre supérieure | `Super + Shift + Space` | `omarchy toggle bar` |
| Bureau plein écran (pas de barre, pas d'espaces) | `Super + Ctrl + Alt + F` | `omarchy toggle fullscreen desktop` |
| Animations, flou et ombres | — | `omarchy toggle animations` |
| Pavé tactile | touche `Touchpad Toggle` | `omarchy device touchpad` |
| Écran tactile | — | `omarchy device touchscreen` |
| Mise en veille | — | `omarchy toggle suspend` |
| GPU hybride | — | `omarchy device gpu hybrid` |

Les interrupteurs du pavé tactile, de l'écran tactile et du GPU hybride se trouvent sous _Trigger > Hardware_ (`Super + Ctrl + H`) plutôt que sous Toggle, puisqu'ils n'apparaissent que si tu as réellement ce matériel. Un pavé tactile ou un écran tactile que tu désactives reste désactivé après un redémarrage.

_Appearance_ contient la barre supérieure (sous _Menu Bar_) et les animations, plus quelques éléments qui ne sont pas des commandes `omarchy toggle` mais qui se comportent de la même façon : le pourcentage de batterie dans la barre supérieure, la disposition par défaut des espaces de travail et, sous _Windows_, les espaces entre les fenêtres (`Super + Shift + Backspace`) et le format carré pour 1 fenêtre (`Super + Ctrl + Backspace`).

Quand le bureau n'a aucun GPU pour dessiner et doit dessiner avec le CPU à la place, comme sur les Mac dont le GPU n'est pas encore pris en charge, dans la plupart des machines virtuelles, ou quand un pilote graphique ne se charge pas, Omarchy désactive les animations, le flou et les ombres pour cette session et te le signale une fois par une notification. _Appearance > Animations On_ les réactive, et Omarchy s'en souvient aussi pour les sessions suivantes.

Pour vérifier une bascule depuis un script, utilise `omarchy toggle enabled`, qui répond avec son code de sortie :

```bash
omarchy toggle enabled screensaver-off && echo "screensaver is off"
```

La plupart des bascules sont un fichier drapeau sous `~/.local/state/omarchy/toggles/`. Ces drapeaux sont nommés d'après l'état désactivé (`screensaver-off`, `suspend-off`, `bar-off`), donc leur présence signifie que la fonctionnalité est désactivée.

### Indicateurs dans la barre supérieure

Quand un mode est actif, tu obtiens un petit glyphe au milieu de la barre supérieure, à côté de l'horloge. Clique dessus pour désactiver le mode. Voir [indicateurs](09-the-top-bar.md#indicators) pour savoir ce que chacun signifie et comment les garder toujours visibles.

### Lumière nocturne

La lumière nocturne réchauffe l'écran à 4000K, et la basculer à nouveau le ramène à 6500K. Bascule-la depuis le menu des bascules (`Super + Ctrl + O`) ou avec `omarchy toggle nightlight`. Elle est pilotée par un programme appelé hyprsunset, que la bascule démarre pour toi s'il n'est pas déjà en cours d'exécution.

Par défaut, l'écran reste inchangé jusqu'à ce que tu demandes de la chaleur. Si tu préfères qu'il bascule selon l'heure, ouvre _Setup > Config > Hyprsunset_ et remplace le profil par un profil horaire :

```
profile {
    time = 20:00
    temperature = 4000
}
```

Démarre ensuite hyprsunset à la connexion en ajoutant `o.launch_on_start("hyprsunset")` à `~/.config/hypr/autostart.lua`. La paire 4000K/6500K utilisée par la bascule est fixe, donc _Setup > Config > Hyprsunset_ est aussi l'endroit où aller si tu veux une température différente.

### Ne pas déranger

`Super + Ctrl + Alt + ,` met les notifications en silence, et l'indicateur en forme de cloche barrée reste dans la barre supérieure tant que c'est actif. Rien n'est perdu : les notifications mises en silence sont retenues, et `Super + Shift + Alt + ,` remet les dernières à l'écran. Voir [mettre les notifications en silence](12-notices.md#silencing-notifications) pour savoir ce qui passe quand même.

### Inactivité

Quand tu arrêtes d'utiliser la machine, l'économiseur d'écran démarre après deux minutes et demie et l'écran se verrouille après cinq minutes. Les délais se trouvent dans un bloc `idle` de premier niveau dans `~/.config/omarchy/shell.json` :

```json
{
  "version": 1,
  "idle": {
    "screensaver": 150,
    "lock": 300
  }
}
```

Ces deux nombres sont des secondes comptées à partir du moment où tu es devenu inactif, et non l'un par rapport à l'autre. Donc avec les valeurs par défaut, l'écran de verrouillage prend le relais à cinq minutes, que l'économiseur d'écran se soit lancé ou non. Enregistre le fichier et le shell prend en compte les nouveaux délais immédiatement.

Si tu fermes l'économiseur d'écran avant l'échéance de verrouillage, ça compte comme une activité et le verrouillage en attente est annulé. Tu ne te retrouves pas verrouillé dehors pour avoir jeté un coup d'œil à ta machine.

Pour arrêter complètement le verrouillage en cas d'inactivité, `Super + Ctrl + I` (ou `omarchy toggle idle`) active le maintien de l'éveil, et l'indicateur en forme de tasse de café apparaît dans la barre supérieure. C'est celui qu'il faut activer avant une longue présentation ou une compilation que tu veux surveiller. Appuie à nouveau dessus pour revenir à la normale. `omarchy toggle idle status` affiche l'état actuel en JSON si tu en as besoin depuis un script.

Ici, il s'agit du verrouillage et de l'économiseur d'écran, pas de l'alimentation. La mise en veille et l'hibernation ont leur propre configuration dans [veille du système](37-system-sleep.md).

### L'économiseur d'écran

L'économiseur d'écran d'Omarchy est de l'art ASCII traversé par des effets de texte aléatoires, avec une instance par moniteur. N'importe quelle touche, n'importe quel clic, défilement ou mouvement de souris le ferme.

Tu peux le démarrer à la demande depuis _System > Screensaver_ (`Super + Esc` ouvre le menu System), ce qui le force à s'afficher même si tu as désactivé l'économiseur d'écran en cas d'inactivité. Il n'a pas de raccourci clavier propre par défaut.

`omarchy toggle screensaver` est ce qui désactive celui qui se lance en cas d'inactivité, si tu préfères passer directement du travail au verrouillage.

Le logo qu'il dessine, c'est à toi de le changer, sous _Appearance > Branding > Screensaver_. Téléverse un png ou un svg et Omarchy le convertit en ASCII. Voir [identité visuelle](42-branding.md).

Celui-ci s'appelle Terminal Effects, et c'est celui par défaut, mais ce n'est pas le seul. Choisis _Medusa_ sous _Appearance > Screensaver_ pour des méduses translucides qui nagent vers la lumière, aux couleurs de ton thème. En choisir un l'affiche immédiatement.

_Install_ sous la liste en ajoute un depuis un dépôt git (`omarchy screensaver install <url>`), et _Update_ et _Remove_ apparaissent une fois que tu en as à toi. Ou demande à ton agent d'en créer un de zéro : demande des grille-pain volants, un champ d'étoiles, ou ce dont tu te souviens avec nostalgie, et le skill omarchy-make-screensaver s'occupe de la suite. Un économiseur d'écran créé par quelqu'un d'autre, c'est du code qui s'exécute sur ta machine, comme un [plugin](46-shell-plugins.md), donc n'installe que ceux de personnes en qui tu as confiance. Sur une machine sans GPU pour dessiner, comme la plupart des machines virtuelles, Omarchy affiche Terminal Effects, quel que soit celui que tu as choisi.

### L'écran de verrouillage

`Super + Ctrl + L` verrouille la machine. Ça lance l'écran de verrouillage du shell Omarchy, éteint l'affichage, réinitialise la disposition de ton clavier sur la première pour que tu ne tapes pas ton mot de passe dans le mauvais alphabet et, si tu l'as en cours d'exécution, verrouille 1Password au passage.

L'écran de verrouillage accepte un mot de passe, et il acceptera aussi une empreinte digitale une fois que tu en auras configuré une. Ça, et les autres façons de s'authentifier, sont couverts dans [authentification matérielle](38-hardware-authentication.md).

`omarchy lock screen layout` choisit son apparence : `field` pour le champ de mot de passe seul, `clock` pour une grande horloge par-dessus, `corner` pour une petite horloge dans le coin, ou `splash` pour le même écran que celui qui déverrouille ton disque. `omarchy lock screen blur off` laisse le fond d'écran net, et `omarchy-shell lock preview` affiche le résultat sans verrouiller. Certains thèmes apportent leur propre écran de verrouillage, et le tien revient quand tu passes au thème suivant. Si tu choisis un autre aspect par-dessus, `omarchy lock screen layout theme` revient à celui du thème.
