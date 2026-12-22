# Az omarchy parancs

Az Omarchyt általában a gyorsbillentyűkkel és az Omarchy menüvel (`Super + Space`) vezérled. De minden, amit ezek tesznek, egy-egy parancs is, amelyet beírhatsz a terminálba: az `omarchy`, az Omarchy CLI-je (command-line interface). Ez különösen hasznos szkriptekhez, a saját gyorsbillentyűidhez, és amikor egy AI agenttel dolgozol együtt a testreszabáson vagy a konfiguráláson.

Ha lefuttatod az `omarchy` parancsot a terminálban, mindent láthatsz, ami elérhető.

Valahogy így néz ki:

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

És minden csoportba mélyebben is beleáshatsz:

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

A valódi kimenet felsorolja az egyes parancsok által elfogadott opciókat is.

Minden parancs elfogadja a `--help` kapcsolót is, akár egy egész csoportról (`omarchy capture --help`), akár egyetlen parancsról (`omarchy capture screenshot --help`) kérdezel.

### A menü megnyitása a terminálból

Az Omarchy menü is szkriptelhető, ami jól jön a saját gyorsbillentyűidhez. Az `omarchy menu` a gyökérnél nyitja meg, és a fa bármely pontjára egyenesen odaugorhatsz, ha megnevezed: az `omarchy menu summon appearance.theme` egyenesen a témaválasztóhoz visz, az `omarchy menu toggle system` megnyitja a rendszermenüt, és újra bezárja, ha már nyitva van, az `omarchy menu close` pedig eltünteti.

### Diagnosztika

Futtasd az `omarchy debug --no-sudo --print` parancsot a diagnosztika kiírásához és a `/tmp/omarchy-debug.log` megírásához sudo prompt nélkül. További részletekért lásd a [hibaelhárítás](50-troubleshooting.md) oldalt.
