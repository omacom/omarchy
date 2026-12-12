# أمر omarchy

يتم التحكم في Omarchy عادةً من خلال مفاتيح الاختصار وقائمة Omarchy (`Super + Space`). لكن كل ما تفعله هذه الوسائل هو أيضًا أمر يمكنك كتابته في الطرفية: `omarchy`، وهو واجهة سطر الأوامر CLI (command-line interface) الخاصة بـ Omarchy. وهذا مفيد بشكل خاص للبرامج النصية، ولمفاتيح الاختصار الخاصة بك، وعندما يعمل معك وكيل ذكاء اصطناعي على التخصيص أو الإعداد.

يمكنك رؤية كل ما هو متاح من خلال تشغيل `omarchy` في الطرفية.

يبدو الأمر تقريبًا بهذا الشكل:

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

ويمكنك التعمّق أكثر في كل مجموعة:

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

يسرد الناتج الفعلي أيضًا الخيارات التي يقبلها كل أمر.

يقبل كل أمر أيضًا `--help`، سواء طلبت مجموعة كاملة (`omarchy capture --help`) أو أمرًا واحدًا (`omarchy capture screenshot --help`).

### فتح القائمة من الطرفية

قائمة Omarchy قابلة للبرمجة النصية أيضًا، وهو أمر مريح لمفاتيح الاختصار الخاصة بك. يقوم `omarchy menu` بفتحها من الجذر، ويمكنك الانتقال مباشرة إلى أي نقطة في الشجرة من خلال تسميتها: ينتقل `omarchy menu summon appearance.theme` مباشرة إلى منتقي السمة، ويقوم `omarchy menu toggle system` بفتح قائمة النظام وإغلاقها مرة أخرى إذا كانت مفتوحة بالفعل، ويقوم `omarchy menu close` بإخفائها.

### التشخيصات

قم بتشغيل `omarchy debug --no-sudo --print` لطباعة التشخيصات وكتابة `/tmp/omarchy-debug.log` دون مطالبة sudo. راجع [استكشاف الأخطاء وإصلاحها](50-troubleshooting.md) لمزيد من المعلومات.
