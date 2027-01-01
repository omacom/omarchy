# omarchy 命令

Omarchy 通常通过快捷键和 Omarchy 菜单（`Super + Space`）来控制。但它们所做的一切，也都是你可以在终端中输入的命令：`omarchy`，也就是 Omarchy 的 CLI（command-line interface）。这对脚本、你自己的快捷键，以及当你让 AI agent 陪你一起做定制或配置时，特别有帮助。

通过在终端中运行 `omarchy`，你可以看到所有可用的内容。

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

而且你可以深入查看每个分组：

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

实际输出还会列出每个命令所接受的选项。

每个命令也都接受 `--help`，无论你查询的是整个分组（`omarchy capture --help`）还是单个命令（`omarchy capture screenshot --help`）。

### 从终端打开菜单

Omarchy 菜单也可以通过脚本调用，这对你自己的快捷键很方便。`omarchy menu` 会在根层级打开它，你还可以通过命名直接跳转到树中的任意位置：`omarchy menu summon theme` 会直接进入主题选择器，`omarchy menu toggle system` 会打开系统菜单，如果它已经打开则再次关闭它，而 `omarchy menu close` 会将它收起。

### 诊断

运行 `omarchy debug --no-sudo --print` 可以打印诊断信息并写入 `/tmp/omarchy-debug.log`，且不会出现 sudo 提示。更多信息请参阅[故障排查](50-troubleshooting.md)。
