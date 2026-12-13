# Kommandot omarchy

Omarchy styrs vanligtvis via snabbtangenterna och Omarchy-menyn (`Super + Space`). Men allt de gör är också ett kommando du kan skriva i terminalen: `omarchy`, Omarchys CLI (command-line interface). Detta är särskilt användbart för skript, för dina egna snabbtangenter och när du låter en AI-agent arbeta tillsammans med dig med anpassning eller konfiguration.

Du kan se allt som är tillgängligt genom att köra `omarchy` i terminalen.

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

Och du kan gå djupare in i varje grupp:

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

Den verkliga utdatan listar också de alternativ som varje kommando tar.

Varje kommando tar också `--help`, oavsett om du frågar en hel grupp (`omarchy capture --help`) eller ett enskilt kommando (`omarchy capture screenshot --help`).

### Öppna menyn från terminalen

Omarchy-menyn går också att styra med skript, vilket är praktiskt för dina egna snabbtangenter. `omarchy menu` öppnar den vid roten, och du kan hoppa direkt till valfri punkt i trädet genom att namnge den: `omarchy menu summon appearance.theme` går direkt till temaväljaren, `omarchy menu toggle system` öppnar systemmenyn och stänger den igen om den redan är uppe, och `omarchy menu close` stänger den.

### Diagnostik

Kör `omarchy debug --no-sudo --print` för att skriva ut diagnostik och skriva `/tmp/omarchy-debug.log` utan en sudo-prompt. Se [felsökning](50-troubleshooting.md) för mer.
