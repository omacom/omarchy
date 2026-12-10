# الألعاب

Omarchy ليس فقط من أجل _الإنتاجية_، بل للمتعة أيضًا، وما المتعة أكثر من الألعاب؟ بفضل عمل Valve المذهل على [طبقة التوافق Proton](https://en.wikipedia.org/wiki/Proton_(software))، التي تتيح تشغيل ألعاب Windows على Linux، أصبح هناك الآن عشرات الآلاف من الألعاب الحديثة القابلة للعب هنا. أوه، وهل كنت تعلم أن [Steam Deck](https://store.steampowered.com/steamdeck/) يعمل في الواقع بنظام Arch!

كل مثبّت ألعاب موجود ضمن _تثبيت > ألعاب_ في قائمة Omarchy (`Super + Space`)، وخيار _إزالة > ألعاب_ يلغي أيًا منها. بمجرد التثبيت، تبدأ كل واحد منها بكتابة اسمه هناك، مثل أي تطبيق آخر.

| المثبّت | الغرض منه | الأجهزة |
| --- | --- | --- |
| [Steam](#steam) | مكتبة Steam الخاصة بك، مع تشغيل ألعاب Windows عبر Proton | الكل |
| [Epic Games](#epic-games) | Epic Games Launcher، بما في ذلك Fortnite | x86 فقط |
| [Battle.net](#battlenet) | Diablo وStarcraft وWorld of Warcraft | x86 فقط |
| [Lutris](#lutris-windows-games) | ألعاب Windows من متاجر مثل EA وUbisoft Connect | x86 فقط |
| [Heroic Launcher](#heroic-launcher) | GOG وAmazon Prime Gaming ومكتبة Epic الخاصة بك | x86 فقط |
| [RetroArch](#retroarch) | محاكاة الأنظمة الكلاسيكية | الكل |
| [Minecraft](#minecraft) | Minecraft | x86 فقط |
| [Xbox Cloud Gaming](#xbox-cloud-gaming) | البث السحابي من Microsoft | الكل |
| [NVIDIA GeForce NOW](#nvidia-geforce-now) | البث السحابي من NVIDIA | x86 فقط |
| [Moonlight](#moonlight-game-streaming-from-a-pc) | البث من جهاز ألعاب PC الخاص بك | الكل |
| [أدوات الألعاب](#gaming-tools) | MangoHud وGamescope وGameMode | الكل |
| [وحدات تحكم Xbox](#xbox-controllers) | إصلاح لوحدات التحكم اللاسلكية التي لا تقترن | الكل |

بينما تكون اللعبة في التركيز، يبتعد مؤشر الفأرة عن الطريق: يختفي بعد ثانيتين من السكون، ويعود عند تحريك الفأرة. مفيد عندما تلعب بوحدة تحكم.

## Steam

ثبّت [Steam](https://store.steampowered.com/) عبر _تثبيت > ألعاب > Steam_.

لاحظ أن Steam قد يستغرق من 10 إلى 20 ثانية ليبدأ، ولن يقدم أي مؤشر بصري على أنه قيد التحميل.

![متجر Steam يعمل على Omarchy](images/gaming-steam.webp)

## Epic Games

ثبّت [Epic Games Launcher](https://launcher.epicgames.com/) عبر _تثبيت > ألعاب > Epic Games_.

### Fortnite

تعمل Fortnite على Omarchy في النسخة التجريبية لنظام Linux من Epic، على أجهزة PC من Intel وAMD مع إعداد Secure Boot:

1. قم بإعداد [Secure Boot](49-security.md#secure-boot).
2. ثبّت Epic Games Launcher، وسجّل الدخول، وثبّت Fortnite.
3. ابدأ Fortnite واتبع أي مطالبات من Easy Anti-Cheat.

البطولات غير متاحة بعد في النسخة التجريبية لنظام Linux. راجع [الأسئلة الشائعة حول النسخة التجريبية لنظام Linux من Epic](https://onlineservices.epicgames.com/news/eac-linux-v2-brings-fortnite-to-linux-in-beta).

## Battle.net

ثبّت [Battle.net](https://eu.shop.battle.net/en-us) عبر _تثبيت > ألعاب > Battle.net_. يمنحك هذا عناوين مثل Diablo وStarcraft وWorld of Warcraft كتثبيت مستقل يعمل تحت GE-Proton (إصدار مجتمعي من Proton)، لذا لا حاجة إلى Steam أو Lutris أو Heroic.

![StarCraft تعمل عبر Battle.net](images/gaming-starcraft.webp)

## Lutris (ألعاب Windows)

ثبّت [Lutris](https://lutris.net/) عبر _تثبيت > ألعاب > Lutris_. Lutris هو الطريقة للعب ألعاب Windows من متاجر مثل EA وUbisoft Connect التي ليس لها مثبّت خاص بها هنا.

التثبيت متعثر بعض الشيء ويبدو أحيانًا وكأن شيئًا لا يحدث. كن صبورًا فقط، فهو يعمل في الخلفية.

## Heroic Launcher

ثبّت [Heroic Launcher](https://heroicgameslauncher.com/) عبر _تثبيت > ألعاب > Heroic Launcher_. Heroic هو مشغّل مفتوح المصدر للألعاب من GOG وAmazon Prime Gaming، ويمكنه أيضًا تشغيل مكتبة Epic Games الخاصة بك.

مثل Lutris، قد يبدو بطيئًا ومتعثرًا أثناء تثبيت الألعاب. أعطه وقته.

## RetroArch

ثبّت [RetroArch](https://www.retroarch.com/) عبر _تثبيت > ألعاب > RetroArch_. يأتي مع المجموعة الكاملة من أنوية libretro (المحاكيات نفسها)، لذا فإن جميع الأنظمة الكلاسيكية مغطاة.

RetroArch مهيأ مسبقًا بالكامل مع Shader CRT Royale الجميل للحصول على ذلك المظهر الرجعي المثالي. قائمته عبارة عن غروب شمس بفن البكسل فوق شبكة نيون، مرسومة بألوان السمة الحالية الخاصة بك، مع فن الغلاف بجانب كل لعبة بمجرد مسح ROMs الخاصة بك. بدّل السمات وستتبع القائمة ذلك في المرة التالية التي تبدأ فيها RetroArch.

للبدء:

1. ضع ملفات BIOS في `~/Games/bios` وROMs في `~/Games/roms`.
2. شغّل RetroArch بالضغط على `Super + Space` وكتابة `retro`.
3. امسح دليل `~/Games/roms` وستكون جاهزًا للعب.

يمكنك أيضًا منح لعبة مفضلة إدخالًا خاصًا بها في قائمة Omarchy عبر _تثبيت > ألعاب > RetroArch Game Launcher_، الذي يتيح لك اختيار نواة وROM، والانتقال مباشرة إلى اللعبة من `Super + Space`.

![لعبة أركيد تعمل في RetroArch مع مرشح CRT](images/gaming-retroarch.webp)

## Minecraft

ثبّت Minecraft عبر _تثبيت > ألعاب > Minecraft_.

مثل Steam، قد يستغرق الأمر بعض الوقت بعد تسجيل الدخول أو بدء التشغيل حتى تظهر الشاشة التالية، ولن تحصل على أي مؤشر أثناء الانتظار.

![مشغّل Minecraft](images/gaming-minecraft.webp)

## Xbox Cloud Gaming

ثبّت تطبيق الويب Xbox Cloud Gaming عبر _تثبيت > ألعاب > Xbox Cloud Gaming_. إنه «مجرد» تطبيق ويب للخدمة، لكنه سريع التشغيل ويعمل بشكل رائع بدقة 1080p.

حيثما تكون الخدمة متاحة، تُبث Fortnite مجانًا باستخدام حساب Microsoft، وتفتح خطط Game Pass مع اللعب السحابي بقية الكتالوج.

![مكتبة Xbox Cloud Gaming](images/gaming-xbox-cloud.webp)

## NVIDIA GeForce NOW

ثبّت خدمة الألعاب السحابية [NVIDIA GeForce NOW](https://www.nvidia.com/en-us/geforce-now/) عبر _تثبيت > ألعاب > NVIDIA GeForce NOW_. طريقة رائعة أخرى للعب عناوين غير متاحة أصلًا على Linux.

![مكتبة ألعاب NVIDIA GeForce NOW](images/gaming-geforce-now.webp)

## Moonlight (بث الألعاب من جهاز PC)

ثبّت [عميل Moonlight](https://github.com/moonlight-stream/moonlight-qt) عبر _تثبيت > ألعاب > Moonlight_، ويمكنك بث الألعاب من جهاز PC يعمل بنظام Windows ويشغّل [Sunshine](https://app.lizardbyte.dev/Sunshine/).

إذا كان كلا الجهازين متصلين سلكيًا، سيبدو البث وكأنه محلي. عيّن الدقة الأصلية و120Hz وأقصى معدل بت، ويمكنك لعب ألعاب Windows فقط مثل Valorant أو Call of Duty من سطح مكتب Omarchy الخاص بك.

يمكنك أيضًا تحويل جهاز Omarchy إلى المضيف بتشغيل `omarchy install service sunshine`، الذي يثبّت Sunshine ويفتح منافذ بث Moonlight لشبكة LAN وTailscale الخاصة بك.

## أدوات الألعاب

ثبّت MangoHud وGamescope وGameMode دفعة واحدة عبر _تثبيت > ألعاب > أدوات الألعاب_. تستخدمها من خيارات تشغيل اللعبة في Steam أو مشغّل آخر:

| خيار التشغيل | ما يفعله |
| --- | --- |
| `MANGOHUD=1 %command%` | يعرض تراكبًا مع FPS وأوقات الإطارات |
| `gamemoderun %command%` | يمنح اللعبة أولوية CPU |
| `gamescope -f -- %command%` | يشغّل اللعبة بملء الشاشة في مؤلّف صغير خاص بها، معزولًا عن سطح المكتب |

سجّل الخروج ثم الدخول مرة أخرى بعد التثبيت حتى يتمكن GameMode من تطبيق تعزيزات الأولوية الخاصة به.

## أجهزة اللابتوب ذات وحدتي GPU

بعض أجهزة لابتوب الألعاب، مثل ASUS ROG Zephyrus G14، تحتوي على وحدة GPU مدمجة موفرة للطاقة ووحدة مخصصة للألعاب. في تلك الأجهزة، تحتوي قائمة Omarchy على مفتاح تبديل ضمن _المشغّل > الأجهزة_ (`Super + Ctrl + H`):

- _التبديل إلى iGPU_ يستخدم وحدة GPU المدمجة فقط، ويبقي المخصصة متوقفة. هذا هو الخيار المناسب لعمر البطارية.
- _التبديل إلى dGPU_ يعود إلى الوضع الهجين، حيث تكون وحدة GPU المخصصة متاحة للألعاب.

يظهر فقط الخيار الذي لست فيه حاليًا. اختيارك له يطلب منك التأكيد، ثم يعيد التشغيل، لأن التغيير لا يسري إلا عند بدء جديد. في المرة الأولى، يثبّت أيضًا أداة `supergfxctl` التي تقوم بالتبديل.

من الطرفية، يقوم `omarchy device gpu hybrid` بالشيء نفسه. على جهاز بوحدة GPU واحدة، لا يظهر الإدخال في القائمة على الإطلاق.

## وحدات تحكم Xbox

وحدات تحكم Xbox تعمل مباشرة. وصّل واحدة بكابل USB، أو قرنها عبر Bluetooth (`Super + Ctrl + B`).

إذا استمرت وحدة تحكم لاسلكية في الوميض بعد الاقتران، شغّل _تثبيت > ألعاب > وحدات تحكم Xbox_ إذا كان موجودًا، ثم انسَ وحدة التحكم وقرنها مرة أخرى. قد تحتاج أجهزة Bluetooth أخرى إلى الاقتران مرة أخرى أيضًا.

إذا ثبّتّ نواة أخرى أو منعت نواة Omarchy من التحديثات، فإن _تثبيت > ألعاب > وحدات تحكم Xbox_ يضيف دعم Bluetooth لا يعمل إلا مع إيقاف [Secure Boot](49-security.md#secure-boot). للتبديل إلى برنامج التشغيل الموقّع، عد إلى نواة Omarchy فقط، ودعها تتحدث، ثم شغّل `omarchy install gaming xbox-controllers`.
