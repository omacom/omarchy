# Ukaz omarchy

Omarchy se običajno upravlja z bližnjicami na tipkovnici in menijem Omarchy (`Super + Space`). Toda vse, kar počneta, je tudi ukaz, ki ga lahko vtipkate v terminal: `omarchy`, Omarchyjev CLI (vmesnik ukazne vrstice). To je še posebej uporabno za skripte, za vaše lastne bližnjice na tipkovnici in ko vam pri prilagajanju ali konfiguraciji pomaga agent UI.

Vse, kar je na voljo, si lahko ogledate tako, da v terminalu zaženete `omarchy`.

Videti je nekako takole:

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

In v vsako skupino se lahko poglobite še bolj:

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

Vsak ukaz sprejme tudi `--help`, ne glede na to, ali vprašate celo skupino (`omarchy capture --help`) ali en sam ukaz (`omarchy capture screenshot --help`).

### Odpiranje menija iz terminala

Meni Omarchy je mogoče upravljati tudi s skripti, kar prav pride za vaše lastne bližnjice na tipkovnici. `omarchy menu` ga odpre na korenu, s poimenovanjem pa lahko skočite naravnost na katero koli točko v drevesu: `omarchy menu summon appearance.theme` gre naravnost v izbirnik tem, `omarchy menu toggle system` odpre sistemski meni in ga znova zapre, če je že odprt, `omarchy menu close` pa ga pospravi.

### Diagnostika

Zaženite `omarchy debug --no-sudo --print`, da izpišete diagnostiko in zapišete `/tmp/omarchy-debug.log` brez poziva za sudo. Več o tem v [odpravljanje težav](50-troubleshooting.md).
