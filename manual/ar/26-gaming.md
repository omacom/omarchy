# الألعاب

Omarchy ليس فقط من أجل _pRoDUcTiVItY_، بل للمتعة أيضًا، وما الذي يمكن أن يكون أكثر متعة من الألعاب؟ يأتي Omarchy مع مجموعة كاملة من خيارات الألعاب — Steam و RetroArch للعب الأصلي والريترو، و Epic Games Launcher و Battle.net و Lutris و Heroic للمتاجر غير Steam، و Moonlight لبث ألعاب PC، و Xbox Cloud Gaming + NVIDIA GeForce NOW للعب السحابي، بالإضافة إلى Minecraft الخالدة.

بفضل عمل Valve المذهل على [طبقة التوافق Proton](https://en.wikipedia.org/wiki/Proton_(software))، أصبح هناك الآن عشرات الآلاف من الألعاب الحديثة القابلة للعب على Linux. أوه، وهل كنت تعلم أن [Steam Deck](https://store.steampowered.com/steamdeck/) يعمل فعليًا بنظام Arch!

توجد جميع مثبّتات الألعاب تحت _تثبيت > الألعاب_ في قائمة Omarchy (`Super + Space`). إذا أردت يومًا التراجع عن أي منها، فاستخدم _إزالة > الألعاب_. تُقدَّم Epic Games و Minecraft و NVIDIA GeForce NOW و Battle.net و Lutris و Heroic على أجهزة x86 فقط.

أثناء تركيز لعبة ما، يبتعد مؤشر الفأرة عن الطريق: يختفي بعد بضع ثوانٍ من بقائه ثابتًا، ويعود عندما تحرّك الفأرة. هذا مفيد عندما تلعب باستخدام يد تحكّم.

## Steam

ثبّت [Steam](https://store.steampowered.com/) باختيار _تثبيت > الألعاب > Steam_ من قائمة Omarchy (`Super + Space`).

بعد تثبيته، ستتمكن من تشغيل Steam باستخدام `Super + Space`.

لاحظ أن Steam قد يستغرق من 10 إلى 20 ثانية ليبدأ، ولن يوفّر أي مؤشر بصري على أنه قيد التحميل.

 ![gaming-steam](images/gaming-steam.webp)

## Epic Games

ثبّت [Epic Games Launcher](https://launcher.epicgames.com/) باختيار _تثبيت > الألعاب > Epic Games_ من قائمة Omarchy (`Super + Space`). هذا هو مشغّل Epic الأصلي الخاص بها لنظام Linux، ولا يزال في مرحلة المعاينة، ويقوم بإعداد Proton من تلقاء نفسه في أول مرة تحتاج فيها لعبة Windows إليه. الألعاب التي تعتمد على مكافحة الغش، مثل Fortnite، لا تعمل على Linux بعد.

## RetroArch

ثبّت [RetroArch](https://www.retroarch.com/) باختيار _تثبيت > الألعاب > RetroArch_ من قائمة Omarchy (`Super + Space`). يأتي مع المجموعة الكاملة من أنوية libretro، لذا فجميع الأنظمة الكلاسيكية مغطّاة.

تمت تهيئة RetroArch مسبقًا بالكامل باستخدام تظليل CRT Royale الجميل للحصول على ذلك المظهر الريترو المثالي.

للبدء:

1. ضع ملفات BIOS في `~/Games/bios` وملفات ROMs في `~/Games/roms`.
2. شغّل RetroArch باستخدام `Super + Space` وكتابة `retro`.
3. امسح دليل `~/Games/roms` وستكون جاهزًا للعب.

يمكنك أيضًا منح لعبة مفضّلة إدخالًا خاصًا بها في مشغّل التطبيقات باستخدام _تثبيت > الألعاب > RetroArch Game Launcher_، الذي يتيح لك اختيار نواة و ROM، والانتقال مباشرة إلى اللعبة من `Super + Space`.

 ![gaming-retroarch](images/gaming-retroarch.webp)

## Xbox Cloud Gaming

ثبّت تطبيق الويب Xbox Cloud Gaming باختيار _تثبيت > الألعاب > Xbox Cloud Gaming_ من قائمة Omarchy (`Super + Space`). إنه «مجرد» تطبيق ويب للخدمة، لكنه سريع في البدء ويعمل بشكل رائع بدقة 1080p.

إذا كان لديك Xbox Game Pass بالفعل، فهذه طريقة قوية للعب Fortnite وعناوين أخرى لا يمكنك تشغيلها أصليًا على Linux.

 ![gaming-xbox-cloud](images/gaming-xbox-cloud.webp)

## NVIDIA GeForce Now

ثبّت خدمة الألعاب السحابية [NVIDIA GeForce NOW](https://www.nvidia.com/en-us/geforce-now/) باختيار _تثبيت > الألعاب > NVIDIA GeForce NOW_ من قائمة Omarchy (`Super + Space`). طريقة رائعة أخرى للعب العناوين غير المتوفرة أصليًا على Linux.

 ![gaming-geforce-now](images/gaming-geforce-now.webp)

## Minecraft

ثبّت Minecraft باختيار _تثبيت > الألعاب > Minecraft_ من قائمة Omarchy (`Super + Space`).

كما هو الحال مع Steam، لاحظ أن الأمر قد يستغرق بعض الوقت بعد تسجيل الدخول أو بدء التشغيل حتى تظهر الشاشة التالية، ولن تحصل على أي مؤشر أثناء انتظارك.

 ![gaming-minecraft](images/gaming-minecraft.webp)

## Xbox Controllers

ثبّت دعم يد تحكّم Xbox عبر Bluetooth باختيار _تثبيت > الألعاب > Xbox Controllers_ من قائمة Omarchy (`Super + Space`). قرن يد التحكّم عبر Bluetooth (`Super + Ctrl + B`) وستعمل في جميع ألعابك. لا تحتاج إلى هذا إذا كنت تصل يد التحكّم سلكيًا فقط باستخدام كابل USB-C.

## Moonlight (بث الألعاب من PC)

ثبّت [عميل Moonlight](https://github.com/moonlight-stream/moonlight-qt) باختيار _تثبيت > الألعاب > Moonlight_ من قائمة Omarchy (`Super + Space`)، ويمكنك بث الألعاب من جهاز PC يعمل بنظام Windows ويشغّل [Sunshine](https://app.lizardbyte.dev/Sunshine/).

إذا كان كل من جهاز Omarchy وجهاز الألعاب البعيد موصّلَين سلكيًا، فستكون التجربة لا يمكن تمييزها عن اللعب محليًا. ارفع الدقة إلى الدقة الأصلية، واضبط معدل التحديث على 120Hz، وارفع معدل البت إلى الحد الأقصى — هذه هي أفضل طريقة للعب ألعاب التصويب التنافسية مثل Fortnite على Linux.

يمكنك أيضًا تحويل جهاز Omarchy إلى المضيف بتشغيل `omarchy install service sunshine`، الذي يثبّت Sunshine ويفتح منافذ بث Moonlight لشبكة LAN و Tailscale الخاصة بك.

## Battle.net

ثبّت [Battle.net](https://eu.shop.battle.net/en-us) باختيار _تثبيت > الألعاب > Battle.net_ من قائمة Omarchy (`Super + Space`). يمنحك هذا عناوين مثل Diablo و Starcraft و World of Warcraft كتثبيت مستقل يعمل تحت GE-Proton — لا حاجة إلى Steam أو Lutris أو Heroic.

 ![gaming-starcraft](images/gaming-starcraft.webp)

## Lutris (ألعاب Windows)

ثبّت [Lutris](https://lutris.net/) باختيار _تثبيت > الألعاب > Lutris_ من قائمة Omarchy (`Super + Space`). Lutris هو الطريقة للعب ألعاب Windows من متاجر مثل EA و Ubisoft Connect التي ليس لها مثبّت خاص بها أعلاه.

التثبيت متعثّر قليلًا ويبدو أحيانًا وكأن شيئًا لا يحدث — كن صبورًا فقط، فهو يعمل في الخلفية.

## Heroic Launcher

ثبّت [Heroic Launcher](https://heroicgameslauncher.com/) باختيار _تثبيت > الألعاب > Heroic Launcher_ من قائمة Omarchy (`Super + Space`). Heroic هو مشغّل مفتوح المصدر لألعاب GOG و Amazon Prime Gaming، ويمكنه أيضًا تشغيل مكتبة Epic Games الخاصة بك.

كما هو الحال مع Lutris، قد يبدو بطيئًا ومتعثّرًا أثناء تثبيت الألعاب. أعطه وقته.
