# Komanda omarchy

Omarchy parasti pārvalda ar karstajiem taustiņiem un Omarchy izvēlni (`Super + Space`). Bet viss, ko tie dara, ir arī komanda, ko vari ierakstīt terminālī: `omarchy`, Omarchy CLI (command-line interface). Tas ir īpaši noderīgi skriptiem, saviem karstajiem taustiņiem un tad, kad kopā ar tevi pie pielāgošanas vai konfigurēšanas strādā AI agents.

Visu pieejamo vari redzēt, terminālī palaižot `omarchy`.

Tas izskatās aptuveni šādi:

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

Un vari iedziļināties katrā grupā:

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

Īstajā izvadē ir norādītas arī opcijas, ko katra komanda pieņem.

Arī katra komanda pieņem `--help`, neatkarīgi no tā, vai jautā par veselu grupu (`omarchy capture --help`) vai vienu komandu (`omarchy capture screenshot --help`).

### Izvēlnes atvēršana no termināļa

Omarchy izvēlni var arī skriptēt, kas noder saviem karstajiem taustiņiem. `omarchy menu` atver to saknē, un vari pāriet tieši uz jebkuru punktu kokā, to nosaucot: `omarchy menu summon appearance.theme` ved tieši uz tēmu atlasītāju, `omarchy menu toggle system` atver sistēmas izvēlni un atkal to aizver, ja tā jau ir atvērta, un `omarchy menu close` to aizver.

### Diagnostika

Palaid `omarchy debug --no-sudo --print`, lai izdrukātu diagnostiku un ierakstītu `/tmp/omarchy-debug.log` bez sudo pieprasījuma. Vairāk skatī [problēmu novēršana](50-troubleshooting.md).
