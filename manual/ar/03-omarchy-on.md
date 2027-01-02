# الأجهزة المدعومة والآلات الافتراضية

على جهاز PC بمعالج Intel أو AMD، تثبّت Omarchy باستخدام صورة ISO لمعمارية x86 كما هو موضّح في [تثبيت Omarchy](02-getting-started.md). يغطي هذا الفصل كل ما عدا ذلك: أجهزة ARM وأجهزة Mac التي يدعمها Omarchy، وكيفية تجربته في آلة افتراضية.

## الأجهزة المدعومة

| الجهاز | كيفية التثبيت | ملاحظات |
| --- | --- | --- |
| أجهزة Mac بـ Apple Silicon (M1 و M2 و M3 و MacBook Neo) | من macOS، بجانب macOS | انظر [Omarchy لأجهزة Apple Silicon](05-mac-support.md#omarchy-for-apple-silicon) |
| أجهزة Mac بـ Intel | صورة ISO لمعمارية x86 | تحل محل macOS. انظر [أجهزة Mac بـ Intel](05-mac-support.md#intel-macs) |
| أجهزة لابتوب NVIDIA RTX Spark | صورة ISO لمعمارية ARM | انظر [أدناه](#nvidia-rtx-spark-laptops) |
| NVIDIA DGX Spark | صورة ISO لمعمارية ARM | انظر [أدناه](#nvidia-dgx-spark) |
| أجهزة لابتوب Snapdragon | صورة ISO لمعمارية Snapdragon | انظر [أدناه](#snapdragon-laptops) |
| Raspberry Pi 4 Model B | صورة ISO لمعمارية ARM | Bluetooth وشاشات تصل إلى 1440p |

### أجهزة لابتوب NVIDIA RTX Spark

جهازا ASUS ProArt P14 و Dell XPS 16 Creator Edition مدعومان بالكامل. ثبّت باستخدام صورة ISO لمعمارية ARM، كما في [تثبيت Omarchy](02-getting-started.md). نعمل أيضًا على اعتماد أجهزة RTX Spark من MSI و Lenovo و HP قريبًا.

حدّث البرنامج الثابت للابتوب أولًا: مع البرنامج الثابت لما قبل الإصدار، لا يمكن لوحدة معالجة الرسوميات NVIDIA أن تبدأ، ويتولى المعالج رسم سطح المكتب بدلًا منها.

### NVIDIA DGX Spark

يشغّل DGX Spark سطح مكتب Omarchy الكامل، لذا يمكن أن يكون حاسوبك اليومي بالإضافة إلى جهاز لـ [النماذج المحلية](32-ai.md#local-models). ثبّت باستخدام صورة ISO لمعمارية ARM. السكون والإسبات متوقفان على هذا الجهاز، انظر [الطاقة والنوم والإسبات](37-system-sleep.md#nvidia-dgx-spark-and-other-gb10-machines).

### أجهزة لابتوب Snapdragon

ثبّت باستخدام صورة ISO لمعمارية Snapdragon. يثبّت Omarchy البرامج الثابتة للصوت والبطارية والرسوميات الخاصة بطرازك، لذا يعمل حتى على جهاز لم يُثبّت عليه Windows من قبل.

الخيارات الرائدة هي **ASUS Zenbook A14** و **Zenbook A16** و **Lenovo Yoga Slim 7x**. كل الطرازات التي تم التحقق منها:

| الجيل | الطرازات |
| --- | --- |
| Snapdragon X2 | Acer Swift Spin 14 AI; Anduril BlueChip; ASUS Zenbook A14 (UX3407NA) and Zenbook A16; HP OmniBook Ultra 14 and OmniBook X 14 (14-kr1); Lenovo ThinkPad T14s Gen 7, Yoga Slim 7x Gen 11 (14Q8Y11), and IdeaPad Slim 5 (15Q8Y11); Microsoft Surface Laptop 8 (13.8" and 15") and Surface Pro 12th Edition |
| Snapdragon X | Acer Aspire 16 AI; ASUS Zenbook A14 (UX3407QA/RA), Zenbook 14 (UX3480QA), Vivobook S 14, S 15, and S 16, and ProArt PZ13; Dell XPS 13 9345 (including Googlebook) and Inspiron 14 5441; HP OmniBook X 14 (14-fe0), OmniBook 5, and OmniBook 3 (14-hz0 and 16-bz0); Lenovo Yoga Slim 7x (Gen 9, 14Q8X9), ThinkPad T14s Gen 6, IdeaPad Slim 5x, and IdeaCentre Mini; Microsoft Surface Laptop 7 (13.8" and 15"), Surface Pro 11, and Surface Pro 12-inch; Samsung Galaxy Book4 Edge 14" and 16" |
| Snapdragon 7c+ | HP OmniBook 3 (16-ct0) |

انظر [Are We ARM Yet?](https://arewearmyet.com/) لمزيد من المعلومات.

### Raspberry Pi 4

يشغّل Raspberry Pi 4 Model B نظام Omarchy من صورة ISO لمعمارية ARM، مع Bluetooth وشاشات تصل إلى 1440p.

## الآلات الافتراضية

تتيح لك الآلة الافتراضية (VM) تجربة Omarchy داخل نظام التشغيل الذي تستخدمه بالفعل، دون تثبيت أي شيء على القرص.

| أين | كيف |
| --- | --- |
| Mac بـ Apple Silicon | يشغّل [جرّب Omarchy](https://github.com/omacom/try-omarchy) نظام Omarchy في آلة افتراضية على أي Mac بـ Apple Silicon يعمل بنظام macOS 15 أو أحدث، دون الحاجة إلى تقسيم أي شيء أو تثبيت أي شيء بجانب macOS |
| VirtualBox | [يمكنك تشغيل Omarchy داخله أيضًا](https://github.com/omacom/omarchy/discussions/176)، لكن الأداء غالبًا لن يكون رائعًا |
| VMware Workstation على Windows 11 | [تم إعداد Omarchy داخله أيضًا](https://github.com/omacom/omarchy/discussions/572) |

هل تستخدم Omarchy بالفعل؟ يشغّل Omamox المزيد من أجهزة Omarchy داخله، وهو أمر مفيد لتجربة شيء ما أو لمنح وكيل حاسوبًا خاصًا به. ثبّته باستخدام `omarchy pkg add omamox`، ثم شغّل `omarchy vm open`.

يمكنك أيضًا تجربة Omarchy على جهاز PC حقيقي دون تثبيته: اضغط `Space` على شاشة الترحيب في المثبّت، كما هو موضّح في [تثبيت Omarchy](02-getting-started.md).

## شيء آخر!

إذا كنت تحاول تشغيل Omarchy على تكوين غير مشمول هنا، فانضم إلى قناة #omarchy-on-other على [Discord الخاص بالمجتمع](https://discord.gg/tXFUdasqhY).
