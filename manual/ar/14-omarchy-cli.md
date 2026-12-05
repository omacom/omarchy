# Omarchy CLI

عادةً ما يتم التحكم في Omarchy من خلال مفاتيح الاختصار وقائمة Omarchy (`Super + Space`). لكن يمكنك أيضًا التحكم فيه من خلال واجهة سطر الأوامر `omarchy`. وهذا مفيد بشكل خاص عندما تطلب من وكيل ذكاء اصطناعي مساعدتك في التخصيص أو الإعداد.

تتيح واجهة سطر الأوامر الوصول إلى جميع الأدوات الداخلية المستخدمة عبر القائمة وغيرها. يمكنك رؤية كل ما هو متاح بتشغيل `omarchy` في الطرفية.

يبدو الأمر كالتالي تقريبًا:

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

لأغراض التشخيص، شغّل `omarchy-debug --no-sudo --print` مباشرة. فهو يطبع التشخيصات ويكتب `/tmp/omarchy-debug.log` دون طلب sudo، بما في ذلك في عمليات تثبيت الحزم حيث يمكن أن يفشل `omarchy debug` برسالة "Unknown Omarchy command".

ويمكنك التعمق أكثر في كل مجموعة:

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

يقبل كل أمر أيضًا الخيار `--help`، سواء سألت عن مجموعة كاملة (`omarchy capture --help`) أو عن أمر واحد (`omarchy capture screenshot --help`).

### فتح القائمة من الطرفية

قائمة Omarchy قابلة للبرمجة النصية أيضًا، وهو أمر مفيد لاختصارات لوحة المفاتيح الخاصة بك. يفتحها الأمر `omarchy menu` من الجذر، ويمكنك الانتقال مباشرة إلى أي نقطة في الشجرة بتسميتها: ينقلك الأمر `omarchy menu summon appearance.theme` مباشرة إلى منتقي المظاهر، ويفتح الأمر `omarchy menu toggle system` قائمة النظام ويغلقها مرة أخرى إذا كانت مفتوحة بالفعل، ويغلقها الأمر `omarchy menu close`.
