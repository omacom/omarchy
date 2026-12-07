# Ang utos na omarchy

Karaniwang kinokontrol ang Omarchy sa pamamagitan ng mga hotkey at ng menu ng Omarchy (`Super + Space`). Ngunit ang lahat ng ginagawa nila ay isa ring utos na maaari mong i-type sa terminal: `omarchy`, ang CLI (command-line interface) ng Omarchy. Partikular itong kapaki-pakinabang para sa mga script, para sa sarili mong mga hotkey, at kapag may AI agent kang katrabaho sa pag-customize o pag-configure.

Makikita mo ang lahat ng available sa pamamagitan ng pagpapatakbo ng `omarchy` sa terminal.

Ganito ang hitsura nito:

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

At maaari kang sumisid nang mas malalim sa bawat grupo:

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

Inililista rin ng tunay na output ang mga opsyon na tinatanggap ng bawat utos.

Tinatanggap din ng bawat utos ang `--help`, hilingin mo man ito sa isang buong grupo (`omarchy capture --help`) o sa isang utos lang (`omarchy capture screenshot --help`).

### Pagbubukas ng menu mula sa terminal

Nasascript din ang menu ng Omarchy, na madaling gamitin para sa sarili mong mga hotkey. Binubuksan ito ng `omarchy menu` sa root, at maaari kang tumalon nang diretso sa anumang punto sa tree sa pamamagitan ng pagtukoy dito: dumidiretso ang `omarchy menu summon appearance.theme` sa theme picker, binubuksan ng `omarchy menu toggle system` ang system menu at isinasara itong muli kung nakabukas na ito, at inililigpit ito ng `omarchy menu close`.

### Mga diagnostic

Patakbuhin ang `omarchy debug --no-sudo --print` upang i-print ang mga diagnostic at isulat ang `/tmp/omarchy-debug.log` nang walang sudo prompt. Tingnan ang [pag-troubleshoot](50-troubleshooting.md) para sa karagdagang impormasyon.
