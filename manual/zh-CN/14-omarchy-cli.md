# Omarchy CLI

Omarchy 通常通过快捷键和 Omarchy 菜单 (`Super + Space`) 来控制。但你也可以通过 `omarchy` CLI 来控制它。当你让 AI agent 协助你进行自定义或配置时，这一点尤其有用。

该 CLI 可以访问菜单及其他方式所使用的全部内部工具。在终端中运行 `omarchy`，即可查看所有可用内容。

它大致如下所示：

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

如需诊断，请直接运行 `omarchy-debug --no-sudo --print`。它会打印诊断信息并写入 `/tmp/omarchy-debug.log`，且不会提示输入 sudo，包括在软件包安装场景下也是如此；在这些场景中，`omarchy debug` 可能会失败并显示 "Unknown Omarchy command"。

你还可以深入查看每个分组：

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

每个命令同样支持 `--help`，无论你查询的是整个分组 (`omarchy capture --help`) 还是单个命令 (`omarchy capture screenshot --help`)。

### 从终端打开菜单

Omarchy 菜单也可以通过脚本调用，这对你自定义键绑定很方便。`omarchy menu` 会在根层级打开它，你还可以通过命名直接跳转到树中的任意位置：`omarchy menu summon appearance.theme` 会直接进入主题选择器，`omarchy menu toggle system` 会打开系统菜单，如果它已经打开则再次关闭它，而 `omarchy menu close` 则会将其收起。
