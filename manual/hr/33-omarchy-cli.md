# Naredba omarchy

Omarchy se obično upravlja putem tipkovničkih prečaca i izbornika Omarchy (`Super + Space`). Ali sve što oni rade također je naredba koju možete upisati u terminal: `omarchy`, Omarchyjev CLI (sučelje naredbenog retka). To je posebno korisno za skripte, za vaše vlastite tipkovničke prečace i kada AI agent radi s vama na prilagodbi ili konfiguraciji.

Sve što je dostupno možete vidjeti pokretanjem naredbe `omarchy` u terminalu.

Izgleda otprilike ovako:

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

A možete zaroniti dublje u svaku grupu:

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

Stvarni ispis također navodi opcije koje svaka naredba prima.

Svaka naredba također prima `--help`, bez obzira pitate li cijelu grupu (`omarchy capture --help`) ili jednu naredbu (`omarchy capture screenshot --help`).

### Otvaranje izbornika iz terminala

Izbornik Omarchy također se može skriptirati, što je zgodno za vaše vlastite tipkovničke prečace. `omarchy menu` otvara ga u korijenu, a možete skočiti izravno na bilo koju točku u stablu imenujući je: `omarchy menu summon appearance.theme` ide izravno na birač tema, `omarchy menu toggle system` otvara izbornik sustava i ponovno ga zatvara ako je već otvoren, a `omarchy menu close` ga uklanja.

### Dijagnostika

Pokrenite `omarchy debug --no-sudo --print` za ispis dijagnostike i zapisivanje `/tmp/omarchy-debug.log` bez sudo upita. Pogledajte [rješavanje problema](50-troubleshooting.md) za više informacija.
