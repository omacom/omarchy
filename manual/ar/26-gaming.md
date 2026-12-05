# الألعاب

Omarchy ليس مخصصًا فقط لـ _pRoDUcTiVItY_، بل للمتعة أيضًا، وما المتعة التي تفوق الألعاب؟ يأتي Omarchy مع مجموعة كاملة من خيارات الألعاب — Steam وRetroArch للعب الأصلي والكلاسيكي، وEpic Games Launcher وBattle.net وLutris وHeroic للمتاجر غير Steam، وMoonlight لبث ألعاب PC، وXbox Cloud Gaming + NVIDIA GeForce NOW للعب السحابي، بالإضافة إلى Minecraft التي لا تنتهي صلاحيتها أبدًا.

بفضل عمل Valve المذهل على [طبقة توافق Proton](https://en.wikipedia.org/wiki/Proton_(software))، أصبح هناك الآن عشرات الآلاف من الألعاب الحديثة القابلة للعب على Linux. أوه، وهل كنت تعلم أن [Steam Deck](https://store.steampowered.com/steamdeck/) يعمل في الواقع بنظام Arch!

توجد جميع مثبّتات الألعاب ضمن _تثبيت > الألعاب_ في قائمة Omarchy (`Super + Space`). وإذا أردت التراجع عن أي منها، فاستخدم _إزالة > الألعاب_. تُتاح Epic Games وMinecraft وNVIDIA GeForce NOW وBattle.net وLutris وHeroic على أجهزة x86 فقط.

أثناء تركيز لعبة ما، يبتعد مؤشر الفأرة عن الطريق: يختفي بعد بضع ثوانٍ من السكون، ويعود عند تحريك الفأرة. وهذا مفيد عند اللعب بوحدة تحكم.

## Steam

ثبّت [Steam](https://store.steampowered.com/) باختيار _تثبيت > الألعاب > Steam_ من قائمة Omarchy (`Super + Space`).

بعد تثبيته، ستتمكن من تشغيل Steam باستخدام `Super + Space`.

لاحظ أن Steam قد يستغرق من 10 إلى 20 ثانية ليبدأ، ولن يقدم أي مؤشر مرئي على أنه قيد التحميل.

 ![gaming-steam](images/gaming-steam.webp)

## Epic Games

ثبّت [Epic Games Launcher](https://launcher.epicgames.com/) باختيار _تثبيت > الألعاب > Epic Games_ من قائمة Omarchy (`Super + Space`).

### Fortnite

تعمل Fortnite على Omarchy ضمن نسخة Linux التجريبية من Epic، على أجهزة PC المزودة بمعالجات Intel وAMD مع إعداد Secure Boot:

1. قم بإعداد [Secure Boot](48-security.md#secure-boot).
2. ثبّت Epic Games Launcher، وسجّل الدخول، وثبّت Fortnite.
3. ابدأ Fortnite واتبع أي مطالبات من Easy Anti-Cheat.

البطولات غير متاحة في نسخة Linux التجريبية بعد. راجع [الأسئلة الشائعة حول نسخة Linux التجريبية من Epic](https://onlineservices.epicgames.com/news/eac-linux-v2-brings-fortnite-to-linux-in-beta).

## RetroArch

ثبّت [RetroArch](https://www.retroarch.com/) باختيار _تثبيت > الألعاب > RetroArch_ من قائمة Omarchy (`Super + Space`). يأتي مع المجموعة الكاملة من أنوية libretro، لذا فإن جميع الأنظمة الكلاسيكية مشمولة.

RetroArch مهيأ بالكامل مسبقًا مع تظليل CRT Royale الجميل للحصول على ذلك المظهر الكلاسيكي المثالي. قائمته عبارة عن غروب شمس بفن البكسل فوق شبكة نيون، مرسومة بألوان سِمتك الحالية، مع صورة غلاف بجانب كل لعبة بمجرد فحص ملفات ROM الخاصة بك. بدّل السمات وستتبع القائمة ذلك في المرة التالية التي تبدأ فيها RetroArch.

للبدء:

1. ضع ملفات BIOS في `~/Games/bios` وملفات ROM في `~/Games/roms`.
2. شغّل RetroArch باستخدام `Super + Space` وكتابة `retro`.
3. افحص دليل `~/Games/roms` وستكون جاهزًا للعب.

يمكنك أيضًا منح لعبة مفضلة إدخالها الخاص في مشغّل التطبيقات باستخدام _تثبيت > الألعاب > RetroArch Game Launcher_، والذي يتيح لك اختيار نواة وملف ROM، والانتقال مباشرة إلى اللعبة من `Super + Space`.

 ![gaming-retroarch](images/gaming-retroarch.webp)

## Xbox Cloud Gaming

ثبّت تطبيق Xbox Cloud Gaming على الويب باختيار _تثبيت > الألعاب > Xbox Cloud Gaming_ من قائمة Omarchy (`Super + Space`). إنه «مجرد» تطبيق ويب للخدمة، لكنه سريع البدء ويعمل بشكل رائع بدقة 1080p.

حيثما تتوفر الخدمة، تُبث Fortnite مجانًا باستخدام حساب Microsoft، وتفتح خطط Game Pass المزودة باللعب السحابي بقية الكتالوج.

 ![gaming-xbox-cloud](images/gaming-xbox-cloud.webp)

## NVIDIA GeForce Now

ثبّت خدمة الألعاب السحابية [NVIDIA GeForce NOW](https://www.nvidia.com/en-us/geforce-now/) باختيار _تثبيت > الألعاب > NVIDIA GeForce NOW_ من قائمة Omarchy (`Super + Space`). طريقة رائعة أخرى للعب عناوين غير متاحة أصلاً على Linux.

 ![gaming-geforce-now](images/gaming-geforce-now.webp)

## Minecraft

ثبّت Minecraft باختيار _تثبيت > الألعاب > Minecraft_ من قائمة Omarchy (`Super + Space`).

كما هو الحال مع Steam، لاحظ أن الأمر قد يستغرق بعض الوقت بعد تسجيل الدخول أو بدء التشغيل حتى تظهر الشاشة التالية، ولن تحصل على أي مؤشر أثناء الانتظار.

 ![gaming-minecraft](images/gaming-minecraft.webp)

## Xbox Controllers

وحدات تحكم Xbox تعمل ببساطة. وصّل واحدة بكابل USB، أو قم بإقرانها عبر Bluetooth (`Super + Ctrl + B`).

إذا استمرت وحدة تحكم لاسلكية في الوميض بعد الإقران، فشغّل _تثبيت > الألعاب > Xbox Controllers_ من قائمة Omarchy (`Super + Space`) إذا كانت موجودة هناك، ثم انسَ وحدة التحكم وقم بإقرانها مرة أخرى. قد تحتاج أجهزة Bluetooth الأخرى إلى الإقران مرة أخرى أيضًا.

إذا ثبّتّ نواة أخرى أو منعت نواة Omarchy من التحديثات، فإن _تثبيت > الألعاب > Xbox Controllers_ يضيف دعم Bluetooth للاستخدام مع إيقاف Secure Boot. للتبديل إلى برنامج التشغيل الموقّع، عد إلى نواة Omarchy فقط، ودعها تتحدث، ثم شغّل `omarchy install gaming xbox-controllers`.

## Gaming Tools

ثبّت MangoHud وGamescope وGameMode دفعة واحدة باختيار _تثبيت > الألعاب > Gaming Tools_ من قائمة Omarchy (`Super + Space`). استخدمها من خيارات تشغيل اللعبة في Steam أو مشغّل آخر: يعرض `MANGOHUD=1 %command%` تراكبًا يتضمن FPS وأزمنة الإطارات، ويمنح `gamemoderun %command%` اللعبة أولوية CPU، ويشغّل `gamescope -f -- %command%` اللعبة في مركّب مصغّر خاص بها. سجّل الخروج ثم سجّل الدخول مرة أخرى بعد التثبيت حتى يتمكن GameMode من تطبيق تعزيزات الأولوية الخاصة به.

## Moonlight (Game streaming from a PC)

ثبّت [Moonlight client](https://github.com/moonlight-stream/moonlight-qt) باختيار _تثبيت > الألعاب > Moonlight_ من قائمة Omarchy (`Super + Space`)، ويمكنك بث الألعاب من جهاز PC يعمل بنظام Windows ويشغّل [Sunshine](https://app.lizardbyte.dev/Sunshine/).

إذا كان كلا الجهازين موصولين سلكيًا، فسيبدو البث وكأنه محلي. اضبط الدقة الأصلية و120Hz وأقصى معدل بت، ويمكنك لعب ألعاب Windows فقط مثل Valorant أو Call of Duty من سطح مكتب Omarchy الخاص بك.

يمكنك أيضًا تحويل جهاز Omarchy إلى المضيف بتشغيل `omarchy install service sunshine`، والذي يثبّت Sunshine ويفتح منافذ بث Moonlight لشبكة LAN وTailscale الخاصة بك.

## Battle.net

ثبّت [Battle.net](https://eu.shop.battle.net/en-us) باختيار _تثبيت > الألعاب > Battle.net_ من قائمة Omarchy (`Super + Space`). يمنحك هذا عناوين مثل Diablo وStarcraft وWorld of Warcraft كتثبيت مستقل يعمل تحت GE-Proton — دون الحاجة إلى Steam أو Lutris أو Heroic.

 ![gaming-starcraft](images/gaming-starcraft.webp)

## Lutris (Windows games)

ثبّت [Lutris](https://lutris.net/) باختيار _تثبيت > الألعاب > Lutris_ من قائمة Omarchy (`Super + Space`). Lutris هو الطريقة للعب ألعاب Windows من متاجر مثل EA وUbisoft Connect التي ليس لها مثبّت خاص بها أعلاه.

التثبيت متعثر بعض الشيء ويبدو وكأن شيئًا لا يحدث في بعض الأحيان — فقط كن صبورًا، فهو يعمل في الخلفية.

## Heroic Launcher

ثبّت [Heroic Launcher](https://heroicgameslauncher.com/) باختيار _تثبيت > الألعاب > Heroic Launcher_ من قائمة Omarchy (`Super + Space`). Heroic هو مشغّل مفتوح المصدر لألعاب GOG وAmazon Prime Gaming، ويمكنه أيضًا تشغيل مكتبة Epic Games الخاصة بك.

مثل Lutris، قد يبدو بطيئًا ومتعثرًا أثناء تثبيت الألعاب. امنحه الوقت.
