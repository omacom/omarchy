# `omarchy`-skipunin

Omarchy er venjulega stjórnað með flýtilyklunum og Omarchy-valmyndinni (`Super + Space`). En allt sem þau gera er líka skipun sem þú getur slegið inn í terminal: `omarchy`, CLI (command-line interface) Omarchy. Þetta er sérstaklega gagnlegt fyrir skriptur, fyrir þína eigin flýtilykla og þegar þú lætur gervigreindaragent vinna með þér að sérstillingum eða uppsetningu.

Þú getur séð allt sem er í boði með því að keyra `omarchy` í terminal.

Það lítur einhvern veginn svona út:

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

Og þú getur kafað dýpra í hvern hóp:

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

Raunverulega úttakið telur líka upp þá valkosti sem hver skipun tekur.

Sérhver skipun tekur líka `--help`, hvort sem þú spyrð um heilan hóp (`omarchy capture --help`) eða eina skipun (`omarchy capture screenshot --help`).

### Að opna valmyndina úr terminal

Omarchy-valmyndin er líka skriptanleg, sem kemur sér vel fyrir þína eigin flýtilykla. `omarchy menu` opnar hana við rótina og þú getur hoppað beint á hvaða punkt sem er í trénu með því að nefna hann: `omarchy menu summon appearance.theme` fer beint í þemavalið, `omarchy menu toggle system` opnar kerfisvalmyndina og lokar henni aftur ef hún er þegar opin og `omarchy menu close` felur hana.

### Greining

Keyrðu `omarchy debug --no-sudo --print` til að prenta greiningarupplýsingar og skrifa `/tmp/omarchy-debug.log` án sudo-beiðni. Sjá [bilanaleit](50-troubleshooting.md) fyrir meira.
