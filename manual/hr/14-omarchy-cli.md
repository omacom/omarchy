# Omarchy CLI

Omarchyjem se obično upravlja tipkovnim prečacima i Omarchy izbornikom (`Super + Space`). No njime možete upravljati i putem `omarchy` CLI-ja. To je posebno korisno kada AI agent radi s vama na prilagodbi ili konfiguraciji.

CLI ima pristup svim internim alatima koji se koriste i putem izbornika i na druge načine. Sve što je dostupno možete vidjeti pokretanjem `omarchy` u terminalu.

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

Za dijagnostiku izravno pokrenite `omarchy-debug --no-sudo --print`. Ispisuje dijagnostiku i zapisuje `/tmp/omarchy-debug.log` bez traženja sudo, uključujući i na instalacijama paketa gdje `omarchy debug` može otkazati s "Unknown Omarchy command".

A možete i zaroniti dublje u svaku skupinu:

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

Svaka naredba također prihvaća `--help`, bilo da pitate cijelu skupinu (`omarchy capture --help`) ili jednu naredbu (`omarchy capture screenshot --help`).

### Otvaranje izbornika iz terminala

Omarchy izbornik može se i skriptirati, što je praktično za vaše vlastite tipkovne prečace. `omarchy menu` otvara ga na korijenu, a možete skočiti izravno na bilo koju točku u stablu imenovanjem te točke: `omarchy menu summon appearance.theme` vodi izravno na birač teme, `omarchy menu toggle system` otvara izbornik sustava i ponovno ga zatvara ako je već gore, a `omarchy menu close` ga posprema.
