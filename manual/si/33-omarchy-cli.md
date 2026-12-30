# omarchy විධානය

Omarchy සාමාන්‍යයෙන් පාලනය කරන්නේ hotkeys සහ Omarchy මෙනුව (`Super + Space`) හරහායි. නමුත් ඒවා කරන සියල්ලම terminal එකේ ඔබට type කළ හැකි විධානයක් ද වේ: `omarchy`, ඒ කියන්නේ Omarchy එකේ CLI (command-line interface) එකයි. Scripts සඳහා, ඔබේම hotkeys සඳහා, සහ අභිරුචිකරණය හෝ වින්‍යාසය සම්බන්ධයෙන් AI agent කෙනෙකු ඔබ සමඟ වැඩ කරවන විට මෙය විශේෂයෙන් ප්‍රයෝජනවත් වේ.

Terminal එකේ `omarchy` ධාවනය කිරීමෙන් ලබා ගත හැකි සියල්ල ඔබට බලා ගත හැකියි.

එය මේ වගේ දෙයක් ලෙස පෙනේ:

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

ඒ වගේම සෑම group එකක් ගැනම ඔබට තව දුරටත් ගැඹුරින් බැලිය හැකියි:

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

සැබෑ output එකෙහි සෑම විධානයක්ම ගන්නා options ද ලැයිස්තුගත කර ඇත.

සෑම විධානයක්ම `--help` ද ගනියි, ඔබ සම්පූර්ණ group එකක් (`omarchy capture --help`) හෝ තනි විධානයක් (`omarchy capture screenshot --help`) ඇසුවත්.

### Terminal එකෙන් මෙනුව විවෘත කිරීම

Omarchy මෙනුව script කළ හැකි දෙයක් ද වන අතර, එය ඔබේම hotkeys සඳහා පහසුයි. `omarchy menu` එය root එකේ විවෘත කරයි, ඔබට එය නම් කිරීමෙන් tree එකේ ඕනෑම ස්ථානයකට කෙලින්ම යා හැකියි: `omarchy menu summon theme` කෙලින්ම theme picker එකට යයි, `omarchy menu toggle system` system මෙනුව විවෘත කර එය දැනටමත් විවෘතව තිබේ නම් නැවත එය වසා දමයි, සහ `omarchy menu close` එය ඉවත් කරයි.

### විනිශ්චය තොරතුරු

`omarchy debug --no-sudo --print` ධාවනය කිරීමෙන් sudo prompt එකක් නොමැතිව විනිශ්චය තොරතුරු මුද්‍රණය කර `/tmp/omarchy-debug.log` වෙත ලිවිය හැකියි. වැඩි විස්තර සඳහා [දෝශ නිරාකරණය](50-troubleshooting.md) බලන්න.
