# Omarchy CLI

Omarchy کو عام طور پر hotkeys اور Omarchy menu (`Super + Space`) کے ذریعے کنٹرول کیا جاتا ہے۔ لیکن آپ اسے `omarchy` CLI کے ذریعے بھی کنٹرول کر سکتے ہیں۔ یہ خاص طور پر اس وقت مفید ہوتا ہے جب آپ کسی AI agent کو تخصیص یا ترتیب میں اپنے ساتھ کام کرنے کے لیے کہہ رہے ہوں۔

CLI کو ان تمام داخلی tools تک رسائی حاصل ہے جو menu کے ذریعے اور دیگر صورتوں میں بھی استعمال ہوتے ہیں۔ آپ ٹرمینل میں `omarchy` چلا کر دیکھ سکتے ہیں کہ سب کیا کچھ دستیاب ہے۔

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

تشخیص کے لیے، براہ راست `omarchy-debug --no-sudo --print` چلائیں۔ یہ sudo مانگے بغیر تشخیصی معلومات پرنٹ کرتا ہے اور `/tmp/omarchy-debug.log` میں لکھتا ہے، بشمول ان package installs پر جہاں `omarchy debug` "Unknown Omarchy command" کے ساتھ ناکام ہو سکتا ہے۔

اور آپ ہر group میں مزید گہرائی تک جا سکتے ہیں:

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

ہر کمانڈ `--help` بھی لیتی ہے، چاہے آپ پورے group سے پوچھیں (`omarchy capture --help`) یا کسی ایک کمانڈ سے (`omarchy capture screenshot --help`)۔

### ٹرمینل سے menu کھولنا

Omarchy menu کو بھی script کیا جا سکتا ہے، جو آپ کی اپنی keybindings کے لیے کارآمد ہے۔ `omarchy menu` اسے root پر کھولتا ہے، اور آپ اس کا نام بتا کر درخت کے کسی بھی نقطے پر براہ راست جا سکتے ہیں: `omarchy menu summon appearance.theme` براہ راست theme picker پر لے جاتا ہے، `omarchy menu toggle system` system menu کھولتا ہے اور اگر وہ پہلے سے کھلا ہو تو اسے دوبارہ بند کر دیتا ہے، اور `omarchy menu close` اسے بند کر دیتا ہے۔
