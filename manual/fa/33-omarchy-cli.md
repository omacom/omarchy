# دستور omarchy

Omarchy معمولاً از طریق کلیدهای میانبر و منوی Omarchy ‏(`Super + Space`) کنترل می‌شود. اما هر کاری که آن‌ها انجام می‌دهند، یک دستور هم هست که می‌توانید در ترمینال تایپ کنید: `omarchy`، رابط خط فرمان (CLI) ‏Omarchy. این به‌ویژه برای اسکریپت‌ها، برای کلیدهای میانبر خودتان، و وقتی یک ایجنت هوش مصنوعی را برای کمک در شخصی‌سازی یا پیکربندی در کنار خود دارید، مفید است.

می‌توانید با اجرای `omarchy` در ترمینال، همه چیزهای موجود را ببینید.

چیزی شبیه به این است:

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

و می‌توانید در هر گروه عمیق‌تر شوید:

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

خروجی واقعی همچنین گزینه‌هایی را که هر دستور می‌گیرد، فهرست می‌کند.

هر دستور `--help` را هم می‌گیرد، چه از یک گروه کامل بپرسید (`omarchy capture --help`) و چه از یک دستور تکی (`omarchy capture screenshot --help`).

### باز کردن منو از ترمینال

منوی Omarchy قابل اسکریپت‌نویسی هم هست، که برای کلیدهای میانبر خودتان به کار می‌آید. `omarchy menu` آن را از ریشه باز می‌کند، و می‌توانید با نام بردن از هر نقطه‌ای در درخت، مستقیم به همان‌جا بروید: `omarchy menu summon appearance.theme` مستقیم به انتخاب‌گر تم می‌رود، `omarchy menu toggle system` منوی سیستم را باز می‌کند و اگر از قبل باز باشد، دوباره آن را می‌بندد، و `omarchy menu close` آن را کنار می‌گذارد.

### عیب‌یابی و تشخیص

`omarchy debug --no-sudo --print` را اجرا کنید تا اطلاعات تشخیصی چاپ شود و `/tmp/omarchy-debug.log` بدون درخواست sudo نوشته شود. برای اطلاعات بیشتر [عیب‌یابی](50-troubleshooting.md) را ببینید.
