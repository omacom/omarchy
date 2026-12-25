# Príkaz omarchy

Omarchy sa zvyčajne ovláda pomocou klávesových skratiek a ponuky Omarchy (`Super + Space`). Všetko, čo robia, je však aj príkaz, ktorý môžete zadať v termináli: `omarchy`, CLI (rozhranie príkazového riadka) systému Omarchy. Je to obzvlášť užitočné pre skripty, pre vaše vlastné klávesové skratky a keď s vami na prispôsobení alebo konfigurácii spolupracuje AI agent.

Všetko, čo je k dispozícii, si môžete pozrieť spustením príkazu `omarchy` v termináli.

Vyzerá to približne takto:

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

A do každej skupiny sa môžete ponoriť hlbšie:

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

Skutočný výstup uvádza aj možnosti, ktoré každý príkaz prijíma.

Každý príkaz prijíma aj `--help`, či už sa pýtate na celú skupinu (`omarchy capture --help`), alebo na jeden príkaz (`omarchy capture screenshot --help`).

### Otvorenie ponuky z terminálu

Ponuka Omarchy sa dá ovládať aj skriptmi, čo sa hodí pre vaše vlastné klávesové skratky. Príkaz `omarchy menu` ju otvorí v koreni a pomenovaním môžete prejsť rovno na ľubovoľné miesto v strome: `omarchy menu summon theme` prejde priamo do výberu témy, `omarchy menu toggle system` otvorí systémovú ponuku a znova ju zatvorí, ak už je otvorená, a `omarchy menu close` ju skryje.

### Diagnostika

Spustite `omarchy debug --no-sudo --print`, ak chcete vypísať diagnostiku a zapísať `/tmp/omarchy-debug.log` bez výzvy na sudo. Viac nájdete v časti [riešenie problémov](50-troubleshooting.md).
