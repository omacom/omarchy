# La commande omarchy

Omarchy se pilote habituellement via les raccourcis clavier et le menu Omarchy (`Super + Space`). Mais tout ce qu'ils font est aussi une commande que vous pouvez taper dans le terminal : `omarchy`, la CLI (command-line interface) d'Omarchy. C'est particulièrement utile pour les scripts, pour vos propres raccourcis clavier, et lorsque vous faites travailler un agent IA avec vous sur la personnalisation ou la configuration.

Vous pouvez voir tout ce qui est disponible en exécutant `omarchy` dans le terminal.

Cela ressemble à quelque chose comme ceci :

```
~ ❯ omarchy
Omarchy command center

Usage:
  omarchy <command> [args...]
  omarchy commands [--all] [--json] [--check]
  omarchy <group> --help
  omarchy <group> <command> --help

Common commands:
  omarchy update              Update Omarchy and system packages
  omarchy theme list          List available themes
  omarchy theme set <name>    Apply a theme
  omarchy font list           List available fonts
  omarchy screenshot          Take a screenshot
  omarchy-debug               Print debugging information

Groups:
  agent          AI coding agents, their usage, and subscription accounts
  ascii          Text drawn as ASCII art
  audio          Audio input and output controls
  bar            Omarchy shell bar layout and settings
  battery        Battery status helpers
  bluetooth      Bluetooth device controls
  boot           Boot loader, boot images and snapshot boot entries
  branding       About and screensaver branding
  brightness     Display and keyboard brightness
  camera         Webcam relay and image tuning
  capture        Screenshots and screen recording
  channel        Omarchy release channel management
  cmd            Command and shortcut helpers
  crash          Crash notification controls
  ...
```

Et vous pouvez approfondir chaque groupe :

```
~ ❯ omarchy capture
Capture commands — Screenshots and screen recording:
  omarchy capture color              Pick a color from the screen and copy it to the clipboard
  omarchy capture qr                 Decode a QR code from a screenshot region
  omarchy capture screenrecording    Start or stop screen recording
  omarchy capture screenshot         Take a screenshot
  omarchy capture text               Extract text from a screenshot region with OCR
  omarchy capture webcam resize      Resize the active webcam recording overlay
  ...
```

La sortie réelle liste aussi les options acceptées par chaque commande.

Chaque commande accepte aussi `--help`, que vous interrogiez un groupe entier (`omarchy capture --help`) ou une seule commande (`omarchy capture screenshot --help`).

### Ouvrir le menu depuis le terminal

Le menu Omarchy est également scriptable, ce qui est pratique pour vos propres raccourcis clavier. `omarchy menu` l'ouvre à la racine, et vous pouvez accéder directement à n'importe quel point de l'arborescence en le nommant : `omarchy menu summon appearance.theme` mène directement au sélecteur de thème, `omarchy menu toggle system` ouvre le menu système et le referme s'il est déjà affiché, et `omarchy menu close` le masque.

### Diagnostics

Exécutez `omarchy debug --no-sudo --print` pour afficher les diagnostics et écrire `/tmp/omarchy-debug.log` sans invite sudo. Voir [dépannage](50-troubleshooting.md) pour plus d'informations.
