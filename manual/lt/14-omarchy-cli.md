# Omarchy CLI

Omarchy paprastai valdoma sparčiaisiais klavišais ir Omarchy meniu (`Super + Space`). Bet ją taip pat galite valdyti per `omarchy` CLI. Tai ypač naudinga, kai kartu su jumis prie pritaikymo ar konfigūravimo dirba AI agentas.

CLI turi prieigą prie visų vidinių įrankių, kurie naudojami ir per meniu, ir kitais būdais. Viską, kas prieinama, galite pamatyti terminale paleidę `omarchy`.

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

Diagnostikai paleiskite tiesiogiai `omarchy-debug --no-sudo --print`. Jis atspausdina diagnostiką ir įrašo `/tmp/omarchy-debug.log` neprašydamas sudo, įskaitant tuos atvejus, kai diegiami paketai ir `omarchy debug` gali nepavykti su klaida „Unknown Omarchy command“.

Ir galite giliau pasinerti į kiekvieną grupę:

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

Kiekviena komanda taip pat priima `--help`, nesvarbu, ar klausiate visos grupės (`omarchy capture --help`), ar vienos komandos (`omarchy capture screenshot --help`).

### Meniu atidarymas iš terminalo

Omarchy meniu taip pat galima valdyti skriptais, o tai patogu jūsų pačių klavišų susiejimams. `omarchy menu` atidaro jį nuo šaknies, o jūs galite iš karto pereiti prie bet kurio medžio taško jį įvardydami: `omarchy menu summon appearance.theme` nukelia tiesiai į temų pasirinkimą, `omarchy menu toggle system` atidaro sistemos meniu ir vėl jį uždaro, jei jis jau atidarytas, o `omarchy menu close` jį paslepia.
