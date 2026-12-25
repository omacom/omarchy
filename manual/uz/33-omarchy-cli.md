# omarchy buyrug‘i

Omarchy odatda tezkor tugmalar va Omarchy menyusi (`Super + Space`) orqali boshqariladi. Ammo ular bajaradigan har bir amal terminalda yozishingiz mumkin bo‘lgan buyruq hamdir: `omarchy`, Omarchy’ning CLI (buyruq qatori interfeysi). Bu ayniqsa skriptlar uchun, o‘zingizning tezkor tugmalaringiz uchun va moslashtirish yoki konfiguratsiya ustida AI agent bilan birga ishlayotganingizda qulay.

Mavjud hamma narsani terminalda `omarchy` buyrug‘ini ishga tushirib ko‘rishingiz mumkin.

U taxminan shunday ko‘rinadi:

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

Va har bir guruhni yanada chuqurroq o‘rganishingiz mumkin:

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

Haqiqiy chiqish har bir buyruq qabul qiladigan parametrlarni ham sanab o‘tadi.

Har bir buyruq `--help` ni ham qabul qiladi, xoh butun guruhni so‘rang (`omarchy capture --help`), xoh bitta buyruqni so‘rang (`omarchy capture screenshot --help`).

### Menyuni terminaldan ochish

Omarchy menyusini ham skript orqali boshqarish mumkin, bu o‘zingizning tezkor tugmalaringiz uchun qulay. `omarchy menu` uni ildizdan ochadi va uni nomlash orqali daraxtdagi istalgan nuqtaga to‘g‘ridan to‘g‘ri o‘tishingiz mumkin: `omarchy menu summon theme` to‘g‘ridan to‘g‘ri tema tanlagichga o‘tadi, `omarchy menu toggle system` tizim menyusini ochadi va agar u allaqachon ochiq bo‘lsa, uni yana yopadi, `omarchy menu close` esa uni yopib qo‘yadi.

### Diagnostika

Diagnostikani chop etish va sudo so‘rovisiz `/tmp/omarchy-debug.log` faylini yozish uchun `omarchy debug --no-sudo --print` buyrug‘ini ishga tushiring. Batafsil ma’lumot uchun [muammolarni bartaraf etish](50-troubleshooting.md) sahifasiga qarang.
