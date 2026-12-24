# omarchy کمانڈ

Omarchy عام طور پر ہاٹ کیز اور Omarchy مینو (`Super + Space`) کے ذریعے کنٹرول کیا جاتا ہے۔ لیکن وہ جو کچھ بھی کرتے ہیں، وہ سب ایک کمانڈ بھی ہے جسے آپ ٹرمینل میں ٹائپ کر سکتے ہیں: `omarchy`، Omarchy کی CLI (command-line interface)۔ یہ خاص طور پر اسکرپٹس کے لیے، آپ کی اپنی ہاٹ کیز کے لیے، اور اس وقت مفید ہے جب آپ کسی AI agent سے حسبِ منشا تبدیلی یا ترتیب پر اپنے ساتھ کام کروا رہے ہوں۔

آپ ٹرمینل میں `omarchy` چلا کر دستیاب ہر چیز دیکھ سکتے ہیں۔

یہ کچھ اس طرح نظر آتا ہے:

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

اور آپ ہر گروپ میں مزید گہرائی تک جا سکتے ہیں:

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

اصل آؤٹ پٹ میں ہر کمانڈ کے اختیارات بھی درج ہوتے ہیں۔

ہر کمانڈ `--help` بھی لیتی ہے، خواہ آپ پورے گروپ کے بارے میں پوچھیں (`omarchy capture --help`) یا ایک ہی کمانڈ کے بارے میں (`omarchy capture screenshot --help`)۔

### ٹرمینل سے مینو کھولنا

Omarchy مینو کو بھی اسکرپٹ کے ذریعے چلایا جا سکتا ہے، جو آپ کی اپنی ہاٹ کیز کے لیے کارآمد ہے۔ `omarchy menu` اسے جڑ سے کھولتا ہے، اور آپ اس کا نام بتا کر درخت کے کسی بھی مقام پر سیدھا جا سکتے ہیں: `omarchy menu summon appearance.theme` سیدھا تھیم منتخب کرنے والے حصے پر لے جاتا ہے، `omarchy menu toggle system` سسٹم مینو کھولتا ہے اور اگر وہ پہلے سے کھلا ہو تو اسے دوبارہ بند کر دیتا ہے، اور `omarchy menu close` اسے ہٹا دیتا ہے۔

### تشخیص

تشخیصی معلومات پرنٹ کرنے اور sudo کے اشارے کے بغیر `/tmp/omarchy-debug.log` لکھنے کے لیے `omarchy debug --no-sudo --print` چلائیں۔ مزید کے لیے [خرابیوں کا حل](50-troubleshooting.md) دیکھیں۔
