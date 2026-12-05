# Omarchy CLI

Omarchyä käytetään yleensä pikanäppäimillä ja Omarchy-valikon (`Super + Space`) kautta. Voit kuitenkin hallita sitä myös `omarchy` CLI:n kautta. Tämä on erityisen hyödyllistä, kun tekoälyagentti työskentelee kanssasi mukauttamisen tai määritysten parissa.

CLI:llä on pääsy kaikkiin sisäisiin työkaluihin, joita käytetään sekä valikon kautta että muuten. Näet kaiken saatavilla olevan suorittamalla `omarchy` terminaalissa.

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

Diagnostiikkaa varten suorita `omarchy-debug --no-sudo --print` suoraan. Se tulostaa diagnostiikan ja kirjoittaa `/tmp/omarchy-debug.log` kysymättä sudoa, myös pakettien asennusten yhteydessä, joissa `omarchy debug` voi epäonnistua virheellä "Unknown Omarchy command".

Ja voit sukeltaa syvemmälle jokaiseen ryhmään:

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

Jokainen komento hyväksyy myös `--help`-valitsimen, kysyitpä sitä kokonaiselta ryhmältä (`omarchy capture --help`) tai yksittäiseltä komennolta (`omarchy capture screenshot --help`).

### Valikon avaaminen terminaalista

Myös Omarchy-valikkoa voi ohjata skripteillä, mikä on kätevää omia pikanäppäimiäsi varten. `omarchy menu` avaa sen juuresta, ja voit hypätä suoraan mihin tahansa kohtaan puussa nimeämällä sen: `omarchy menu summon appearance.theme` siirtyy suoraan teemanvalitsimeen, `omarchy menu toggle system` avaa järjestelmävalikon ja sulkee sen uudelleen, jos se on jo auki, ja `omarchy menu close` sulkee sen.
