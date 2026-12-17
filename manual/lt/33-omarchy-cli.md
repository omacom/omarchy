# Komanda omarchy

Omarchy paprastai valdoma sparčiaisiais klavišais ir Omarchy meniu (`Super + Space`). Tačiau viskas, ką jie daro, yra ir komanda, kurią galite įvesti terminale: `omarchy`, Omarchy CLI (komandinės eilutės sąsaja). Tai ypač praverčia scenarijams, jūsų pačių sparčiesiems klavišams ir kai AI agentas dirba kartu su jumis pritaikant ar konfigūruojant sistemą.

Viską, kas prieinama, galite pamatyti terminale paleidę `omarchy`.

Tai atrodo maždaug taip:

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

Ir galite gilintis į kiekvieną grupę:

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

Tikroji išvestis taip pat išvardija kiekvienos komandos priimamas parinktis.

Kiekviena komanda taip pat priima `--help`, nesvarbu, ar klausiate visos grupės (`omarchy capture --help`), ar vienos komandos (`omarchy capture screenshot --help`).

### Meniu atidarymas iš terminalo

Omarchy meniu taip pat galima valdyti scenarijais, o tai praverčia jūsų pačių sparčiesiems klavišams. `omarchy menu` atidaro jį nuo šaknies, o jūs galite pereiti tiesiai į bet kurią medžio vietą ją įvardydami: `omarchy menu summon appearance.theme` nukelia tiesiai į temų rinkiklį, `omarchy menu toggle system` atidaro sistemos meniu ir vėl jį uždaro, jei jis jau atidarytas, o `omarchy menu close` jį pašalina.

### Diagnostika

Paleiskite `omarchy debug --no-sudo --print`, kad išspausdintumėte diagnostiką ir įrašytumėte `/tmp/omarchy-debug.log` be sudo raginimo. Daugiau žr. [trikčių šalinimas](50-troubleshooting.md).
