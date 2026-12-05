# Omarchy CLI

Omarchy styrs vanligtvis via snabbtangenterna och Omarchy-menyn (`Super + Space`). Men du kan också styra det via `omarchy` CLI. Det är särskilt användbart när du låter en AI-agent arbeta tillsammans med dig med anpassning eller konfiguration.

CLI:t har tillgång till alla interna verktyg som används både via menyn och på annat sätt. Du kan se allt som finns tillgängligt genom att köra `omarchy` i terminalen.

Det ser ut ungefär så här:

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

För diagnostik kör du `omarchy-debug --no-sudo --print` direkt. Den skriver ut diagnostik och skriver `/tmp/omarchy-debug.log` utan att fråga efter sudo, även vid paketinstallationer där `omarchy debug` kan misslyckas med "Unknown Omarchy command".

Och du kan dyka djupare i varje grupp:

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

Varje kommando tar också `--help`, vare sig du frågar en hel grupp (`omarchy capture --help`) eller ett enskilt kommando (`omarchy capture screenshot --help`).

### Öppna menyn från terminalen

Omarchy-menyn går också att styra med skript, vilket är praktiskt för dina egna tangentbindningar. `omarchy menu` öppnar den i roten, och du kan hoppa direkt till vilken punkt som helst i trädet genom att namnge den: `omarchy menu summon appearance.theme` går direkt till temaväljaren, `omarchy menu toggle system` öppnar systemmenyn och stänger den igen om den redan är öppen, och `omarchy menu close` stänger den.
