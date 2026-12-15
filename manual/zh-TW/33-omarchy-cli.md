# omarchy 指令

Omarchy 通常透過熱鍵和 Omarchy 選單（`Super + Space`）來控制。但它們所做的一切，也都是你可以在終端機中輸入的指令：`omarchy`，也就是 Omarchy 的 CLI（command-line interface）。這在撰寫腳本、使用你自己的熱鍵，以及讓 AI agent 協助你進行客製化或設定時，特別好用。

在終端機中執行 `omarchy`，就可以看到所有可用的內容。

它看起來大致像這樣：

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

而你可以深入查看每個群組：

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

實際的輸出還會列出每個指令所接受的選項。

每個指令也都接受 `--help`，無論你是詢問整個群組（`omarchy capture --help`）還是單一指令（`omarchy capture screenshot --help`）。

### 從終端機開啟選單

Omarchy 選單同樣可以透過腳本控制，這對設定你自己的熱鍵來說很方便。`omarchy menu` 會從根目錄開啟選單，而且你只要指定名稱，就能直接跳到樹狀結構中的任何位置：`omarchy menu summon appearance.theme` 會直接前往主題選擇器，`omarchy menu toggle system` 會開啟系統選單，若選單已開啟則會將其關閉，而 `omarchy menu close` 則會將選單收起來。

### 診斷

執行 `omarchy debug --no-sudo --print` 即可印出診斷資訊並寫入 `/tmp/omarchy-debug.log`，且不會出現 sudo 提示。如需更多資訊，請參閱[疑難排解](50-troubleshooting.md)。
