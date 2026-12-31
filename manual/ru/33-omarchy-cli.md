# Команда omarchy

Обычно Omarchy управляется через горячие клавиши и меню Omarchy (`Super + Space`). Но всё, что они делают, — это также команда, которую можно ввести в терминале: `omarchy`, CLI (интерфейс командной строки) Omarchy. Это особенно полезно для скриптов, для ваших собственных горячих клавиш и когда вы работаете с ИИ-агентом над кастомизацией или настройкой конфигурации.

Посмотреть всё, что доступно, можно, выполнив `omarchy` в терминале.

Выглядит это примерно так:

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

И можно углубиться в каждую группу:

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

В реальном выводе также перечислены параметры, которые принимает каждая команда.

Каждая команда тоже принимает `--help`, независимо от того, спрашиваете ли вы целую группу (`omarchy capture --help`) или отдельную команду (`omarchy capture screenshot --help`).

### Открытие меню из терминала

Меню Omarchy тоже можно вызывать из скриптов, что удобно для ваших собственных горячих клавиш. `omarchy menu` открывает его в корне, и вы можете прыгнуть сразу к любому пункту дерева, назвав его: `omarchy menu summon theme` сразу переходит к выбору темы, `omarchy menu toggle system` открывает системное меню и снова закрывает его, если оно уже открыто, а `omarchy menu close` убирает его.

### Диагностика

Выполните `omarchy debug --no-sudo --print`, чтобы вывести диагностику и записать `/tmp/omarchy-debug.log` без запроса sudo. Подробнее см. в разделе [устранение неполадок](50-troubleshooting.md).
