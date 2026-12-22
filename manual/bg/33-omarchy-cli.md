# Командата omarchy

Omarchy обикновено се управлява чрез клавишните комбинации и менюто на Omarchy (`Super + Space`). Но всичко, което те правят, е и команда, която можете да въведете в терминала: `omarchy`, CLI на Omarchy (интерфейс на командния ред). Това е особено полезно за скриптове, за собствените ви клавишни комбинации и когато AI агент работи с вас по персонализиране или конфигуриране.

Можете да видите всичко налично, като изпълните `omarchy` в терминала.

Изглежда приблизително така:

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

И можете да навлезете по-дълбоко във всяка група:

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

Истинският изход изброява и опциите, които приема всяка команда.

Всяка команда приема и `--help`, независимо дали питате цяла група (`omarchy capture --help`) или отделна команда (`omarchy capture screenshot --help`).

### Отваряне на менюто от терминала

Менюто на Omarchy също може да се управлява чрез скриптове, което е удобно за собствените ви клавишни комбинации. `omarchy menu` го отваря в корена, а можете да прескочите направо до всяка точка в дървото, като я посочите: `omarchy menu summon appearance.theme` отива директно до избора на тема, `omarchy menu toggle system` отваря системното меню и го затваря отново, ако вече е отворено, а `omarchy menu close` го прибира.

### Диагностика

Изпълнете `omarchy debug --no-sudo --print`, за да отпечатате диагностика и да запишете `/tmp/omarchy-debug.log` без подкана за sudo. Вижте [отстраняване на неизправности](50-troubleshooting.md) за повече информация.
