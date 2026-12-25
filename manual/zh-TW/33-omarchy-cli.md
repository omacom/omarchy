# omarchy 指令

Omarchy 通常是透過快捷鍵和 Omarchy 選單 (`Super + Space`) 來控制。但它們所做的一切，其實也都是你可以在終端機中輸入的指令：`omarchy`，也就是 Omarchy 的 CLI (command-line interface)。這在撰寫腳本、設定你自己的快捷鍵，以及讓 AI agent 協助你進行客製化或設定時，特別有幫助。

你可以透過在終端機中執行 `omarchy`，來查看所有可用的功能。

看起來大概會像這樣：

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

而且你可以針對每個群組深入查看：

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

實際輸出還會列出每個指令可接受的選項。

每個指令也都支援 `--help`，不論你查詢的是整個群組 (`omarchy capture --help`) 還是單一指令 (`omarchy capture screenshot --help`)。

### 從終端機開啟選單

Omarchy 選單同樣可以透過指令碼來控制，這對於設定你自己的快捷鍵非常方便。`omarchy menu` 會從根目錄開啟選單，而你只要指定名稱，就可以直接跳到選單樹中的任一位置：`omarchy menu summon theme` 會直接進入主題選擇器，`omarchy menu toggle system` 會開啟系統選單，若已開啟則會將它關閉，而 `omarchy menu close` 則會將它收起。

### 診斷

執行 `omarchy debug --no-sudo --print` 即可列印診斷資訊，並寫入 `/tmp/omarchy-debug.log`，且不會跳出 sudo 提示。詳情請參閱 [故障排除](50-troubleshooting.md)。
