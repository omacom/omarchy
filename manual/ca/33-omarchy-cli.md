# L'ordre omarchy

Omarchy se sol controlar amb les dreceres de teclat i el menú d'Omarchy (`Super + Space`). Però tot el que fan també és una ordre que pots escriure al terminal: `omarchy`, la CLI (interfície de línia d'ordres) d'Omarchy. Això és especialment útil per als scripts, per a les teves pròpies dreceres de teclat i quan fas que un agent d'IA treballi amb tu en la personalització o la configuració.

Pots veure tot el que està disponible executant `omarchy` al terminal.

És semblant a això:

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

I pots aprofundir en cada grup:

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

La sortida real també enumera les opcions que admet cada ordre.

Cada ordre també admet `--help`, tant si preguntes per un grup sencer (`omarchy capture --help`) com per una sola ordre (`omarchy capture screenshot --help`).

### Obrir el menú des del terminal

El menú d'Omarchy també es pot controlar amb scripts, cosa que va molt bé per a les teves pròpies dreceres de teclat. `omarchy menu` l'obre a l'arrel, i pots saltar directament a qualsevol punt de l'arbre anomenant-lo: `omarchy menu summon appearance.theme` va directe al selector de temes, `omarchy menu toggle system` obre el menú del sistema i el torna a tancar si ja està obert, i `omarchy menu close` el tanca.

### Diagnòstics

Executa `omarchy debug --no-sudo --print` per imprimir els diagnòstics i escriure `/tmp/omarchy-debug.log` sense que et demani sudo. Consulta [resolució de problemes](50-troubleshooting.md) per a més informació.
