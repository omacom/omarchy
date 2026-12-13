# omarchy-kommandoen

Omarchy styres normalt via genvejstasterne og Omarchy-menuen (`Super + Space`). Men alt, hvad de gør, er også en kommando, du kan skrive i terminalen: `omarchy`, Omarchys CLI (command-line interface). Det er især nyttigt til scripts, til dine egne genvejstaster, og når du har en AI-agent til at arbejde sammen med dig om tilpasning eller konfiguration.

Du kan se alt, hvad der er tilgængeligt, ved at køre `omarchy` i terminalen.

Det ser nogenlunde sådan her ud:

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

Og du kan dykke dybere ned i hver eneste gruppe:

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

Det rigtige output viser også de indstillinger, hver kommando tager.

Hver kommando tager også `--help`, uanset om du spørger en hel gruppe (`omarchy capture --help`) eller en enkelt kommando (`omarchy capture screenshot --help`).

### Sådan åbner du menuen fra terminalen

Omarchy-menuen kan også scriptes, hvilket er praktisk til dine egne genvejstaster. `omarchy menu` åbner den ved roden, og du kan springe direkte til ethvert punkt i træet ved at navngive det: `omarchy menu summon appearance.theme` går direkte til temavælgeren, `omarchy menu toggle system` åbner systemmenuen og lukker den igen, hvis den allerede er oppe, og `omarchy menu close` lukker den.

### Diagnostik

Kør `omarchy debug --no-sudo --print` for at udskrive diagnostik og skrive `/tmp/omarchy-debug.log` uden en sudo-prompt. Se [fejlfinding](50-troubleshooting.md) for mere.
