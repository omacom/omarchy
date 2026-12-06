# Команда omarchy

Omarchy зазвичай керується через гарячі клавіші та меню Omarchy (`Super + Space`). Але все, що вони роблять, — це також команда, яку можна ввести в терміналі: `omarchy`, CLI (інтерфейс командного рядка) Omarchy. Це особливо стане в пригоді для скриптів, для власних гарячих клавіш і коли AI-агент допомагає вам із кастомізацією чи конфігурацією.

Побачити все доступне можна, запустивши `omarchy` у терміналі.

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

І можна заглибитися в кожну групу:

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

Кожна команда також приймає `--help`, чи то для цілої групи (`omarchy capture --help`), чи то для окремої команди (`omarchy capture screenshot --help`).

### Відкриття меню з термінала

Меню Omarchy також можна викликати зі скриптів, що зручно для власних гарячих клавіш. `omarchy menu` відкриває його в корені, а можна одразу перейти до будь-якого місця в дереві, назвавши його: `omarchy menu summon appearance.theme` одразу відкриває вибір теми, `omarchy menu toggle system` відкриває системне меню і закриває його знову, якщо воно вже відкрите, а `omarchy menu close` ховає його.

### Діагностика

Запустіть `omarchy debug --no-sudo --print`, щоб вивести діагностику та записати `/tmp/omarchy-debug.log` без запиту sudo. Докладніше див. у розділі [усунення несправностей](50-troubleshooting.md).
