# Příkaz omarchy

Omarchy se obvykle ovládá pomocí klávesových zkratek a nabídky Omarchy (`Super + Space`). Všechno, co dělají, je ale také příkaz, který můžete zadat v terminálu: `omarchy`, CLI Omarchy (rozhraní příkazového řádku). To se hodí zejména pro skripty, pro vaše vlastní klávesové zkratky a když s vámi na úpravách nebo konfiguraci pracuje AI agent.

Vše, co je k dispozici, si můžete zobrazit spuštěním příkazu `omarchy` v terminálu.

Vypadá to nějak takto:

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

A u každé skupiny můžete jít více do hloubky:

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

Skutečný výstup také uvádí volby, které každý příkaz přijímá.

Každý příkaz také přijímá `--help`, ať už se zeptáte na celou skupinu (`omarchy capture --help`), nebo na jeden příkaz (`omarchy capture screenshot --help`).

### Otevření nabídky z terminálu

Nabídka Omarchy je také skriptovatelná, což se hodí pro vaše vlastní klávesové zkratky. Příkaz `omarchy menu` ji otevře v kořenu a zadáním názvu můžete přejít rovnou na libovolné místo ve stromu: `omarchy menu summon appearance.theme` přejde přímo do výběru motivu, `omarchy menu toggle system` otevře systémovou nabídku a znovu ji zavře, pokud je už otevřená, a `omarchy menu close` ji zavře.

### Diagnostika

Spuštěním příkazu `omarchy debug --no-sudo --print` vytisknete diagnostiku a zapíšete `/tmp/omarchy-debug.log` bez výzvy sudo. Další informace najdete v části [řešení potíží](50-troubleshooting.md).
