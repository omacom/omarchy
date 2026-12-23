# פקודת omarchy

בדרך כלל שולטים ב-Omarchy באמצעות מקשי הקיצור ותפריט Omarchy (`Super + Space`). אבל כל מה שהם עושים הוא גם פקודה שאפשר להקליד בטרמינל: `omarchy`, ה-CLI (ממשק שורת הפקודה) של Omarchy. זה שימושי במיוחד עבור סקריפטים, עבור מקשי קיצור משלך, וכשסוכן AI עובד איתך על התאמה אישית או על הגדרות.

אפשר לראות את כל מה שזמין על ידי הרצת `omarchy` בטרמינל.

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

ואפשר לצלול עמוק יותר לתוך כל קבוצה:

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

הפלט האמיתי מפרט גם את האפשרויות שכל פקודה מקבלת.

כל פקודה מקבלת גם `--help`, בין אם מבקשים קבוצה שלמה (`omarchy capture --help`) ובין אם פקודה בודדת (`omarchy capture screenshot --help`).

### פתיחת התפריט מהטרמינל

גם את תפריט Omarchy אפשר להפעיל באמצעות סקריפט, וזה נוח עבור מקשי קיצור משלך. `omarchy menu` פותח אותו בשורש, ואפשר לקפוץ ישר לכל נקודה בעץ על ידי ציון שמה: `omarchy menu summon appearance.theme` עובר ישר לבורר ערכות הנושא, `omarchy menu toggle system` פותח את תפריט המערכת וסוגר אותו שוב אם הוא כבר פתוח, ו-`omarchy menu close` מסתיר אותו.

### אבחון

הריצו את `omarchy debug --no-sudo --print` כדי להדפיס פרטי אבחון ולכתוב את `/tmp/omarchy-debug.log` בלי בקשת sudo. ראו [פתרון בעיות](50-troubleshooting.md) למידע נוסף.
