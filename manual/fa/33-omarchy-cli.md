# Omarchy CLI

Omarchy معمولاً از طریق کلیدهای میانبر و منوی Omarchy (`Super + Space`) کنترل می‌شود. اما می‌توانید آن را از طریق CLIِ `omarchy` هم کنترل کنید. این به‌ویژه زمانی مفید است که یک ایجنت هوش مصنوعی را برای کمک به شخصی‌سازی یا پیکربندی در کنار خود به کار گرفته‌اید.

این CLI به همه ابزارهای داخلی‌ای دسترسی دارد که هم از طریق منو و هم به روش‌های دیگر استفاده می‌شوند. با اجرای `omarchy` در ترمینال می‌توانید همه چیزهای موجود را ببینید.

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

برای عیب‌یابی، `omarchy-debug --no-sudo --print` را مستقیماً اجرا کنید. این دستور اطلاعات عیب‌یابی را چاپ می‌کند و بدون درخواست sudo، `/tmp/omarchy-debug.log` را می‌نویسد؛ از جمله در نصب بسته‌ها که در آن‌ها `omarchy debug` ممکن است با «Unknown Omarchy command» شکست بخورد.

و می‌توانید در هر گروه عمیق‌تر شوید:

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

هر فرمان `--help` را هم می‌پذیرد، چه از یک گروه کامل بپرسید (`omarchy capture --help`) و چه از یک فرمان واحد (`omarchy capture screenshot --help`).

### باز کردن منو از ترمینال

منوی Omarchy هم قابل اسکریپت‌نویسی است، که برای میانبرهای صفحه‌کلید خودتان به کار می‌آید. `omarchy menu` آن را از ریشه باز می‌کند و می‌توانید با نام بردن از هر نقطه‌ای از درخت، مستقیم به همان‌جا بروید: `omarchy menu summon appearance.theme` مستقیم به انتخاب‌گر تم می‌رود، `omarchy menu toggle system` منوی سیستم را باز می‌کند و اگر از قبل باز باشد دوباره آن را می‌بندد و `omarchy menu close` آن را کنار می‌گذارد.
