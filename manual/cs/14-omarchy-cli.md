# Omarchy CLI

Omarchy se obvykle ovládá pomocí klávesových zkratek a nabídky Omarchy (`Super + Space`). Ale můžete ji ovládat také prostřednictvím CLI `omarchy`. To je obzvlášť užitečné, když s vámi na přizpůsobení nebo konfiguraci pracuje AI agent.

CLI má přístup ke všem interním nástrojům, které se používají jak prostřednictvím nabídky, tak jinak. Vše, co je k dispozici, uvidíte spuštěním `omarchy` v terminálu.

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

Pro diagnostiku spusťte přímo `omarchy-debug --no-sudo --print`. Vypíše diagnostiku a zapíše `/tmp/omarchy-debug.log`, aniž by vyžadoval sudo, a to i při instalacích balíčků, kde `omarchy debug` může selhat s hláškou "Unknown Omarchy command".

A do každé skupiny se můžete ponořit hlouběji:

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

Každý příkaz přijímá také `--help`, ať se ptáte celé skupiny (`omarchy capture --help`), nebo jednoho příkazu (`omarchy capture screenshot --help`).

### Otevření nabídky z terminálu

Nabídku Omarchy lze také skriptovat, což se hodí pro vaše vlastní klávesové zkratky. `omarchy menu` ji otevře v kořeni a můžete skočit rovnou na libovolné místo ve stromu tím, že ho pojmenujete: `omarchy menu summon appearance.theme` přejde rovnou do výběru motivu, `omarchy menu toggle system` otevře systémovou nabídku a znovu ji zavře, pokud už je otevřená, a `omarchy menu close` ji schová.
