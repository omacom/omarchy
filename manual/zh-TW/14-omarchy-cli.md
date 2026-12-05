# Omarchy CLI

Omarchy 通常是透過快速鍵與 Omarchy 選單（`Super + Space`）來操作，但你也可以透過 `omarchy` CLI 來控制它。當你讓 AI agent 協助你進行自訂或設定時，這會特別有幫助。

此 CLI 可以存取所有內部工具，這些工具同時也會透過選單及其他方式使用。你可以在終端機執行 `omarchy`，查看所有可用的內容。

畫面看起來大概像這樣：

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

如需診斷，請直接執行 `omarchy-debug --no-sudo --print`。它會印出診斷資訊並寫入 `/tmp/omarchy-debug.log`，且不會提示輸入 sudo，包括在套件安裝時 `omarchy debug` 可能會以「Unknown Omarchy command」失敗的情況。

你也可以深入查看每一個群組：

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

每個命令也都支援 `--help`，無論你查詢的是整個群組（`omarchy capture --help`）還是單一命令（`omarchy capture screenshot --help`）。

### 從終端機開啟選單

Omarchy 選單也可以透過腳本操作，這對你自訂的鍵盤綁定很方便。`omarchy menu` 會在根目錄開啟它，你也可以直接指定名稱跳到樹狀結構中的任一位置：`omarchy menu summon appearance.theme` 會直接前往主題選擇器，`omarchy menu toggle system` 會開啟系統選單，若已經開啟則會將其關閉，而 `omarchy menu close` 則會將它收起來。
