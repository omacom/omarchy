# Omarchy CLI

Omarchy parasti vada ar karstajiem taustiņiem un Omarchy izvēlni (`Super + Space`). Taču to var vadīt arī ar `omarchy` CLI. Tas ir īpaši noderīgi, kad kopā ar tevi pie pielāgošanas vai konfigurēšanas strādā AI aģents.

CLI ir piekļuve visiem iekšējiem rīkiem, kurus izmanto gan izvēlnē, gan citur. Visu pieejamo vari apskatīt, terminālī palaižot `omarchy`.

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

Diagnostikai palaid tieši `omarchy-debug --no-sudo --print`. Tas izvada diagnostiku un raksta `/tmp/omarchy-debug.log`, neprasot sudo, tostarp pakotņu instalēšanas gadījumos, kur `omarchy debug` var neizdoties ar "Unknown Omarchy command".

Un katru grupu vari izpētīt arī dziļāk:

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

Katrai komandai der arī `--help`, neatkarīgi no tā, vai jautā visai grupai (`omarchy capture --help`) vai vienai komandai (`omarchy capture screenshot --help`).

### Izvēlnes atvēršana no termināļa

Omarchy izvēlni var arī skriptēt, kas noder tavām pašai taustiņu sasaistēm. `omarchy menu` to atver saknē, un vari pāriet tieši uz jebkuru vietu kokā, nosaucot to: `omarchy menu summon appearance.theme` aizved tieši uz motīvu atlasītāju, `omarchy menu toggle system` atver sistēmas izvēlni un aizver to atkal, ja tā jau ir atvērta, un `omarchy menu close` to aizver.
