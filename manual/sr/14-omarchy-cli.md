# Omarchy CLI

Обично се Omarchy-јем управља преко пречица и Omarchy менија (`Super + Space`). Али њиме можете управљати и преко `omarchy` CLI-ја. Ово је нарочито корисно када вам AI агент помаже око прилагођавања или подешавања.

CLI има приступ свим интерним алатима који се користе и преко менија и на други начин. Све што је доступно можете видети покретањем команде `omarchy` у терминалу.

Изгледа отприлике овако:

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

За дијагностику, покрените директно `omarchy-debug --no-sudo --print`. Исписује дијагностику и уписује `/tmp/omarchy-debug.log` без тражења sudo лозинке, укључујући и на инсталацијама пакета где `omarchy debug` може да откаже са "Unknown Omarchy command".

А можете и детаљније да истражите сваку групу:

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

Свака команда прихвата и `--help`, било да питате целу групу (`omarchy capture --help`) или појединачну команду (`omarchy capture screenshot --help`).

### Отварање менија из терминала

Omarchy мени се такође може скриптовати, што је згодно за ваше сопствене пречице на тастатури. `omarchy menu` га отвара на корену, а можете скочити директно на било коју тачку у стаблу тако што је именујете: `omarchy menu summon appearance.theme` иде право на бирач тема, `omarchy menu toggle system` отвара системски мени и поново га затвара ако је већ отворен, а `omarchy menu close` га склања.
