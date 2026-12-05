# Omarchy CLI

Omarchy se contrôle habituellement via les raccourcis clavier et le menu Omarchy (`Super + Space`). Mais vous pouvez aussi le contrôler via la CLI `omarchy`. C’est particulièrement utile lorsque vous faites travailler un agent IA avec vous sur de la personnalisation ou de la configuration.

La CLI a accès à tous les outils internes utilisés à la fois via le menu et autrement. Vous pouvez voir tout ce qui est disponible en exécutant `omarchy` dans le terminal.

Ça ressemble à quelque chose comme ça :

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

Pour les diagnostics, exécutez directement `omarchy-debug --no-sudo --print`. Il affiche les diagnostics et écrit `/tmp/omarchy-debug.log` sans demander sudo, y compris sur les installations de paquets où `omarchy debug` peut échouer avec "Unknown Omarchy command".

Et vous pouvez approfondir chaque groupe :

```
~ ❯ omarchy capture
Capture commands — Screenshots and screen recording:
  omarchy capture color                                                                                                                                                                                                    Pick a color from the screen and copy it to the clipboard
  omarchy capture qr                                                                                                                                                                                                       Decode a QR code from a screenshot region
  omarchy capture screenrecording [--fullscreen] [--with-desktop-audio] [--with-microphone-audio] [--with-webcam] [--webcam-device=<device>] [--webcam-size=<small|medium|large>] [--resolution=<size>] [--stop-recording] [--status]  Start or stop screen recording
  omarchy capture screenrecording with webcam                                                                                                                                                                              Pick a webcam and start a screen recording with it
  omarchy capture screenshot [smart|region|windows|fullscreen|scroll] [copy|save]                                                                                                                                          Take a screenshot
  omarchy capture text                                                                                                                                                                                                     Extract text from a screenshot region with OCR
  omarchy capture webcam resize <smaller|larger|reset|small|medium|large>                                                                                                                                                  Resize the active webcam recording overlay
```

Chaque commande accepte aussi `--help`, que vous interrogiez un groupe entier (`omarchy capture --help`) ou une commande unique (`omarchy capture screenshot --help`).

### Ouvrir le menu depuis le terminal

Le menu Omarchy est aussi scriptable, ce qui est pratique pour vos propres raccourcis clavier. `omarchy menu` l’ouvre à la racine, et vous pouvez sauter directement à n’importe quel point de l’arborescence en le nommant : `omarchy menu summon appearance.theme` va directement au sélecteur de thème, `omarchy menu toggle system` ouvre le menu système et le referme s’il est déjà affiché, et `omarchy menu close` le masque.
