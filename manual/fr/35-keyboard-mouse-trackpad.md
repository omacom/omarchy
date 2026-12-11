# Clavier, souris, trackpad

Les dispositions de clavier et les langues de saisie se choisissent depuis le menu Omarchy (`Super + Space`), sous _Configuration > Clavier_. Tout ce qui est plus fin, comme la vitesse de répétition des touches, la sensibilité du pointeur, le défilement naturel et les gestes du trackpad, se règle sous _Configuration > Entrée_, qui ouvre vos paramètres d’entrée dans votre éditeur. Tout ce que vous y définissez remplace les valeurs par défaut d’Omarchy.

## Dispositions de clavier

Choisissez les dispositions que vous utilisez pour taper, comme l’anglais et le français, sous _Configuration > Clavier > Dispositions de clavier_. Les choix sont les mêmes que ceux proposés par l’installateur. Si vous en avez plusieurs, appuyez sur `Super + I` pour passer de l’une à l’autre et sur `Super + Shift + I` pour revenir en arrière, ou utilisez l’indicateur de clavier qui apparaît à droite de la barre supérieure.

## Régler le clavier, la souris et le trackpad

Hyprland vous permet de configurer toutes vos entrées dans les moindres détails. Vous pouvez rendre la répétition du clavier supersoniquement rapide ou faire utiliser le défilement naturel au trackpad. Voici un exemple de ce qu’il faut mettre sous _Configuration > Entrée_ :

```lua
hl.config({
  input = {
    -- Use multiple keyboard layouts and switch between them with Left Alt + Right Alt
    kb_layout = "us,dk",
    kb_options = "omarchy:shift_caps_compose,grp:alts_toggle",

    -- Change speed of keyboard repeat
    repeat_rate = 40,
    repeat_delay = 600,

    -- Increase sensitivity for mouse/trackpad (default: 0)
    sensitivity = 0.35,

    touchpad = {
      -- Use natural (inverse) scrolling
      natural_scroll = true,

      -- Use two-finger clicks for right-click instead of lower-right corner
      clickfinger_behavior = true,

      -- Control the speed of your scrolling
      scroll_factor = 0.3,
    },
  },
})

-- Scroll faster in the terminal
o.window("(Alacritty|kitty|foot)", { scroll_touchpad = 1.5 })
```

Vous pouvez [voir toutes les options d’entrée](https://wiki.hypr.land/Configuring/Basics/Variables/#input) sur le wiki de Hyprland.

### La touche de composition

CapsLock fonctionne comme un verrouillage majuscules normal, et `Shift + CapsLock` est la touche de composition, celle qui déclenche les [emojis rapides](10-hotkeys.md#quick-emojis) et les [autres complétions](10-hotkeys.md#quick-completions). Si vous préférez placer la touche de composition ailleurs, remplacez `omarchy:shift_caps_compose` dans `kb_options`. Par exemple, ceci déplace la touche de composition sur Alt droit :

```lua
hl.config({
  input = {
    kb_options = "compose:ralt",
  },
})
```

### Utiliser Alt comme Super

Sur certains claviers, il n’est pas pratique d’utiliser la touche Windows ou Cmd comme Super. Vous pouvez l’échanger avec Alt grâce à ce changement :

```lua
hl.config({
  input = {
    kb_options = "omarchy:shift_caps_compose,altwin:swap_alt_win",
  },
})
```

### Touches de fonction

La rangée supérieure d’un clavier d’ordinateur portable envoie les touches multimédias (volume, luminosité, etc.) par défaut, et maintenir `Fn` donne accès à F1-F12. `Fn + Esc` verrouille le comportement inverse jusqu’à ce que vous appuyiez à nouveau dessus.

La plupart des claviers mémorisent eux-mêmes ce verrouillage. Les ordinateurs portables ASUS et les claviers de style Apple le laissent à Linux, qui les démarre sur les touches multimédias à chaque démarrage. Pour qu’ils démarrent sur F1-F12 à la place, exécutez `omarchy device keyboard toprow fnkeys` (et `omarchy device keyboard toprow mediakeys` pour revenir en arrière). Sur certains ordinateurs portables, le changement prend effet après un redémarrage. Les Mac Apple Silicon conservent leur propre réglage.

## Gestes du trackpad

Balayez sur le trackpad pour vous déplacer sur le bureau :

| Geste | Action |
| --- | --- |
| Trois doigts vers la gauche / la droite | Espace de travail précédent / suivant, y compris les espaces vides |
| Trois doigts vers le haut | Basculer la console d’IA |
| Trois doigts vers le bas | Ouvrir le menu Omarchy |
| Quatre doigts vers la gauche / la droite | Déplacer la fenêtre active vers l’espace de travail précédent / suivant |
| Quatre doigts vers le bas | Basculer en plein écran |

Pour en modifier un, désactivez-le sous _Configuration > Entrée_ avant d’ajouter votre propre [geste du trackpad](https://wiki.hypr.land/Configuring/Advanced-and-Cool/Gestures/), car Hyprland n’acceptera pas deux gestes avec le même nombre de doigts et la même direction :

```lua
hl.gesture({ fingers = 3, direction = "up", action = "unset" })
hl.gesture({ fingers = 3, direction = "up", action = "fullscreen" })
```

Pour désactiver tous les gestes d’Omarchy, définissez `omarchy_default_gestures = false` près du haut de `~/.config/hypr/hyprland.lua`, avant le chargement des valeurs par défaut d’Omarchy.

Sur les ordinateurs portables Dell XPS équipés d’un trackpad haptique, vous pouvez également régler la force du clic sur faible, moyenne ou élevée sous _Déclencheur > Matériel > Haptique du trackpad_.

## Saisie en chinois, japonais et coréen

Ces langues se tapent via une méthode de saisie : vous tapez des sons ou des traits sur un clavier ordinaire, et la méthode de saisie les transforme en caractères. Omarchy en configure une pour vous et attribue à chaque langue les mêmes raccourcis de basculement.

### Configuration

Lors de l’installation, sélectionnez japonais, coréen, chinois (simplifié, Pinyin), Taïwan (Zhuyin) ou Hong Kong (Cangjie) lorsque l’installateur vous demande votre clavier. Omarchy configure automatiquement le clavier et la méthode de saisie correspondante, y compris pendant la configuration hors ligne au premier démarrage.

| Choix dans l’installateur | Méthode de saisie |
| --- | --- |
| Japonais | Mozc |
| Japonais (clavier US) | Mozc avec une disposition de clavier US |
| Coréen | Hangul standard en deux jeux |
| Chinois (simplifié, Pinyin) | Pinyin |
| Taïwan (Zhuyin) | Chewing, dans sa disposition Zhuyin standard |
| Hong Kong (Cangjie) | Cangjie, avec les formes de caractères de Hong Kong |

Après l’installation, ajoutez ou supprimez des méthodes de saisie sous _Configuration > Clavier > Méthodes de saisie_. Comme _Dispositions de clavier_, le sélecteur s’ouvre dans le menu Omarchy avec vos sélections actuelles cochées. Cliquez ou appuyez sur `Enter` pour activer ou désactiver un choix, et chaque changement s’applique immédiatement. Désélectionner une méthode de saisie la retire du cycle sans la désinstaller, et la disposition de clavier reste disponible.

Sélectionner une langue de saisie ne change pas la langue du bureau. Inversement, choisir le japonais, le coréen ou le chinois sous _Configuration > Région > Langue_ ajoute sa méthode de saisie lorsque vous n’en avez encore aucune.

### Basculer pendant la saisie

La saisie commence en mode latin.

| Touche | Ce qu’elle fait |
| --- | --- |
| `Super + I` | Passe à la méthode de saisie ou à la disposition de clavier suivante |
| `Super + Shift + I` | Revient en arrière, si bien qu’avec trois éléments configurés, vous pouvez passer de l’un à l’autre de deux voisins |
| Appuyer sur `Shift` seul | Permet de sortir d’une méthode de saisie comme Pinyin pour passer aux lettres latines, et d’y revenir à l’appui suivant, comme le font Sogou, Microsoft Pinyin et macOS. `Shift` plus une lettre tape toujours une majuscule. |
| 全角/半角 (claviers japonais) | Bascule la saisie japonaise |
| 変換 / 無変換 (claviers japonais) | Active / désactive la saisie japonaise |
| 한/영 (coréen) | Active et désactive Hangul |
| 한자 (coréen) | Convertit en Hanja |

Avec le coréen, 한/영 et 한자 fonctionnent que votre clavier dispose de touches dédiées ou qu’il envoie Alt droit et Ctrl droit à leur place, comme le font de nombreux ordinateurs portables. Alt droit et Ctrl droit ne sont donc pas de simples modificateurs dans ce cas, et la dictée se bascule avec `Alt + Space` à la place.

L’indicateur de clavier apparaît à droite de la barre supérieure dès que vous avez plusieurs dispositions de clavier ou méthodes de saisie. Cliquez dessus pour changer de langue de saisie ; le japonais affiche あ pour les hiragana. Si vous avez aussi plusieurs dispositions de clavier, faites un clic droit sur l’indicateur pour passer de l’une à l’autre.

Pour choisir entre les propositions de caractères japonais, passez au japonais, tapez un mot comme `nihongo`, puis appuyez deux fois sur `Space`. Appuyez sur `Enter` pour valider votre choix.

### Bon à savoir

- Les touches Hangul, Zhuyin et Cangjie restent à leurs positions standard même lorsque vous tapez des lettres latines avec Dvorak, Colemak ou AZERTY. Si ce n’est pas le cas chez vous, parce que vous avez ajouté Hangul ou Chewing sur une ancienne version d’Omarchy, désélectionnez-le puis sélectionnez-le à nouveau sous _Configuration > Clavier > Méthodes de saisie_ pour y déplacer ses touches. Omarchy ne touche pas à un moteur que vous utilisez déjà pour taper.
- `Ctrl + Space` reste disponible pour Tmux et Herdr, et `Shift + CapsLock` reste la touche de composition.
- `Super + I` fonctionne en plus de toutes les touches de basculement Fcitx que vous utilisez déjà, et vos touches de basculement personnalisées sont conservées. Vous pouvez remplacer le raccourci sous _Configuration > Clavier > Raccourcis clavier_.
- Quick, Boshiamy et Array sont fournis dans le même paquet que Cangjie et apparaissent dans le sélecteur _Méthodes de saisie_.
- Les méthodes de saisie et la touche de composition reposent toutes deux sur le service [Fcitx5](https://fcitx-im.org/) déjà en cours d’exécution dans chaque session. Pour d’autres dispositions ou touches de moteur, installez son outil de configuration avec `omarchy pkg add fcitx5-configtool` et lancez-le depuis un terminal.

### Depuis le terminal

`omarchy setup keyboard` et `omarchy setup input` ouvrent les mêmes sélecteurs que le menu. Pour ajouter directement une langue, utilisez `omarchy setup input mozc`, `hangul`, `pinyin`, `chewing` ou `cangjie5`.
