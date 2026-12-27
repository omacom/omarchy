# Lệnh omarchy

Omarchy thường được điều khiển qua các phím tắt và menu Omarchy (`Super + Space`). Nhưng mọi thứ chúng làm cũng đều là một lệnh bạn có thể gõ trong terminal: `omarchy`, CLI (command-line interface) của Omarchy. Điều này đặc biệt hữu ích cho các script, cho phím tắt riêng của bạn, và khi bạn đang để một AI agent làm việc cùng bạn về tùy chỉnh hoặc cấu hình.

Bạn có thể xem mọi thứ có sẵn bằng cách chạy `omarchy` trong terminal.

Nó trông đại khái như thế này:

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

Và bạn có thể đi sâu hơn vào từng nhóm:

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

Đầu ra thực tế cũng liệt kê các tùy chọn mà mỗi lệnh nhận.

Mọi lệnh cũng đều nhận `--help`, dù bạn hỏi cả một nhóm (`omarchy capture --help`) hay một lệnh đơn lẻ (`omarchy capture screenshot --help`).

### Mở menu từ terminal

Menu Omarchy cũng có thể dùng trong script, điều này rất tiện cho các phím tắt riêng của bạn. `omarchy menu` mở nó ở gốc, và bạn có thể nhảy thẳng tới bất kỳ điểm nào trong cây bằng cách gọi tên nó: `omarchy menu summon theme` đi thẳng tới bộ chọn theme, `omarchy menu toggle system` mở menu hệ thống và đóng lại nếu nó đang mở, và `omarchy menu close` cất nó đi.

### Chẩn đoán

Chạy `omarchy debug --no-sudo --print` để in thông tin chẩn đoán và ghi `/tmp/omarchy-debug.log` mà không cần lời nhắc sudo. Xem [khắc phục sự cố](50-troubleshooting.md) để biết thêm.
