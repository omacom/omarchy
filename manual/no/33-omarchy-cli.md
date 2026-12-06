# omarchy-kommandoen

Omarchy styres vanligvis med hurtigtastene og Omarchy-menyen (`Super + Space`). Men alt de gjør, er også en kommando du kan skrive i terminalen: `omarchy`, CLI-et (command-line interface) til Omarchy. Dette er særlig nyttig for skript, for dine egne hurtigtaster, og når du har en AI-agent til å jobbe sammen med deg med tilpasning eller konfigurasjon.

Du kan se alt som er tilgjengelig ved å kjøre `omarchy` i terminalen.

Det ser omtrent slik ut:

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

Og du kan gå dypere inn i hver gruppe:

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

Den faktiske utskriften viser også hvilke alternativer hver kommando tar.

Hver kommando tar også `--help`, enten du spør en hel gruppe (`omarchy capture --help`) eller en enkelt kommando (`omarchy capture screenshot --help`).

### Åpne menyen fra terminalen

Omarchy-menyen kan også skriptes, noe som er praktisk for dine egne hurtigtaster. `omarchy menu` åpner den på rotnivå, og du kan hoppe rett til et hvilket som helst punkt i treet ved å navngi det: `omarchy menu summon appearance.theme` går rett til temavelgeren, `omarchy menu toggle system` åpner systemmenyen og lukker den igjen hvis den allerede er oppe, og `omarchy menu close` legger den bort.

### Diagnostikk

Kjør `omarchy debug --no-sudo --print` for å skrive ut diagnostikk og skrive `/tmp/omarchy-debug.log` uten en sudo-forespørsel. Se [feilsøking](50-troubleshooting.md) for mer.
