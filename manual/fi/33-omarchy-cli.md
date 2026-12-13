# omarchy-komento

Omarchya ohjataan yleensä pikanäppäimillä ja Omarchy-valikolla (`Super + Space`). Mutta kaikki, mitä ne tekevät, on myös komento, jonka voit kirjoittaa terminaaliin: `omarchy`, Omarchyn CLI (komentoriviliittymä). Tämä on erityisen hyödyllistä skripteille, omille pikanäppäimillesi ja silloin, kun annat tekoälyagentin työskennellä kanssasi mukautusten tai määritysten parissa.

Näet kaiken saatavilla olevan suorittamalla `omarchy` terminaalissa.

Se näyttää suunnilleen tältä:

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

Ja voit sukeltaa syvemmälle jokaiseen ryhmään:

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

Todellinen tuloste luettelee myös kunkin komennon hyväksymät valitsimet.

Jokainen komento hyväksyy myös `--help`-valitsimen, kysyitpä sitä koko ryhmältä (`omarchy capture --help`) tai yksittäiseltä komennolta (`omarchy capture screenshot --help`).

### Valikon avaaminen terminaalista

Omarchy-valikko on myös skriptattavissa, mikä on kätevää omia pikanäppäimiäsi varten. `omarchy menu` avaa sen juuresta, ja voit hypätä suoraan mihin tahansa kohtaan puussa nimeämällä sen: `omarchy menu summon appearance.theme` siirtyy suoraan teemanvalitsimeen, `omarchy menu toggle system` avaa järjestelmävalikon ja sulkee sen uudelleen, jos se on jo auki, ja `omarchy menu close` sulkee sen.

### Diagnostiikka

Suorita `omarchy debug --no-sudo --print` tulostaaksesi diagnostiikan ja kirjoittaaksesi `/tmp/omarchy-debug.log` ilman sudo-kehotetta. Katso lisätietoja kohdasta [vianmääritys](50-troubleshooting.md).
