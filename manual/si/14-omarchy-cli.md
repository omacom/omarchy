# Omarchy CLI

Omarchy සාමාන්‍යයෙන් පාලනය කරනුයේ hotkeys සහ Omarchy මෙනුව (`Super + Space`) හරහාය. නමුත් ඔබට එය `omarchy` CLI එක හරහාද පාලනය කළ හැකිය. ඔබ අභිරුචිකරණය හෝ වින්‍යාසය සම්බන්ධයෙන් AI agent කෙනෙකු ඔබ සමඟ වැඩ කරවන විට මෙය විශේෂයෙන් උපකාරී වේ.

මෙනුව හරහා සහ වෙනත් ආකාරවලින් භාවිතා කරන සියලුම අභ්‍යන්තර මෙවලම් වෙත CLI එකට ප්‍රවේශය ඇත. terminal එකේ `omarchy` ධාවනය කිරීමෙන් ලබා ගත හැකි සියල්ල ඔබට දැක ගත හැකිය.

එය මේ වගේ දෙයක් පෙනේ:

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

රෝග විනිශ්චය සඳහා, `omarchy-debug --no-sudo --print` කෙලින්ම ධාවනය කරන්න. එය sudo සඳහා විමසීමකින් තොරව රෝග විනිශ්චය මුද්‍රණය කර `/tmp/omarchy-debug.log` වෙත ලියයි, `omarchy debug` "Unknown Omarchy command" සමඟ අසාර්ථක විය හැකි package ස්ථාපනයන්හිදී පවා.

තවද ඔබට සෑම කාණ්ඩයක්ම ගැඹුරින් ගවේෂණය කළ හැකිය:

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

ඔබ සම්පූර්ණ කාණ්ඩයක් (`omarchy capture --help`) හෝ තනි විධානයක් (`omarchy capture screenshot --help`) විමසුවත්, සෑම විධානයක්ම `--help` ද පිළිගනී.

### terminal එකෙන් මෙනුව විවෘත කිරීම

Omarchy මෙනුව script කළ හැකි අතර, එය ඔබේම keybindings සඳහා පහසුය. `omarchy menu` එය root එකේ විවෘත කරයි, තවද එය නම් කිරීමෙන් ඔබට ගසේ ඕනෑම ස්ථානයකට කෙලින්ම පිවිසිය හැකිය: `omarchy menu summon appearance.theme` කෙලින්ම theme picker එකට යයි, `omarchy menu toggle system` system මෙනුව විවෘත කරන අතර එය දැනටමත් විවෘත නම් නැවත වසා දමයි, සහ `omarchy menu close` එය ඉවත් කරයි.
