# Amri ya omarchy

Omarchy kwa kawaida hudhibitiwa kupitia vitufe vya mkato na menyu ya Omarchy (`Super + Space`). Lakini kila kitu wanachofanya pia ni amri unayoweza kuandika kwenye terminal: `omarchy`, CLI (command-line interface) ya Omarchy. Hii ni muhimu hasa kwa skripti, kwa vitufe vyako mwenyewe vya mkato, na unapokuwa na wakala wa AI anayefanya kazi nawe kwenye ubinafsishaji au usanidi.

Unaweza kuona kila kitu kilichopo kwa kuendesha `omarchy` kwenye terminal.

Inaonekana kitu kama hiki:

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

Na unaweza kuchimba zaidi kwenye kila kikundi:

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

Matokeo halisi pia huorodhesha chaguo ambazo kila amri inakubali.

Kila amri pia inakubali `--help`, iwe unauliza kikundi kizima (`omarchy capture --help`) au amri moja tu (`omarchy capture screenshot --help`).

### Kufungua menyu kutoka kwenye terminal

Menyu ya Omarchy pia inaweza kuendeshwa kwa skripti, jambo ambalo ni muhimu kwa vitufe vyako mwenyewe vya mkato. `omarchy menu` huifungua kwenye mzizi, na unaweza kuruka moja kwa moja hadi sehemu yoyote kwenye mti kwa kuitaja: `omarchy menu summon theme` huenda moja kwa moja kwenye kichagua mandhari, `omarchy menu toggle system` hufungua menyu ya mfumo na kuifunga tena ikiwa tayari iko wazi, na `omarchy menu close` huifunga.

### Uchunguzi

Endesha `omarchy debug --no-sudo --print` ili kuchapisha uchunguzi na kuandika `/tmp/omarchy-debug.log` bila ombi la sudo. Tazama [utatuzi wa matatizo](50-troubleshooting.md) kwa maelezo zaidi.
