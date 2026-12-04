# Omarchy CLI

בדרך כלל שולטים ב-Omarchy באמצעות מקשי הקיצור ובאמצעות תפריט Omarchy (`Super + Space`). אבל אפשר לשלוט בה גם באמצעות ה-CLI של `omarchy`. זה מועיל במיוחד כשסוכן AI עובד איתך על התאמה אישית או על תצורה.

ל-CLI יש גישה לכל הכלים הפנימיים שמשתמשים בהם גם דרך התפריט וגם בדרכים אחרות. אפשר לראות את כל מה שזמין על ידי הרצת `omarchy` בטרמינל.

זה נראה בערך כך:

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

לאבחון, הריצו את `omarchy-debug --no-sudo --print` ישירות. הוא מדפיס מידע אבחוני וכותב לקובץ `/tmp/omarchy-debug.log` בלי לבקש sudo, כולל בהתקנות של חבילות שבהן `omarchy debug` עלול להיכשל עם "Unknown Omarchy command".

ואפשר לצלול עמוק יותר לכל קבוצה:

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

כל פקודה מקבלת גם `--help`, בין אם מדובר בקבוצה שלמה (`omarchy capture --help`) ובין אם בפקודה בודדת (`omarchy capture screenshot --help`).

### פתיחת התפריט מהטרמינל

אפשר גם לבצע פעולות סקריפט בתפריט Omarchy, וזה שימושי לקיצורי המקלדת שלך. `omarchy menu` פותח אותו ברמה הראשית, ואפשר לקפוץ ישירות לכל נקודה בעץ על ידי ציון שמה: `omarchy menu summon appearance.theme` עובר היישר לבוחר ערכות הנושא, `omarchy menu toggle system` פותח את תפריט המערכת וסוגר אותו שוב אם הוא כבר מוצג, ו-`omarchy menu close` מסתיר אותו.
