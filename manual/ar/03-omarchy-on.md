# الأجهزة المدعومة والآلات الافتراضية

على جهاز PC بمعالج Intel أو AMD، تثبّت Omarchy باستخدام صورة ISO الخاصة بـ x86 كما هو موضح في [تثبيت Omarchy](02-getting-started.md). يغطي هذا الفصل كل ما عدا ذلك: أجهزة ARM وأجهزة Mac التي يدعمها Omarchy، وكيفية تجربته في آلة افتراضية، والمشاريع المجتمعية التي تأخذه إلى أبعد من ذلك.

## الأجهزة المدعومة

| الجهاز | كيفية التثبيت | ملاحظات |
| --- | --- | --- |
| أجهزة Mac بـ Apple Silicon ‏(M1 وM2 وM3 وMacBook Neo) | من macOS، بجانب macOS | راجع [Omarchy لأجهزة Apple Silicon](05-mac-support.md#omarchy-for-apple-silicon) |
| أجهزة Mac بـ Intel | صورة ISO الخاصة بـ x86 | تحل محل macOS. راجع [أجهزة Mac بـ Intel](05-mac-support.md#intel-macs) |
| حواسيب NVIDIA RTX Spark المحمولة | صورة ISO الخاصة بـ ARM | راجع [أدناه](#nvidia-rtx-spark-laptops) |
| NVIDIA DGX Spark | صورة ISO الخاصة بـ ARM | راجع [أدناه](#nvidia-dgx-spark) |
| حواسيب Snapdragon المحمولة | صورة ISO الخاصة بـ Snapdragon | راجع [أدناه](#snapdragon-laptops) |
| Raspberry Pi 4 Model B | صورة ISO الخاصة بـ ARM | Bluetooth وشاشات حتى 1440p |

### حواسيب NVIDIA RTX Spark المحمولة

جهازا ASUS ProArt P14 وDell XPS 16 Creator Edition مدعومان بالكامل. ثبّت باستخدام صورة ISO الخاصة بـ ARM، كما في [تثبيت Omarchy](02-getting-started.md).

حدّث البرنامج الثابت للحاسوب المحمول أولًا: مع البرنامج الثابت ما قبل الإصدار لا تستطيع وحدة معالجة الرسوميات NVIDIA أن تبدأ، ويتولى المعالج رسم سطح المكتب بدلًا منها.

### NVIDIA DGX Spark

يشغّل DGX Spark سطح مكتب Omarchy الكامل، لذا يمكن أن يكون حاسوبك اليومي وكذلك جهازًا لـ [النماذج المحلية](32-ai.md#local-models). ثبّت باستخدام صورة ISO الخاصة بـ ARM. التعليق والإسبات متوقفان على هذا الجهاز، راجع [الطاقة والنوم والإسبات](37-system-sleep.md#nvidia-dgx-spark-and-other-gb10-machines).

### حواسيب Snapdragon المحمولة

ثبّت باستخدام صورة ISO الخاصة بـ Snapdragon. يثبّت Omarchy البرامج الثابتة للصوت والبطارية والرسوميات الخاصة بطراز جهازك، لذا يعمل حتى على جهاز لم يُثبّت عليه Windows من قبل.

| مدى جودة الدعم | الطُرز |
| --- | --- |
| الأفضل دعمًا | ASUS Zenbook A14 وZenbook A16 |
| خلفها مباشرة | Lenovo Yoga Slim 7x |
| تعمل أيضًا | ASUS Zenbook 14 وVivobook S 15 وS 16 وProArt PZ13؛ وLenovo IdeaPad Slim 5x وIdeaCentre Mini؛ وMicrosoft Surface Laptop 7 وSurface Laptop 8 وSurface Pro 11؛ وHP OmniBook X 14 وOmniBook 3؛ وAcer Aspire 16 AI؛ وSamsung Galaxy Book4 Edge 14؛ وAnduril BlueChip |

راجع [Are We ARM Yet?](https://arewearmyet.com/) لمزيد من المعلومات.

### Raspberry Pi 4

يشغّل Raspberry Pi 4 Model B نظام Omarchy من صورة ISO الخاصة بـ ARM، مع Bluetooth وشاشات حتى 1440p.

## الآلات الافتراضية

تتيح لك الآلة الافتراضية (VM) تجربة Omarchy داخل نظام التشغيل الذي تستخدمه بالفعل، دون تثبيت أي شيء على قرصك.

| أين | كيف |
| --- | --- |
| Mac بـ Apple Silicon | يشغّل [Try Omarchy](https://github.com/omacom/try-omarchy) نظام Omarchy في آلة افتراضية على أي Mac بـ Apple Silicon يعمل بنظام macOS 15 أو أحدث، دون أي شيء لتقسيمه أو تثبيته بجانب macOS |
| VirtualBox | [يمكنك تشغيل Omarchy داخل ذلك أيضًا](https://github.com/omacom/omarchy/discussions/176)، لكن الأداء على الأرجح لن يكون رائعًا |
| VMware Workstation على Windows 11 | [لقد جرى إعداد Omarchy داخل ذلك أيضًا](https://github.com/omacom/omarchy/discussions/572) |

يمكنك أيضًا تجربة Omarchy على جهاز PC حقيقي دون تثبيته: اضغط `Space` على شاشة الترحيب الخاصة بالمثبّت، كما هو موضح في [تثبيت Omarchy](02-getting-started.md).

## مشاريع المجتمع

هذه من صنع أعضاء المجتمع، وليس من صنع Omarchy نفسه.

### Steam Deck

يعمل Steam Deck بنظام Arch، ما يعني أنه يمكنك تشغيل Omarchy على Steam Deck الخاص بك. لدى Altynbek Orumbayev [نص إعداد كامل وشرح لكيفية القيام بذلك](https://github.com/aorumbayev/deckarchy). ما أروع ذلك!

### NixOS

إن Omarchy هو في الحقيقة Arch + Hyprland، لكن Henry Sipp [نقل جوهر الإعداد إلى NixOS](https://github.com/henrysipp/omarchy-nix). لذا إن كنت قد وقعت في حب Nix، فهذه نقطة انطلاق جيدة. قد يبقى مواكبًا لأحدث تغييرات Omarchy وقد لا يبقى، لكنه رائع جدًا على أي حال!

## شيء آخر!

إذا كنت تحاول تشغيل Omarchy على تكوين غير مشمول هنا، فانضم إلى قناة #omarchy-on-other على [Discord الخاص بالمجتمع](https://discord.gg/tXFUdasqhY).
