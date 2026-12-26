# الألعاب

Omarchy ليس مخصصًا للإنتاجية فقط، بل للمتعة أيضًا، وما الذي يفوق الألعاب متعةً؟ بفضل العمل المذهل الذي قامت به Valve على [طبقة التوافق Proton](https://en.wikipedia.org/wiki/Proton_(software))، التي تتيح تشغيل ألعاب Windows على Linux، أصبحت هناك الآن عشرات الآلاف من الألعاب الحديثة القابلة للعب هنا. أوه، وهل كنت تعلم أن [Steam Deck](https://store.steampowered.com/steamdeck/) يعمل فعليًا بنظام Arch!

توجد جميع مثبّتات الألعاب تحت _تثبيت > الألعاب_ في قائمة Omarchy (`Super + Space`)، ويقوم _إزالة > الألعاب_ بالتراجع عن أي منها. بمجرد التثبيت، يمكنك بدء كل منها بكتابة اسمها هناك، تمامًا مثل أي تطبيق آخر.

| المثبّت | الغرض منه | الأجهزة |
| --- | --- | --- |
| [Steam](#steam) | مكتبة Steam لديك، مع تشغيل ألعاب Windows عبر Proton | الكل |
| [Epic Games](#epic-games) | مشغّل Epic Games Launcher، بما في ذلك Fortnite | x86 فقط |
| [Battle.net](#battlenet) | Diablo، وStarcraft، وWorld of Warcraft | x86 فقط |
| [Lutris](#lutris-windows-games) | ألعاب Windows من متاجر مثل EA وUbisoft Connect | x86 فقط |
| [Heroic Launcher](#heroic-launcher) | GOG، وAmazon Prime Gaming، ومكتبة Epic لديك | x86 فقط |
| [RetroArch](#retroarch) | محاكاة الأنظمة الكلاسيكية | الكل |
| [Minecraft](#minecraft) | Minecraft | x86 فقط |
| [Xbox Cloud Gaming](#xbox-cloud-gaming) | البث السحابي من Microsoft | الكل |
| [NVIDIA GeForce NOW](#nvidia-geforce-now) | البث السحابي من NVIDIA | x86 فقط |
| [Moonlight](#moonlight-game-streaming-from-a-pc) | البث من كمبيوتر الألعاب الخاص بك | الكل |
| [Xbox Controllers](#xbox-controllers) | إصلاح لأيدي التحكم اللاسلكية التي لا تقترن | الكل |

بينما تكون اللعبة في التركيز، يبتعد مؤشر الفأرة عن الطريق: يختفي بعد بضع ثوانٍ من السكون، ويعود عندما تحرك الفأرة. هذا مفيد عندما تلعب بيد تحكم.

## Steam

ثبّت [Steam](https://store.steampowered.com/) عبر _تثبيت > الألعاب > Steam_.

لاحظ أن Steam قد يستغرق من 10 إلى 20 ثانية ليبدأ، ولن يقدم أي مؤشر مرئي على أنه قيد التحميل.

![متجر Steam يعمل على Omarchy](images/gaming-steam.webp)

## Epic Games

ثبّت [Epic Games Launcher](https://launcher.epicgames.com/) عبر _تثبيت > الألعاب > Epic Games_.

### Fortnite

تعمل Fortnite على Omarchy في الإصدار التجريبي من Epic لنظام Linux، على أجهزة Intel وAMD مع إعداد Secure Boot:

1. قم بإعداد [Secure Boot](49-security.md#secure-boot).
2. ثبّت Epic Games Launcher، وسجّل الدخول، وثبّت Fortnite.
3. ابدأ Fortnite واتبع أي مطالبات من Easy Anti-Cheat.

البطولات غير متاحة في الإصدار التجريبي لنظام Linux بعد. راجع [الأسئلة الشائعة حول الإصدار التجريبي لـ Epic على Linux](https://onlineservices.epicgames.com/news/eac-linux-v2-brings-fortnite-to-linux-in-beta).

## Battle.net

ثبّت [Battle.net](https://eu.shop.battle.net/en-us) عبر _تثبيت > الألعاب > Battle.net_. يمنحك هذا عناوين مثل Diablo، وStarcraft، وWorld of Warcraft كتثبيت مستقل يعمل تحت GE-Proton (إصدار مجتمعي من Proton)، لذا لا حاجة إلى Steam أو Lutris أو Heroic.

![StarCraft تعمل عبر Battle.net](images/gaming-starcraft.webp)

## Lutris (ألعاب Windows)

ثبّت [Lutris](https://lutris.net/) عبر _تثبيت > الألعاب > Lutris_. Lutris هو الطريقة لتشغيل ألعاب Windows من متاجر مثل EA وUbisoft Connect التي ليس لها مثبّت خاص بها هنا.

التثبيت متعثر بعض الشيء ويبدو أحيانًا وكأن شيئًا لا يحدث. فقط كن صبورًا، فهو يعمل في الخلفية.

## Heroic Launcher

ثبّت [Heroic Launcher](https://heroicgameslauncher.com/) عبر _تثبيت > الألعاب > Heroic Launcher_. Heroic هو مشغّل مفتوح المصدر لألعاب GOG وAmazon Prime Gaming، ويمكنه أيضًا تشغيل مكتبة Epic Games لديك.

مثل Lutris، قد يبدو بطيئًا ومتعثرًا أثناء تثبيت الألعاب. أعطه وقتًا.

## RetroArch

ثبّت [RetroArch](https://www.retroarch.com/) عبر _تثبيت > الألعاب > RetroArch_. يأتي مع المجموعة الكاملة من أنوية libretro (المحاكيات نفسها)، لذا فإن جميع الأنظمة الكلاسيكية مشمولة.

RetroArch مهيأ بالكامل مسبقًا باستخدام تظليل CRT Royale الجميل للحصول على مظهر كلاسيكي مثالي. قائمته عبارة عن غروب شمس بفن البكسل فوق شبكة نيون، مرسومة بألوان نسقك الحالي، مع صورة غلاف بجانب كل لعبة بمجرد فحص ملفات ROM لديك. بدّل النسق وستتبعه القائمة في المرة التالية التي تبدأ فيها RetroArch.

للبدء:

1. ضع ملفات BIOS في `~/Games/bios` وملفات ROM في `~/Games/roms`.
2. شغّل RetroArch بالضغط على `Super + Space` وكتابة `retro`.
3. افحص دليل `~/Games/roms` وستكون جاهزًا للعب.

يمكنك أيضًا منح لعبتك المفضلة إدخالًا خاصًا بها في قائمة Omarchy عبر _تثبيت > الألعاب > RetroArch Game Launcher_، الذي يتيح لك اختيار نواة وملف ROM، والانتقال مباشرة إلى اللعبة من `Super + Space`.

![لعبة أركيد تعمل في RetroArch مع مرشح CRT](images/gaming-retroarch.webp)

## Minecraft

ثبّت Minecraft عبر _تثبيت > الألعاب > Minecraft_.

مثل Steam، قد يستغرق الأمر بعض الوقت بعد تسجيل الدخول أو البدء حتى تظهر الشاشة التالية، ولن تحصل على أي مؤشر أثناء الانتظار.

![مشغّل Minecraft](images/gaming-minecraft.webp)

## Xbox Cloud Gaming

ثبّت تطبيق الويب Xbox Cloud Gaming عبر _تثبيت > الألعاب > Xbox Cloud Gaming_. إنه "مجرد" تطبيق ويب للخدمة، لكنه سريع البدء ويعمل بشكل رائع بدقة 1080p.

حيثما تتوفر الخدمة، تُبث Fortnite مجانًا باستخدام حساب Microsoft، وتفتح خطط Game Pass مع اللعب السحابي بقية الكتالوج.

![مكتبة Xbox Cloud Gaming](images/gaming-xbox-cloud.webp)

## NVIDIA GeForce NOW

ثبّت خدمة الألعاب السحابية [NVIDIA GeForce NOW](https://www.nvidia.com/en-us/geforce-now/) عبر _تثبيت > الألعاب > NVIDIA GeForce NOW_. طريقة رائعة أخرى للعب عناوين غير متاحة أصلًا على Linux.

![مكتبة ألعاب NVIDIA GeForce NOW](images/gaming-geforce-now.webp)

## Moonlight (بث الألعاب من كمبيوتر)

ثبّت [عميل Moonlight](https://github.com/moonlight-stream/moonlight-qt) عبر _تثبيت > الألعاب > Moonlight_، ويمكنك بث الألعاب من كمبيوتر Windows يعمل بـ [Sunshine](https://app.lizardbyte.dev/Sunshine/).

إذا كان كلا الجهازين متصلين سلكيًا، سيبدو البث وكأنه محلي. اضبط الدقة الأصلية، و120Hz، وأقصى معدل بت، ويمكنك لعب ألعاب Windows فقط مثل Valorant أو Call of Duty من سطح مكتب Omarchy.

يمكنك أيضًا تحويل جهاز Omarchy إلى المضيف بتشغيل `omarchy install service sunshine`، الذي يثبّت Sunshine ويفتح منافذ بث Moonlight لشبكتك المحلية LAN وTailscale.

## أجهزة الكمبيوتر المحمولة ذات GPU مزدوج

تحتوي بعض أجهزة الكمبيوتر المحمولة المخصصة للألعاب، مثل ASUS ROG Zephyrus G14، على GPU متكامل موفر للطاقة وآخر مخصص للألعاب. في تلك الأجهزة، تحتوي قائمة Omarchy على مفتاح تبديل تحت _تشغيل > العتاد_ (`Super + Ctrl + H`):

- يستخدم _التبديل إلى iGPU_ الـ GPU المتكامل فقط، ويُبقي المخصص مطفأ. هذا هو الخيار لعمر البطارية.
- يعود _التبديل إلى dGPU_ إلى الوضع الهجين، حيث يكون الـ GPU المخصص متاحًا للألعاب.

يُعرض فقط الخيار الذي لست فيه حاليًا. اختياره سيطلب تأكيدك، ثم يعيد التشغيل، لأن التغيير لا يسري إلا عند بدء جديد. في المرة الأولى، سيقوم أيضًا بتثبيت أداة `supergfxctl` التي تقوم بالتبديل.

من الطرفية، يقوم `omarchy device gpu hybrid` بنفس الشيء. على جهاز يحتوي على GPU واحد، لن يظهر الإدخال في القائمة على الإطلاق.

## Xbox Controllers

أيدي تحكم Xbox تعمل مباشرة. وصّل واحدة بكبل USB، أو قم بإقرانها عبر Bluetooth (`Super + Ctrl + B`).

إذا استمرت يد تحكم لاسلكية في الوميض بعد الإقران، فقم بتشغيل _تثبيت > الألعاب > Xbox Controllers_ إذا كان موجودًا، ثم انسَ يد التحكم وقم بإقرانها مرة أخرى. قد تحتاج أجهزة Bluetooth الأخرى إلى الإقران مرة أخرى أيضًا.

إذا ثبّتّ نواة أخرى أو منعت نواة Omarchy من التحديثات، فإن _تثبيت > الألعاب > Xbox Controllers_ يضيف دعم Bluetooth يعمل فقط مع إيقاف [Secure Boot](49-security.md#secure-boot). للتبديل إلى برنامج التشغيل الموقّع، عد إلى نواة Omarchy فقط، ودعها تتحدث، ثم شغّل `omarchy install gaming xbox-controllers`.
