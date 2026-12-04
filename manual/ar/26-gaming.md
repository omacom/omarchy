# الألعاب

Omarchy ليس مخصصًا لـ _الإنتاجية_ فحسب، بل للمتعة أيضًا، وما الذي يمكن أن يكون أكثر متعة من الألعاب؟ يأتي Omarchy مزودًا بمجموعة كاملة من خيارات الألعاب — Steam وRetroArch للتشغيل الأصلي واللعب الكلاسيكي، وEpic Games Launcher وBattle.net وLutris وHeroic للمتاجر غير التابعة لـ Steam، وMoonlight لبث الألعاب من PC، وXbox Cloud Gaming + NVIDIA GeForce NOW للعب السحابي، بالإضافة إلى Minecraft دائمة الحضور.

بفضل العمل المذهل الذي قامت به Valve على [طبقة توافق Proton](https://en.wikipedia.org/wiki/Proton_(software))، أصبح هناك الآن عشرات الآلاف من الألعاب الحديثة القابلة للعب على Linux. أوه، وهل كنت تعلم أن [Steam Deck](https://store.steampowered.com/steamdeck/) يعمل فعليًا بنظام Arch!

توجد جميع مثبتات الألعاب ضمن _تثبيت > الألعاب_ في قائمة Omarchy (`Super + Space`). وإذا أردت التراجع عن أي منها في أي وقت، فاستخدم _إزالة > الألعاب_. تتوفر Epic Games وMinecraft وNVIDIA GeForce NOW وBattle.net وLutris وHeroic على أجهزة x86 فقط.

أثناء تركيز لعبة ما، يبتعد مؤشر الفأرة عن الطريق: يختفي بعد بضع ثوانٍ من بقائه ساكنًا، ويعود عند تحريك الفأرة. هذا مفيد عند اللعب بوحدة تحكم.

## Steam

ثبّت [Steam](https://store.steampowered.com/) عن طريق اختيار _تثبيت > الألعاب > Steam_ من قائمة Omarchy (`Super + Space`).

بعد تثبيته، ستتمكن من تشغيل Steam باستخدام `Super + Space`.

لاحظ أن Steam قد يستغرق من 10 إلى 20 ثانية ليبدأ، ولن يقدم أي مؤشر بصري على أنه قيد التحميل.

 ![gaming-steam](images/gaming-steam.webp)

## Epic Games

ثبّت [Epic Games Launcher](https://launcher.epicgames.com/) عن طريق اختيار _تثبيت > الألعاب > Epic Games_ من قائمة Omarchy (`Super + Space`).

### Fortnite

تعمل Fortnite على Omarchy في الإصدار التجريبي لنظام Linux من Epic، على أجهزة PC المزودة بمعالجات Intel وAMD مع إعداد Secure Boot:

1. قم بإعداد [Secure Boot](48-security.md#secure-boot).
2. ثبّت Epic Games Launcher، وسجّل الدخول، وثبّت Fortnite.
3. شغّل Fortnite واتبع أي مطالبات من Easy Anti-Cheat.

لا تتوفر البطولات في الإصدار التجريبي لنظام Linux بعد. راجع [الأسئلة الشائعة حول الإصدار التجريبي لنظام Linux من Epic](https://onlineservices.epicgames.com/news/eac-linux-v2-brings-fortnite-to-linux-in-beta).

## RetroArch

ثبّت [RetroArch](https://www.retroarch.com/) عن طريق اختيار _تثبيت > الألعاب > RetroArch_ من قائمة Omarchy (`Super + Space`). يأتي مع المجموعة الكاملة من أنوية libretro، لذا فإن جميع الأنظمة الكلاسيكية مشمولة.

RetroArch مهيأ مسبقًا بالكامل مع تظليل CRT Royale الجميل للحصول على ذلك المظهر الكلاسيكي المثالي. قائمته عبارة عن غروب شمس بفن البكسل فوق شبكة نيون، مرسومة بألوان سمتك الحالية، مع صورة غلاف بجانب كل لعبة بعد أن تفحص ملفات ROM الخاصة بك. بدّل السمات وستتبع القائمة ذلك في المرة التالية التي تشغّل فيها RetroArch.

للبدء:

1. ضع ملفات BIOS في `~/Games/bios` وملفات ROM في `~/Games/roms`.
2. شغّل RetroArch باستخدام `Super + Space` وكتابة `retro`.
3. افحص دليل `~/Games/roms` وستكون جاهزًا للعب.

يمكنك أيضًا منح لعبة مفضلة مدخلًا خاصًا بها في مشغّل التطبيقات عبر _تثبيت > الألعاب > مشغّل ألعاب RetroArch_، الذي يتيح لك اختيار نواة وملف ROM، والانتقال مباشرة إلى اللعبة من `Super + Space`.

 ![gaming-retroarch](images/gaming-retroarch.webp)

## Xbox Cloud Gaming

ثبّت تطبيق Xbox Cloud Gaming على الويب عن طريق اختيار _تثبيت > الألعاب > Xbox Cloud Gaming_ من قائمة Omarchy (`Super + Space`). إنه «مجرد» تطبيق ويب للخدمة، ولكنه سريع التشغيل ويعمل بشكل رائع بدقة 1080p.

حيثما تتوفر الخدمة، تُبث Fortnite مجانًا باستخدام حساب Microsoft، وتفتح خطط Game Pass المزودة باللعب السحابي بقية الكتالوج.

 ![gaming-xbox-cloud](images/gaming-xbox-cloud.webp)

## NVIDIA GeForce Now

ثبّت خدمة الألعاب السحابية [NVIDIA GeForce NOW](https://www.nvidia.com/en-us/geforce-now/) عن طريق اختيار _تثبيت > الألعاب > NVIDIA GeForce NOW_ من قائمة Omarchy (`Super + Space`). طريقة رائعة أخرى للعب العناوين غير المتوفرة أصلًا على Linux.

 ![gaming-geforce-now](images/gaming-geforce-now.webp)

## Minecraft

ثبّت Minecraft عن طريق اختيار _تثبيت > الألعاب > Minecraft_ من قائمة Omarchy (`Super + Space`).

على غرار Steam، لاحظ أنه قد يستغرق بعض الوقت بعد تسجيل الدخول أو بدء التشغيل حتى تظهر الشاشة التالية، ولن تتلقى أي مؤشر أثناء الانتظار.

 ![gaming-minecraft](images/gaming-minecraft.webp)

## وحدات تحكم Xbox

تعمل وحدات تحكم Xbox ببساطة. وصّل واحدة بكبل USB، أو قم بإقرانها عبر Bluetooth (`Super + Ctrl + B`).

إذا استمرت وحدة تحكم لاسلكية في الوميض بعد الإقران، فشغّل _تثبيت > الألعاب > وحدات تحكم Xbox_ من قائمة Omarchy (`Super + Space`) إذا كان موجودًا، ثم انسَ وحدة التحكم وقم بإقرانها مرة أخرى. قد تحتاج أجهزة Bluetooth الأخرى إلى الإقران مرة أخرى أيضًا.

إذا كنت قد ثبّتّ نواة أخرى أو أبقيت نواة Omarchy دون تحديث، فإن _تثبيت > الألعاب > وحدات تحكم Xbox_ يضيف دعم Bluetooth للاستخدام مع إيقاف Secure Boot. للتبديل إلى المشغّل الموقّع، ارجع إلى استخدام نواة Omarchy فقط، واتركها تُحدّث، ثم شغّل `omarchy install gaming xbox-controllers`.

## Moonlight (بث الألعاب من جهاز PC)

ثبّت [عميل Moonlight](https://github.com/moonlight-stream/moonlight-qt) عن طريق اختيار _تثبيت > الألعاب > Moonlight_ من قائمة Omarchy (`Super + Space`)، ويمكنك بث الألعاب من جهاز PC يعمل بنظام Windows ويشغّل [Sunshine](https://app.lizardbyte.dev/Sunshine/).

إذا كان كلا الجهازين متصلين سلكيًا، فسيبدو البث وكأنه محلي. اضبط الدقة الأصلية، و120Hz، وأقصى معدل بت، ويمكنك لعب ألعاب Windows فقط مثل Valorant أو Call of Duty من سطح مكتب Omarchy.

يمكنك أيضًا تحويل جهاز Omarchy إلى المضيف عن طريق تشغيل `omarchy install service sunshine`، الذي يثبّت Sunshine ويفتح منافذ بث Moonlight لشبكتك المحلية LAN وTailscale.

## Battle.net

ثبّت [Battle.net](https://eu.shop.battle.net/en-us) عن طريق اختيار _تثبيت > الألعاب > Battle.net_ من قائمة Omarchy (`Super + Space`). يمنحك هذا عناوين مثل Diablo وStarcraft وWorld of Warcraft كتثبيت مستقل يعمل تحت GE-Proton — دون الحاجة إلى Steam أو Lutris أو Heroic.

 ![gaming-starcraft](images/gaming-starcraft.webp)

## Lutris (ألعاب Windows)

ثبّت [Lutris](https://lutris.net/) عن طريق اختيار _تثبيت > الألعاب > Lutris_ من قائمة Omarchy (`Super + Space`). Lutris هو الطريقة للعب ألعاب Windows من متاجر مثل EA وUbisoft Connect التي ليس لديها مثبت خاص بها أعلاه.

التثبيت متعثر بعض الشيء ويبدو أحيانًا وكأن شيئًا لا يحدث — كن صبورًا فقط، إنه يعمل في الخلفية.

## Heroic Launcher

ثبّت [Heroic Launcher](https://heroicgameslauncher.com/) عن طريق اختيار _تثبيت > الألعاب > Heroic Launcher_ من قائمة Omarchy (`Super + Space`). Heroic هو مشغّل مفتوح المصدر لألعاب GOG وAmazon Prime Gaming، ويمكنه أيضًا تشغيل مكتبة Epic Games الخاصة بك.

مثل Lutris، يمكن أن يبدو بطيئًا ومتعثرًا أثناء تثبيت الألعاب. امنحه الوقت.
