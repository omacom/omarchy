# omarchy کمانڈ

Omarchy کو عام طور پر ہاٹ کیز اور Omarchy مینیو (`Super + Space`) کے ذریعے کنٹرول کیا جاتا ہے۔ لیکن جو کچھ بھی یہ کرتے ہیں، وہ سب ایک کمانڈ بھی ہے جسے آپ ٹرمینل میں ٹائپ کر سکتے ہیں: `omarchy`، Omarchy کا CLI (command-line interface)۔ یہ خاص طور پر اسکرپٹس کے لیے، آپ کی اپنی ہاٹ کیز کے لیے، اور اس وقت مددگار ثابت ہوتا ہے جب آپ کسی AI ایجنٹ کو اپنے ساتھ تخصیص یا ترتیب پر کام کرنے میں شامل کرتے ہیں۔

آپ ٹرمینل میں `omarchy` چلا کر وہ سب کچھ دیکھ سکتے ہیں جو دستیاب ہے۔

یہ کچھ اس طرح دکھتا ہے:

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

اور آپ ہر گروپ میں مزید گہرائی میں بھی جا سکتے ہیں:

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

اصل آؤٹ پٹ میں ہر کمانڈ کے لیے دستیاب اختیارات بھی درج ہوتے ہیں۔

ہر کمانڈ `--help` بھی قبول کرتی ہے، چاہے آپ پورے گروپ (`omarchy capture --help`) سے پوچھیں یا کسی ایک کمانڈ (`omarchy capture screenshot --help`) سے۔

### ٹرمینل سے مینیو کھولنا

Omarchy مینیو کو بھی اسکرپٹ کیا جا سکتا ہے، جو آپ کی اپنی ہاٹ کیز کے لیے کارآمد ہے۔ `omarchy menu` اسے جڑ سے کھولتا ہے، اور آپ اس کا نام بتا کر درخت کے کسی بھی مقام پر سیدھا جا سکتے ہیں: `omarchy menu summon theme` آپ کو براہِ راست تھیم منتخب کرنے والے حصے پر لے جاتا ہے، `omarchy menu toggle system` سسٹم مینیو کھولتا ہے اور اگر وہ پہلے سے کھلا ہو تو اسے دوبارہ بند کر دیتا ہے، اور `omarchy menu close` اسے ہٹا دیتا ہے۔

### تشخیص

تشخیص پرنٹ کرنے اور sudo پرامپٹ کے بغیر `/tmp/omarchy-debug.log` لکھنے کے لیے `omarchy debug --no-sudo --print` چلائیں۔ مزید معلومات کے لیے [خرابیوں کا ازالہ](50-troubleshooting.md) دیکھیں۔
