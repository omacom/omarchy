# الأجهزة المدعومة والآلات الافتراضية

على جهاز PC بمعالج Intel أو AMD، تُثبّت Omarchy باستخدام صورة x86 ISO كما هو موضح في [تثبيت Omarchy](02-getting-started.md). يغطي هذا الفصل كل ما عدا ذلك: أجهزة ARM وأجهزة Mac التي تدعمها Omarchy، وكيفية تجربتها في آلة افتراضية، والمشاريع المجتمعية التي تأخذها إلى ما هو أبعد.

## الأجهزة المدعومة

| الجهاز | كيفية التثبيت | ملاحظات |
| --- | --- | --- |
| أجهزة Mac بـ Apple Silicon (M1 وM2 وM3 وMacBook Neo) | من macOS، إلى جانب macOS | انظر [Omarchy لأجهزة Apple Silicon](05-mac-support.md#omarchy-for-apple-silicon) |
| أجهزة Mac بـ Intel | صورة x86 ISO | تحل محل macOS. انظر [أجهزة Mac بـ Intel](05-mac-support.md#intel-macs) |
| أجهزة اللابتوب NVIDIA RTX Spark | صورة ARM ISO | انظر [أدناه](#nvidia-rtx-spark-laptops) |
| NVIDIA DGX Spark | صورة ARM ISO | انظر [أدناه](#nvidia-dgx-spark) |
| أجهزة اللابتوب Snapdragon | صورة Snapdragon ISO | انظر [أدناه](#snapdragon-laptops) |
| Raspberry Pi 4 Model B | صورة ARM ISO | Bluetooth وشاشات حتى 1440p |

### أجهزة اللابتوب NVIDIA RTX Spark

جهازا ASUS ProArt P14 وDell XPS 16 Creator Edition مدعومان بالكامل. ثبّت باستخدام صورة ARM ISO، كما في [تثبيت Omarchy](02-getting-started.md).

حدّث البرنامج الثابت للابتوب أولاً: فمع البرنامج الثابت الذي يسبق الإصدار لا تستطيع وحدة NVIDIA GPU أن تبدأ، ويرسم المعالج سطح المكتب بدلاً منها.

### NVIDIA DGX Spark

يشغّل DGX Spark سطح مكتب Omarchy الكامل، لذا يمكن أن يكون حاسوبك اليومي وكذلك جهازًا لـ[النماذج المحلية](32-ai.md#local-models). ثبّت باستخدام صورة ARM ISO. وضعا التعليق والإسبات مطفآن على هذا الجهاز، انظر [الطاقة والنوم والإسبات](37-system-sleep.md#nvidia-dgx-spark-and-other-gb10-machines).

### أجهزة اللابتوب Snapdragon

ثبّت باستخدام صورة Snapdragon ISO. تُثبّت Omarchy برامج الصوت والبطارية والرسوميات الثابتة الخاصة بطرازك، لذا تعمل حتى على جهاز لم يكن عليه Windows من قبل.

الاختيارات الرائدة هي **ASUS Zenbook A14** و**Zenbook A16**، وخلفهما مباشرة **Lenovo Yoga Slim 7x**. كل الطرازات المتحقق منها:

| الجيل | الطرازات |
| --- | --- |
| Snapdragon X2 | Acer Swift Spin 14 AI; Anduril BlueChip; ASUS Zenbook A14 (UX3407NA) وZenbook A16; HP OmniBook Ultra 14 وOmniBook X 14 (14-kr1); Lenovo ThinkPad T14s Gen 7 وYoga Slim 7 (14Q8Y11); Microsoft Surface Laptop 8 (13.8" و15") وSurface Pro 12th Edition |
| Snapdragon X | Acer Aspire 16 AI; ASUS Zenbook A14 (UX3407QA/RA)، Zenbook 14 (UX3480QA)، Vivobook S 14، S 15، وS 16، وProArt PZ13; Dell XPS 13 9345 (بما في ذلك Googlebook) وInspiron 14 5441; HP OmniBook X 14 (14-fe0)، OmniBook 5، وOmniBook 3; Lenovo Yoga Slim 7x، ThinkPad T14s Gen 6، IdeaPad Slim 5x، وIdeaCentre Mini; Microsoft Surface Laptop 7 (13.8" و15")، Surface Pro 11، وSurface Pro 12-inch; Samsung Galaxy Book4 Edge 14" و16" |
| Snapdragon 7c+ | HP OmniBook 3 (16-ct0) |

انظر [Are We ARM Yet?](https://arewearmyet.com/) للمزيد.

### Raspberry Pi 4

يشغّل Raspberry Pi 4 Model B نظام Omarchy من صورة ARM ISO، مع Bluetooth وشاشات حتى 1440p.

## الآلات الافتراضية

تتيح لك الآلة الافتراضية (VM) تجربة Omarchy داخل نظام التشغيل الذي تشغّله بالفعل، من دون تثبيت أي شيء على قرصك.

| أين | كيف |
| --- | --- |
| Apple Silicon Mac | يشغّل [جرّب Omarchy](https://github.com/omacom/try-omarchy) نظام Omarchy في آلة افتراضية على أي جهاز Apple Silicon Mac بنظام macOS 15 أو أحدث، من دون أي شيء تقسّمه أو تثبّته إلى جانب macOS |
| VirtualBox | [يمكنك تشغيل Omarchy داخل ذلك أيضًا](https://github.com/omacom/omarchy/discussions/176)، لكن الأداء لن يكون رائعًا على الأرجح |
| VMware Workstation على Windows 11 | [لقد جرى إعداد Omarchy داخل ذلك أيضًا](https://github.com/omacom/omarchy/discussions/572) |

يمكنك أيضًا تجربة Omarchy على جهاز PC حقيقي من دون تثبيتها: اضغط `Space` على شاشة الترحيب في المثبّت، كما هو موضح في [تثبيت Omarchy](02-getting-started.md).

## المشاريع المجتمعية

هذه من صنع أعضاء المجتمع، لا من صنع Omarchy نفسها.

### Steam Deck

يعمل Steam Deck على Arch، ما يعني أنه يمكنك تشغيل Omarchy على Steam Deck الخاص بك. لدى Altynbek Orumbayev [نص إعداد كامل وشرح لكيفية فعل ذلك](https://github.com/aorumbayev/deckarchy). ما أروع هذا!

### NixOS

نظام Omarchy هو في الحقيقة Arch + Hyprland، لكن Henry Sipp قد [نقل جوهر الإعداد إلى NixOS](https://github.com/henrysipp/omarchy-nix). لذا إذا كنت قد وقعت في هوس Nix، فإليك نقطة بداية جيدة. قد يبقى مواكبًا لأحدث تغييرات Omarchy وقد لا يبقى، لكنه رائع جدًا على أي حال!

## شيء آخر!

إذا كنت تحاول تشغيل Omarchy على تكوين غير مشمول هنا، فانضم إلى قناة #omarchy-on-other على [Discord الخاص بالمجتمع](https://discord.gg/tXFUdasqhY).
