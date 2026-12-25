# Ukaz omarchy

Omarchy se običajno upravlja prek bližnjičnih tipk in menija Omarchy (`Super + Space`). Toda vse, kar naredijo, je na voljo tudi kot ukaz, ki ga lahko vnesete v terminal: `omarchy`, Omarchyjev CLI (vmesnik ukazne vrstice). To je še posebej koristno za skripte, za vaše lastne bližnjične tipke in kadar z vami pri prilagajanju ali konfiguraciji sodeluje agent UI.

Vse, kar je na voljo, si lahko ogledate tako, da v terminalu zaženete `omarchy`.

Videti je približno takole:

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

V vsako skupino pa se lahko poglobite še bolj:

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

Dejanski izpis navede tudi možnosti, ki jih sprejme vsak ukaz.

Vsak ukaz sprejme tudi `--help`, ne glede na to, ali vprašate celotno skupino (`omarchy capture --help`) ali en sam ukaz (`omarchy capture screenshot --help`).

### Odpiranje menija iz terminala

Tudi meni Omarchy je mogoče upravljati s skripti, kar prav pride za vaše lastne bližnjične tipke. `omarchy menu` ga odpre na korenu, z imenom pa lahko skočite naravnost na katero koli točko v drevesu: `omarchy menu summon theme` gre naravnost na izbirnik teme, `omarchy menu toggle system` odpre sistemski meni in ga znova zapre, če je že odprt, `omarchy menu close` pa ga pospravi.

### Diagnostika

Zaženite `omarchy debug --no-sudo --print`, da natisnete diagnostiko in zapišete `/tmp/omarchy-debug.log` brez poziva sudo. Več informacij najdete v razdelku [odpravljanje težav](50-troubleshooting.md).
