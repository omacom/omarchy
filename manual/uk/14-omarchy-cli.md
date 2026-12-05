# Omarchy CLI

Omarchy зазвичай керують через гарячі клавіші та меню Omarchy (`Super + Space`). Але нею також можна керувати через CLI `omarchy`. Це особливо корисно, коли AI-агент допомагає вам із налаштуванням або конфігурацією.

CLI має доступ до всіх внутрішніх інструментів, які використовуються як через меню, так і в інший спосіб. Ви можете побачити все доступне, запустивши `omarchy` в терміналі.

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

Для діагностики запускайте `omarchy-debug --no-sudo --print` напряму. Він виводить діагностику та записує `/tmp/omarchy-debug.log` без запиту sudo, зокрема й у разі встановлення пакетів, коли `omarchy debug` може завершитися помилкою "Unknown Omarchy command".

І ви можете глибше зануритися в кожну групу:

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

Кожна команда також приймає `--help`, незалежно від того, запитуєте ви цілу групу (`omarchy capture --help`) чи окрему команду (`omarchy capture screenshot --help`).

### Відкриття меню з термінала

Меню Omarchy також можна керувати через скрипти, що зручно для ваших власних прив'язок клавіш. `omarchy menu` відкриває його в корені, а ви можете перейти одразу до будь-якої точки дерева, назвавши її: `omarchy menu summon appearance.theme` веде прямо до вибору теми, `omarchy menu toggle system` відкриває системне меню та знову закриває його, якщо воно вже відкрите, а `omarchy menu close` прибирає його.
