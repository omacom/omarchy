# Команда omarchy

Omarchy зазвичай керується за допомогою гарячих клавіш і меню Omarchy (`Super + Space`). Але все, що вони роблять, — це також команда, яку можна ввести в терміналі: `omarchy`, CLI Omarchy (інтерфейс командного рядка). Це особливо корисно для скриптів, для ваших власних гарячих клавіш і коли AI-агент працює разом з вами над налаштуванням або конфігурацією.

Ви можете побачити все, що доступно, виконавши `omarchy` у терміналі.

Виглядає це приблизно так:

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

І ви можете заглибитися в кожну групу:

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

У реальному виводі також перелічено параметри, які приймає кожна команда.

Кожна команда також приймає `--help`, незалежно від того, чи запитуєте ви цілу групу (`omarchy capture --help`), чи окрему команду (`omarchy capture screenshot --help`).

### Відкриття меню з термінала

Меню Omarchy також можна скриптувати, що зручно для ваших власних гарячих клавіш. `omarchy menu` відкриває його в корені, і ви можете одразу перейти до будь-якої точки дерева, назвавши її: `omarchy menu summon theme` переходить одразу до вибору теми, `omarchy menu toggle system` відкриває системне меню і закриває його знову, якщо воно вже відкрите, а `omarchy menu close` ховає його.

### Діагностика

Виконайте `omarchy debug --no-sudo --print`, щоб вивести діагностику і записати `/tmp/omarchy-debug.log` без запиту sudo. Докладніше див. у розділі [усунення неполадок](50-troubleshooting.md).
