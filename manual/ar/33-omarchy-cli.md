# أمر omarchy

عادةً ما يتم التحكم في Omarchy من خلال مفاتيح الاختصار وقائمة Omarchy (`Super + Space`). لكن كل ما تقوم به هذه الوسائل هو أيضًا أمر يمكنك كتابته في الطرفية: `omarchy`، وهو CLI (واجهة سطر الأوامر) الخاصة بـ Omarchy. وهذا مفيد بشكل خاص للبرامج النصية، ولمفاتيح الاختصار الخاصة بك، وعندما تطلب من وكيل ذكاء اصطناعي العمل معك على التخصيص أو الإعداد.

يمكنك رؤية كل ما هو متاح بتشغيل `omarchy` في الطرفية.

يبدو شيئًا كهذا:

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

ويمكنك التعمق أكثر في كل مجموعة:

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

يُدرج الإخراج الحقيقي أيضًا الخيارات التي يقبلها كل أمر.

يقبل كل أمر أيضًا `--help`، سواء سألت عن مجموعة كاملة (`omarchy capture --help`) أو أمر واحد (`omarchy capture screenshot --help`).

### فتح القائمة من الطرفية

قائمة Omarchy قابلة للبرمجة النصية أيضًا، وهو ما يفيدك في مفاتيح الاختصار الخاصة بك. يفتح `omarchy menu` القائمة عند الجذر، ويمكنك القفز مباشرة إلى أي نقطة في الشجرة بتسميتها: ينتقل `omarchy menu summon theme` مباشرة إلى منتقي السمات، ويفتح `omarchy menu toggle system` قائمة النظام ويغلقها مرة أخرى إذا كانت مفتوحة بالفعل، ومهمة `omarchy menu close` هي إغلاقها.

### التشخيصات

شغّل `omarchy debug --no-sudo --print` لطباعة التشخيصات وكتابة `/tmp/omarchy-debug.log` دون مطالبة sudo. راجع [استكشاف الأخطاء وإصلاحها](50-troubleshooting.md) لمزيد من المعلومات.
