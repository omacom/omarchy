# Omarchy على...

### أجهزة Mac بـ Apple Silicon

يعمل Omarchy لـ Apple Silicon على أجهزة Mac بـ M1 وM2 وM3 وعلى MacBook Neo، ويُثبَّت بجانب macOS. راجع [Omarchy لـ Apple Silicon](44-mac-support.md#omarchy-for-apple-silicon) في فصل دعم Mac.

### جرّب Omarchy على Mac

[جرّب Omarchy](https://github.com/omacom/try-omarchy) يُشغّل Omarchy في آلة افتراضية على أي Mac بـ Apple Silicon يعمل بـ macOS 15 أو أحدث، دون أي شيء لتقسيمه أو تثبيته بجانب macOS.

### أجهزة اللابتوب NVIDIA RTX Spark

يحظى ASUS ProArt P14 وDell XPS 16 Creator Edition بدعم كامل. ثبّت باستخدام ARM ISO، كما في [البدء](02-getting-started.md). حدّث البرنامج الثابت للابتوب أولًا: فمع البرنامج الثابت ما قبل الإصدار لا تستطيع NVIDIA GPU أن تبدأ، ويُرسَم سطح المكتب بواسطة المعالج بدلًا منها.

### NVIDIA DGX Spark

يُشغّل DGX Spark سطح مكتب Omarchy الكامل، لذا يمكن أن يكون حاسوبك اليومي وكذلك صندوقًا لـ [النماذج المحلية](17-ai.md#local-models). ثبّت باستخدام ARM ISO.

### أجهزة اللابتوب Snapdragon

ثبّت باستخدام Snapdragon ISO. إن ASUS Zenbook A14 وZenbook A16 هما الأفضل دعمًا، ويأتي Lenovo Yoga Slim 7x خلفهما مباشرة. وهذه تعمل أيضًا: ASUS Zenbook 14 وVivobook S 15 وS 16 وProArt PZ13؛ وLenovo IdeaPad Slim 5x وIdeaCentre Mini؛ وMicrosoft Surface Laptop 7 وSurface Laptop 8 وSurface Pro 11؛ وHP OmniBook X 14 وOmniBook 3؛ وAcer Aspire 16 AI؛ وSamsung Galaxy Book4 Edge 14؛ وAnduril BlueChip. راجع [هل أصبحنا على ARM بعد؟](https://arewearmyet.com/) للمزيد.

يُثبّت Omarchy البرنامج الثابت للصوت والبطارية والرسوميات الخاص بطرازك، لذا يعمل حتى على جهاز لم يكن عليه Windows أبدًا.

### Raspberry Pi 4

يُشغّل Raspberry Pi 4 Model B نظام Omarchy من ARM ISO، مع Bluetooth وشاشات حتى 1440p.

### VirtualBox

VirtualBox هو مُشغّل VM شائع. [يمكنك تشغيل Omarchy بداخله أيضًا](https://github.com/omacom/omarchy/discussions/176). لكن الأداء على الأرجح لن يكون رائعًا.

### VMware Workstation على Windows 11

مُشغّل VM شائع آخر لـ Windows. [تم إعداد Omarchy بداخله أيضًا](https://github.com/omacom/omarchy/discussions/572).

### Steam Deck

يعمل Steam Deck على Arch، ما يعني أنه يمكنك تشغيل Omarchy على Steam Deck الخاص بك. لدى Altynbek Orumbayev [سكربت إعداد كامل وشرح لكيفية القيام بذلك](https://github.com/aorumbayev/deckarchy). كم هذا رائع!

### NixOS

Omarchy هو في الحقيقة Arch + Hyprland، لكن Henry Sipp قد [نقل جوهر الإعداد إلى NixOS](https://github.com/henrysipp/omarchy-nix). لذا إذا كنت قد أصبحت مهووسًا بـ Nix، فهذه نقطة بداية جيدة. قد يبقى مواكبًا لأحدث تغييرات Omarchy وقد لا يبقى، لكنه رائع جدًا رغم ذلك!

### شيء آخر!

إذا كنت تحاول تشغيل Omarchy على تكوين ليس هو الافتراضي، فينبغي أن تنضم إلى قناة #omarchy-on-other على [Discord الخاص بمجتمعنا](https://discord.gg/tXFUdasqhY).
