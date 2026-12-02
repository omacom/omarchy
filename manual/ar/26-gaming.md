# الألعاب

Omarchy ليس مخصصًا فقط لـ _pRoDUcTiVItY_، بل للمتعة أيضًا، وما الذي يمكن أن يكون أكثر متعة من الألعاب؟ يأتي Omarchy مع مجموعة كاملة من خيارات الألعاب — Steam وRetroArch للعب الأصلي والكلاسيكي القديم، وEpic Games Launcher وBattle.net وLutris وHeroic للمتاجر غير التابعة لـ Steam، وMoonlight لبث ألعاب PC، وXbox Cloud Gaming + NVIDIA GeForce NOW للعب السحابي، بالإضافة إلى Minecraft الخالدة.

بفضل عمل Valve المذهل على [طبقة التوافق Proton](https://en.wikipedia.org/wiki/Proton_(software))، أصبح هناك الآن عشرات الآلاف من الألعاب الحديثة القابلة للعب على Linux. أوه، وهل كنت تعلم أن [Steam Deck](https://store.steampowered.com/steamdeck/) يعمل فعليًا بنظام Arch!

توجد جميع مثبّتات الألعاب ضمن _تثبيت > الألعاب_ في قائمة Omarchy (`Super + Space`). وإذا أردت يومًا التراجع عن أي منها، فاستخدم _إزالة > الألعاب_. يُتاح Epic Games Launcher وMinecraft وNVIDIA GeForce NOW وBattle.net وLutris وHeroic على أجهزة x86 فقط.

## Steam

ثبّت [Steam](https://store.steampowered.com/) عن طريق اختيار _تثبيت > الألعاب > Steam_ من قائمة Omarchy (`Super + Space`).

بعد تثبيته، ستتمكن من تشغيل Steam باستخدام `Super + Space`.

لاحظ أن Steam قد يستغرق من 10 إلى 20 ثانية ليبدأ، ولن يقدم أي إشارة بصرية على أنه قيد التحميل.

 ![gaming-steam](images/gaming-steam.webp)

## Epic Games

ثبّت [Epic Games Launcher](https://launcher.epicgames.com/) عن طريق اختيار _تثبيت > الألعاب > Epic Games Launcher_ من قائمة Omarchy (`Super + Space`). هذا هو مشغّل Epic الأصلي الخاص بها لنظام Linux، ولا يزال في مرحلة المعاينة، وهو يقوم بإعداد Proton من تلقاء نفسه في أول مرة تحتاج فيها لعبة Windows إليه. الألعاب التي تعتمد على مكافحة الغش، مثل Fortnite، لا تعمل على Linux بعد.

## RetroArch

ثبّت [RetroArch](https://www.retroarch.com/) عن طريق اختيار _تثبيت > الألعاب > RetroArch_ من قائمة Omarchy (`Super + Space`). يأتي مع المجموعة الكاملة من نوى libretro، بحيث تكون جميع الأنظمة الكلاسيكية مشمولة.

يأتي RetroArch مهيّأً بالكامل مسبقًا مع تظليل CRT Royale الجميل للحصول على ذلك المظهر الكلاسيكي القديم المثالي.

للبدء:

1. ضع ملفات BIOS في `~/Games/bios` وملفات ROMs في `~/Games/roms`.
2. شغّل RetroArch باستخدام `Super + Space` وكتابة `retro`.
3. امسح دليل `~/Games/roms` وستكون جاهزًا للعب.

يمكنك أيضًا منح لعبة مفضلة إدخالًا خاصًا بها في مشغّل التطبيقات باستخدام _تثبيت > الألعاب > RetroArch Game Launcher_، والذي يتيح لك اختيار نواة وملف ROM، والانتقال مباشرة إلى اللعبة من `Super + Space`.

 ![gaming-retroarch](images/gaming-retroarch.webp)

## Xbox Cloud Gaming

ثبّت تطبيق الويب Xbox Cloud Gaming عن طريق اختيار _تثبيت > الألعاب > Xbox Cloud Gaming_ من قائمة Omarchy (`Super + Space`). إنه «مجرد» تطبيق ويب للخدمة، لكنه سريع التشغيل ويعمل بشكل رائع بدقة 1080p.

إذا كان لديك Xbox Game Pass بالفعل، فهذه طريقة قوية للعب Fortnite وعناوين أخرى لا يمكنك تشغيلها أصلًا على Linux.

 ![gaming-xbox-cloud](images/gaming-xbox-cloud.webp)

## NVIDIA GeForce Now

ثبّت خدمة الألعاب السحابية [NVIDIA GeForce NOW](https://www.nvidia.com/en-us/geforce-now/) عن طريق اختيار _تثبيت > الألعاب > NVIDIA GeForce NOW_ من قائمة Omarchy (`Super + Space`). طريقة رائعة أخرى للعب العناوين غير المتاحة أصلًا على Linux.

 ![gaming-geforce-now](images/gaming-geforce-now.webp)

## Minecraft

ثبّت Minecraft عن طريق اختيار _تثبيت > الألعاب > Minecraft_ من قائمة Omarchy (`Super + Space`).

مثل Steam، لاحظ أن الأمر قد يستغرق بعض الوقت بعد تسجيل الدخول أو بدء التشغيل حتى تظهر الشاشة التالية، ولن تحصل على أي إشارة أثناء الانتظار.

 ![gaming-minecraft](images/gaming-minecraft.webp)

## Xbox Controllers

ثبّت دعم وحدات تحكم Xbox عبر Bluetooth عن طريق اختيار _تثبيت > الألعاب > Xbox Controllers_ من قائمة Omarchy (`Super + Space`). قم بإقران وحدات التحكم عبر Bluetooth (`Super + Ctrl + B`) وستعمل في جميع ألعابك. لست بحاجة إلى هذا إذا كنت توصل وحدة التحكم سلكيًا فقط باستخدام كابل USB-C.

## Moonlight (Game streaming from a PC)

ثبّت [عميل Moonlight](https://github.com/moonlight-stream/moonlight-qt) عن طريق اختيار _تثبيت > الألعاب > Moonlight_ من قائمة Omarchy (`Super + Space`)، ويمكنك بث الألعاب من جهاز PC يعمل بنظام Windows ويشغّل [Sunshine](https://app.lizardbyte.dev/Sunshine/).

إذا كان كل من جهاز Omarchy وجهاز الألعاب البعيد موصّلين سلكيًا، فستكون التجربة لا يمكن تمييزها عن اللعب محليًا. ارفع الدقة إلى الدقة الأصلية، واضبط معدل التحديث على 120Hz، وارفع معدل البت إلى الحد الأقصى — هذه هي أفضل طريقة للعب ألعاب التصويب التنافسية مثل Fortnite على Linux.

يمكنك أيضًا تحويل جهاز Omarchy إلى المضيف عن طريق تشغيل `omarchy install service sunshine`، والذي يثبّت Sunshine ويفتح منافذ بث Moonlight لشبكة LAN وTailscale لديك.

## Battle.net

ثبّت [Battle.net](https://eu.shop.battle.net/en-us) عن طريق اختيار _تثبيت > الألعاب > Battle.net_ من قائمة Omarchy (`Super + Space`). يمنحك هذا عناوين مثل Diablo وStarcraft وWorld of Warcraft كتثبيت مستقل يعمل تحت GE-Proton — دون الحاجة إلى Steam أو Lutris أو Heroic.

 ![gaming-starcraft](images/gaming-starcraft.webp)

## Lutris (Windows games)

ثبّت [Lutris](https://lutris.net/) عن طريق اختيار _تثبيت > الألعاب > Lutris_ من قائمة Omarchy (`Super + Space`). Lutris هو الطريقة للعب ألعاب Windows من متاجر مثل EA وUbisoft Connect التي ليس لها مثبّت خاص بها أعلاه.

التثبيت متعثر بعض الشيء ويبدو أحيانًا وكأن شيئًا لا يحدث — كن صبورًا فقط، فهو يعمل في الخلفية.

## Heroic Launcher

ثبّت [Heroic Launcher](https://heroicgameslauncher.com/) عن طريق اختيار _تثبيت > الألعاب > Heroic Launcher_ من قائمة Omarchy (`Super + Space`). Heroic هو مشغّل مفتوح المصدر لألعاب GOG وAmazon Prime Gaming، ويمكنه أيضًا تشغيل مكتبة Epic Games لديك.

مثل Lutris، قد يبدو بطيئًا ومتعثرًا أثناء تثبيت الألعاب. امنحه الوقت.
