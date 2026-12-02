# الألعاب

Omarchy ليس مخصصًا فقط لـ _pRoDUcTiVItY_، بل للمتعة أيضًا، وما الذي يمكن أن يكون أكثر متعة من الألعاب؟ يأتي Omarchy مع مجموعة كاملة من خيارات الألعاب — Steam وRetroArch للعب الأصلي والقديم، وEpic Games Launcher وBattle.net وLutris وHeroic للمتاجر غير التابعة لـ Steam، وMoonlight لبث ألعاب PC، وXbox Cloud Gaming + NVIDIA GeForce NOW للعب السحابي، بالإضافة إلى Minecraft التي لا تنتهي شعبيتها أبدًا.

بفضل عمل Valve المذهل على [طبقة توافق Proton](https://en.wikipedia.org/wiki/Proton_(software))، أصبحت هناك الآن عشرات الآلاف من الألعاب الحديثة القابلة للعب على Linux. أوه، وهل كنت تعلم أن [Steam Deck](https://store.steampowered.com/steamdeck/) يعمل فعليًا بنظام Arch!

توجد جميع أدوات تثبيت الألعاب ضمن _Install > Gaming_ في قائمة Omarchy (`Super + Space`). وإذا أردت في أي وقت التراجع عن أي منها، فاستخدم _Remove > Gaming_. تُتاح Epic Games وMinecraft وNVIDIA GeForce NOW وBattle.net وLutris وHeroic على أجهزة x86 فقط.

## Steam

ثبّت [Steam](https://store.steampowered.com/) عن طريق اختيار _Install > Gaming > Steam_ من قائمة Omarchy (`Super + Space`).

بعد تثبيته، ستتمكن من تشغيل Steam باستخدام `Super + Space`.

لاحظ أن Steam قد يستغرق من 10 إلى 20 ثانية ليبدأ، ولن يقدّم أي مؤشر بصري على أنه قيد التحميل.

 ![gaming-steam](images/gaming-steam.webp)

## Epic Games

ثبّت [Epic Games Launcher](https://launcher.epicgames.com/) عن طريق اختيار _Install > Gaming > Epic Games_ من قائمة Omarchy (`Super + Space`). هذا هو مشغّل Epic الأصلي الخاص بـ Linux، ولا يزال في مرحلة المعاينة، ويقوم بإعداد Proton من تلقاء نفسه في أول مرة تحتاج فيها لعبة Windows إليه. الألعاب التي تعتمد على أنظمة مكافحة الغش، مثل Fortnite، لا تعمل على Linux بعد.

## RetroArch

ثبّت [RetroArch](https://www.retroarch.com/) عن طريق اختيار _Install > Gaming > RetroArch_ من قائمة Omarchy (`Super + Space`). يأتي مع مجموعة كاملة من أنوية libretro، لذا فإن جميع الأنظمة الكلاسيكية مشمولة.

تمت تهيئة RetroArch بالكامل مسبقًا باستخدام تظليل CRT Royale الجميل للحصول على ذلك المظهر القديم المثالي.

للبدء:

1. ضع ملفات BIOS في `~/Games/bios` وملفات ROM في `~/Games/roms`.
2. شغّل RetroArch باستخدام `Super + Space` واكتب `retro`.
3. افحص دليل `~/Games/roms` وستكون جاهزًا للعب.

يمكنك أيضًا منح لعبة مفضلة مدخلها الخاص في مشغّل التطبيقات باستخدام _Install > Gaming > RetroArch Game Launcher_، والذي يتيح لك اختيار نواة وملف ROM، والانتقال مباشرة إلى اللعبة من `Super + Space`.

 ![gaming-retroarch](images/gaming-retroarch.webp)

## Xbox Cloud Gaming

ثبّت تطبيق Xbox Cloud Gaming على الويب عن طريق اختيار _Install > Gaming > Xbox Cloud Gaming_ من قائمة Omarchy (`Super + Space`). إنه "مجرد" تطبيق ويب للخدمة، لكنه سريع التشغيل ويعمل بشكل رائع بدقة 1080p.

إذا كان لديك Xbox Game Pass بالفعل، فهذه طريقة قوية للعب Fortnite وعناوين أخرى لا يمكنك تشغيلها أصليًا على Linux.

 ![gaming-xbox-cloud](images/gaming-xbox-cloud.webp)

## NVIDIA GeForce Now

ثبّت خدمة الألعاب السحابية [NVIDIA GeForce NOW](https://www.nvidia.com/en-us/geforce-now/) عن طريق اختيار _Install > Gaming > NVIDIA GeForce NOW_ من قائمة Omarchy (`Super + Space`). طريقة رائعة أخرى للعب العناوين غير المتاحة أصليًا على Linux.

 ![gaming-geforce-now](images/gaming-geforce-now.webp)

## Minecraft

ثبّت Minecraft عن طريق اختيار _Install > Gaming > Minecraft_ من قائمة Omarchy (`Super + Space`).

مثل Steam، لاحظ أنه قد يستغرق وقتًا بعد تسجيل الدخول أو بدء التشغيل قبل ظهور الشاشة التالية، ولن تحصل على أي مؤشر أثناء الانتظار.

 ![gaming-minecraft](images/gaming-minecraft.webp)

## Xbox Controllers

ثبّت دعم وحدات تحكم Xbox عبر Bluetooth عن طريق اختيار _Install > Gaming > Xbox Controllers_ من قائمة Omarchy (`Super + Space`). قم بإقران وحدات التحكم عبر Bluetooth (`Super + Ctrl + B`) وستعمل في جميع ألعابك. لست بحاجة إلى هذا إذا كنت توصّل وحدة التحكم سلكيًا مباشرة باستخدام كابل USB-C.

## Moonlight (بث الألعاب من PC)

ثبّت [عميل Moonlight](https://github.com/moonlight-stream/moonlight-qt) عن طريق اختيار _Install > Gaming > Moonlight_ من قائمة Omarchy (`Super + Space`)، ويمكنك بث الألعاب من جهاز PC يعمل بنظام Windows ويشغّل [Sunshine](https://app.lizardbyte.dev/Sunshine/).

إذا كان كل من جهاز Omarchy وجهاز الألعاب عن بُعد موصولين سلكيًا، فلن يمكن تمييز التجربة عن اللعب محليًا. ارفع الدقة إلى الدقة الأصلية، واضبط معدل التحديث على 120Hz، وارفع معدل البت إلى الحد الأقصى — هذه هي أفضل طريقة للعب ألعاب التصويب التنافسية مثل Fortnite على Linux.

يمكنك أيضًا تحويل جهاز Omarchy إلى مضيف عن طريق تشغيل `omarchy install service sunshine`، والذي يثبّت Sunshine ويفتح منافذ بث Moonlight لشبكة LAN وTailscale الخاصة بك.

## Battle.net

ثبّت [Battle.net](https://eu.shop.battle.net/en-us) عن طريق اختيار _Install > Gaming > Battle.net_ من قائمة Omarchy (`Super + Space`). يمنحك هذا عناوين مثل Diablo وStarcraft وWorld of Warcraft كتثبيت مستقل يعمل تحت GE-Proton — دون الحاجة إلى Steam أو Lutris أو Heroic.

 ![gaming-starcraft](images/gaming-starcraft.webp)

## Lutris (ألعاب Windows)

ثبّت [Lutris](https://lutris.net/) عن طريق اختيار _Install > Gaming > Lutris_ من قائمة Omarchy (`Super + Space`). Lutris هي الطريقة للعب ألعاب Windows من متاجر مثل EA وUbisoft Connect التي لا تحتوي على أداة تثبيت خاصة بها أعلاه.

عملية التثبيت متعثرة قليلاً ويبدو في بعض الأحيان وكأن لا شيء يحدث — فقط كن صبورًا، فهي تعمل في الخلفية.

## Heroic Launcher

ثبّت [Heroic Launcher](https://heroicgameslauncher.com/) عن طريق اختيار _Install > Gaming > Heroic Launcher_ من قائمة Omarchy (`Super + Space`). Heroic هو مشغّل مفتوح المصدر للألعاب من GOG وAmazon Prime Gaming، ويمكنه أيضًا تشغيل مكتبة Epic Games الخاصة بك.

مثل Lutris، قد يبدو بطيئًا ومتعثرًا أثناء تثبيت الألعاب. امنحه الوقت.
