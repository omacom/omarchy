# الأجهزة المدعومة والآلات الافتراضية

على حاسوب مزود بمعالج Intel أو AMD، تثبّت Omarchy باستخدام ISO x86 كما هو موضح في [تثبيت Omarchy](02-getting-started.md). يغطي هذا الفصل كل ما عدا ذلك: أجهزة ARM وأجهزة Mac التي يدعمها Omarchy، وكيفية تجربته في آلة افتراضية، ومشاريع المجتمع التي تأخذه إلى أبعد من ذلك.

## الأجهزة المدعومة

| الجهاز | كيفية التثبيت | ملاحظات |
| --- | --- | --- |
| أجهزة Mac المزودة بـ Apple Silicon (M1 وM2 وM3 وMacBook Neo) | من macOS، إلى جانب macOS | راجع [Omarchy لأجهزة Apple Silicon](05-mac-support.md#omarchy-for-apple-silicon) |
| أجهزة Mac المزودة بـ Intel | ISO x86 | يستبدل macOS. راجع [أجهزة Mac المزودة بـ Intel](05-mac-support.md#intel-macs) |
| أجهزة اللابتوب NVIDIA RTX Spark | ISO ARM | راجع [أدناه](#nvidia-rtx-spark-laptops) |
| NVIDIA DGX Spark | ISO ARM | راجع [أدناه](#nvidia-dgx-spark) |
| أجهزة اللابتوب Snapdragon | ISO Snapdragon | راجع [أدناه](#snapdragon-laptops) |
| Raspberry Pi 4 Model B | ISO ARM | Bluetooth وشاشات تصل إلى 1440p |

### أجهزة اللابتوب NVIDIA RTX Spark

جهازا ASUS ProArt P14 وDell XPS 16 Creator Edition مدعومان بالكامل. ثبّت باستخدام ISO ARM، كما في [تثبيت Omarchy](02-getting-started.md).

حدّث البرنامج الثابت للابتوب أولاً: فمع البرنامج الثابت ما قبل الإصدار، لا يمكن لـ NVIDIA GPU أن يبدأ، ويتولى المعالج رسم سطح المكتب بدلاً منه.

### NVIDIA DGX Spark

يشغّل DGX Spark سطح مكتب Omarchy الكامل، لذا يمكن أن يكون حاسوبك اليومي بالإضافة إلى جهاز لتشغيل [النماذج المحلية](32-ai.md#local-models). ثبّت باستخدام ISO ARM. التعليق والإسبات مُعطّلان على هذا الجهاز، راجع [الطاقة والنوم والإسبات](37-system-sleep.md#nvidia-dgx-spark-and-other-gb10-machines).

### أجهزة اللابتوب Snapdragon

ثبّت باستخدام ISO Snapdragon. يثبّت Omarchy البرامج الثابتة للصوت والبطارية والرسوميات الخاصة بطراز جهازك، لذا يعمل حتى على جهاز لم يُثبّت عليه Windows من قبل.

أبرز الخيارات هي **ASUS Zenbook A14** و**Zenbook A16**، ويأتي **Lenovo Yoga Slim 7x** خلفهما مباشرة. جميع الطرازات التي تم التحقق منها:

| الجيل | الطرازات |
| --- | --- |
| Snapdragon X2 | Acer Swift Spin 14 AI؛ Anduril BlueChip؛ ASUS Zenbook A14 (UX3407NA) وZenbook A16؛ HP OmniBook Ultra 14 وOmniBook X 14 (14-kr1)؛ Lenovo ThinkPad T14s Gen 7 وYoga Slim 7x Gen 11 (14Q8Y11) وIdeaPad Slim 5 (15Q8Y11)؛ Microsoft Surface Laptop 8 (13.8" و15") وSurface Pro 12th Edition |
| Snapdragon X | Acer Aspire 16 AI؛ ASUS Zenbook A14 (UX3407QA/RA) وZenbook 14 (UX3480QA) وVivobook S 14 وS 15 وS 16 وProArt PZ13؛ Dell XPS 13 9345 (بما في ذلك Googlebook) وInspiron 14 5441؛ HP OmniBook X 14 (14-fe0) وOmniBook 5 وOmniBook 3 (14-hz0 و16-bz0)؛ Lenovo Yoga Slim 7x (Gen 9, 14Q8X9) وThinkPad T14s Gen 6 وIdeaPad Slim 5x وIdeaCentre Mini؛ Microsoft Surface Laptop 7 (13.8" و15") وSurface Pro 11 وSurface Pro 12-inch؛ Samsung Galaxy Book4 Edge 14" و16" |
| Snapdragon 7c+ | HP OmniBook 3 (16-ct0) |

راجع [Are We ARM Yet?](https://arewearmyet.com/) لمزيد من المعلومات.

### Raspberry Pi 4

يشغّل Raspberry Pi 4 Model B نظام Omarchy من ISO ARM، مع Bluetooth وشاشات تصل إلى 1440p.

## الآلات الافتراضية

تتيح لك الآلة الافتراضية (VM) تجربة Omarchy داخل نظام التشغيل الذي تستخدمه بالفعل، دون تثبيت أي شيء على قرصك.

| أين | كيفية |
| --- | --- |
| جهاز Mac مزود بـ Apple Silicon | يشغّل [جرّب Omarchy](https://github.com/omacom/try-omarchy) نظام Omarchy في آلة افتراضية على أي جهاز Mac مزود بـ Apple Silicon يعمل بـ macOS 15 أو أحدث، دون الحاجة إلى تقسيم أي شيء أو تثبيته إلى جانب macOS |
| VirtualBox | [يمكنك تشغيل Omarchy داخل ذلك أيضاً](https://github.com/omacom/omarchy/discussions/176)، لكن الأداء ربما لن يكون رائعاً |
| VMware Workstation على Windows 11 | [تم إعداد Omarchy داخل ذلك أيضاً](https://github.com/omacom/omarchy/discussions/572) |

يمكنك أيضاً تجربة Omarchy على حاسوب حقيقي دون تثبيته: اضغط `Space` على شاشة الترحيب في المثبّت، كما هو موضح في [تثبيت Omarchy](02-getting-started.md).

## مشاريع المجتمع

هذه من صنع أعضاء المجتمع، وليست من صنع Omarchy نفسه.

### Steam Deck

يعمل Steam Deck على Arch، ما يعني أنه يمكنك تشغيل Omarchy على Steam Deck الخاص بك. لدى Altynbek Orumbayev [نص إعداد كامل وشرح لكيفية القيام بذلك](https://github.com/aorumbayev/deckarchy). كم هذا رائع!

### NixOS

Omarchy في الحقيقة هو Arch + Hyprland، لكن Henry Sipp [نقل جوهر الإعداد إلى NixOS](https://github.com/henrysipp/omarchy-nix). لذا إذا كنت قد وقعت في حب Nix، فهذه نقطة انطلاق جيدة. قد يبقى مواكباً لأحدث تغييرات Omarchy أو لا، لكنه رائع جداً على أي حال!

## شيء آخر!

إذا كنت تحاول تشغيل Omarchy على تكوين غير مشمول هنا، انضم إلى قناة #omarchy-on-other على [Discord المجتمع](https://discord.gg/tXFUdasqhY).
