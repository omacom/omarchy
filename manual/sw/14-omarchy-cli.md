# Omarchy CLI

Omarchy kwa kawaida hudhibitiwa kupitia vitufe vya mkato na menyu ya Omarchy (`Super + Space`). Lakini unaweza pia kuidhibiti kupitia CLI ya `omarchy`. Hii ni muhimu hasa unapokuwa na wakala wa AI anayefanya kazi nawe katika ubinafsishaji au usanidi.

CLI ina ufikiaji wa zana zote za ndani zinazotumika kupitia menyu na vinginevyo. Unaweza kuona kila kitu kinachopatikana kwa kuendesha `omarchy` kwenye terminal.

Inaonekana hivi:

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

Kwa uchunguzi, endesha `omarchy-debug --no-sudo --print` moja kwa moja. Inachapisha uchunguzi na kuandika `/tmp/omarchy-debug.log` bila kuomba sudo, ikiwemo kwenye usakinishaji wa vifurushi ambapo `omarchy debug` inaweza kushindwa kwa "Unknown Omarchy command".

Na unaweza kuingia kwa undani zaidi kwenye kila kikundi:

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

Kila amri pia inakubali `--help`, iwe unauliza kikundi kizima (`omarchy capture --help`) au amri moja (`omarchy capture screenshot --help`).

### Kufungua menyu kutoka kwenye terminal

Menyu ya Omarchy pia inaweza kuendeshwa kwa skripti, jambo ambalo ni muhimu kwa ufungaji wako wa vitufe. `omarchy menu` inaifungua kuanzia mizizi, na unaweza kuruka moja kwa moja hadi sehemu yoyote ya mti kwa kuitaja: `omarchy menu summon appearance.theme` inaenda moja kwa moja kwenye kichagua mandhari, `omarchy menu toggle system` inafungua menyu ya mfumo na kuifunga tena ikiwa tayari iko wazi, na `omarchy menu close` inaiondoa.
