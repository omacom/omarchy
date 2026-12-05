# دعم Mac

## Omarchy for Apple Silicon

Omarchy for Apple Silicon هو حل رسمي من Omacom، صدر لأول مرة مع Omarchy 4.5. يُثبَّت بجانب macOS، وتختار بين الاثنين عند بدء تشغيل Mac.

وصلتك رسالة عن Omarchy Mac؟ انتقل إلى [قادم من Omarchy Mac](#coming-from-omarchy-mac).

يعمل على أجهزة Mac التالية:

| Mac | الشرائح |
| --- | --- |
| MacBook Air | M1, M2, M3 |
| MacBook Pro | M1, M1 Pro, M1 Max, M2, M2 Pro, M2 Max, M3, M3 Pro, M3 Max |
| MacBook Neo | A18 Pro |
| Mac mini | M1, M2, M2 Pro |
| Mac Studio | M1 Max, M1 Ultra, M2 Max, M2 Ultra |
| iMac | M1, M3 |
| Mac Pro | M2 Ultra |

أجهزة Mac المزودة بشريحة M4 والأحدث غير مدعومة بعد. دعم M4 قيد الاختبار على قناة edge وسيأتي بعد ذلك. يتحقق المثبّت من Mac قبل أن يغيّر أي شيء.

على أي جهاز Apple Silicon Mac، بما في ذلك M4 والأحدث، يمكنك تشغيل Omarchy في جهاز افتراضي باستخدام [Try Omarchy](https://github.com/omacom/try-omarchy).

### ما تحتاج إليه

- macOS 15 Sequoia أو أحدث، وحساب مسؤول
- مساحة قرص حرة لـ Omarchy. يقترح المثبّت حجمًا ويتيح لك تغييره.
- نسخة احتياطية من Mac، وطاقة، واتصال بالإنترنت. ينزّل التثبيت عدة غيغابايتات.

### التثبيت

تُثبّت من macOS. ثبّت Omarchy Installer باستخدام [Homebrew](https://brew.sh):

```sh
brew install omacom/mac/omarchy
```

أو نزّل Omarchy Installer من [omarchy.org](https://omarchy.org/#install) وافتحه.

يتحقق المثبّت من Mac، ويعرض لك الخطة، ويفسح مكانًا لـ Omarchy بتقليص قسم macOS. يبقى macOS على القرص ولا حاجة إلى محرك USB. عند انتهاء المرحلة الأولى، يرشدك إلى إنهاء الإعداد في macOS Recovery: أوقف التشغيل، واضغط باستمرار على زر الطاقة حتى يظهر "Loading startup options"، واختر Omarchy، واتبع الخطوات.

عند أول إقلاع، يطلب Omarchy كلمة مرور تشفّر قرصه. لا يوجد مفتاح استرداد: إذا نسيت كلمة المرور، فلن يمكن استرداد ملفات Omarchy.

للتبديل بين Omarchy وmacOS لاحقًا، أوقف التشغيل، ثم اضغط باستمرار على زر الطاقة حتى تظهر خيارات بدء التشغيل واختر واحدًا منهما.

### قادم من Omarchy Mac

أصبح Omarchy Mac الآن جزءًا من Omarchy for Apple Silicon، وكل جهاز Mac شغّله مدعوم. يستمر تثبيتك الحالي في العمل، وتستمر حزم نظامه في التحديث، لكنه لن يتلقى المزيد من تحديثات Omarchy. لا يوجد موعد نهائي ولا ترقية في المكان: تنسخ احتياطيًا، وتزيل التثبيت القديم، وتثبّت من جديد، وتستعيد. تحدث الخطوات من 2 إلى 5 في macOS، لذا افتح هذه الصفحة على هاتفك قبل إعادة التشغيل.

1. **انسخ احتياطيًا من Omarchy، بعيدًا عن Mac.** إزالة التثبيت القديم تمحوه، ولا يستطيع macOS قراءة قرص Omarchy. انسخ مجلد منزلك إلى محرك خارجي أو كمبيوتر آخر، بما في ذلك مفاتيح SSH وGPG، وملفات تعريف المتصفح والعمل غير المدفوع. احفظ قائمة حزمك باستخدام `pacman -Qqe > ~/packages.txt`. انسخ macOS احتياطيًا أيضًا، لأن الإزالة والتثبيت كليهما يغيّران حجم قرصه.
2. **شغّل Mac في macOS.** أوقف التشغيل، واضغط باستمرار على زر الطاقة حتى تظهر خيارات بدء التشغيل، واختر macOS.
3. **ثبّت Omarchy Installer** كما هو موضح في [التثبيت](#installing).
4. **أزل التثبيت القديم.** افتح Omarchy Installer واختر Installation > Remove Omarchy. يعرض ما سيحذفه ويعيد المساحة إلى macOS. إذا لم يتعرف على تثبيتك، يتوقف دون تغيير القرص. اطلب المساعدة في [Discord](https://discord.gg/tXFUdasqhY) بدلاً من حذف الأقسام يدويًا، وهو ما قد يمحو macOS.
5. **ثبّت Omarchy for Apple Silicon** باستخدام المثبّت.
6. **استعد ملفاتك.** أعد إعداداتك قطعة قطعة بدلاً من نسخ كل `~/.config` فوق الإعدادات الافتراضية الجديدة، لأن الإعدادات القديمة يمكن أن تتجاوزها.

### من المفيد معرفته

- على أجهزة M1 وM2 MacBooks، استيقظ من السكون بفتح الغطاء أو الضغط على زر الطاقة.
- لدى Omarchy for Apple Silicon قناة مستقرة مثل كل جهاز Omarchy آخر. بدّل من _Update > Channel_ في قائمة Omarchy.
- أسئلة أو مشاكل: اسأل في [Discord](https://discord.gg/tXFUdasqhY) الخاص بنا.

يغطي [دليل README الخاص بالمثبّت](https://github.com/omacom/omarchy-mac-installer#readme) قنوات الإصدار، وتحديث المثبّت وإزالة Omarchy.

## أجهزة Mac بمعالجات Intel

في اختبار بسيط، تمكنا من تحقيق مكاسب في الأداء بنسبة 36% على MacBook Pro من عام 2019 بمجرد تثبيت Omarchy.

 ![macbook-omarchy](images/macbook-omarchy.webp)

### تثبيت Omarchy على Mac

يدعم Omarchy حاليًا أن يكون نظام التشغيل **الوحيد** المثبّت فقط. أثناء التثبيت، سيُمسح المحرك ولن يعود MacOS قابلاً للإقلاع.

لا يزال بإمكانك استعادته لاحقًا عبر Internet Recovery إذا أردت.

لأغراض هذا الجزء، سنفترض أنك راجعت بالفعل [البدء](02-getting-started.md) وأن محرك USB جاهز لديك. إذا لم تفعل، فافعل ذلك الآن.

#### تعطيل Secure Boot

من الضروري تعطيل Apple Secure Boot من أجل إقلاع محرك USB القابل للإقلاع، وكذلك نظام التشغيل. لتعطيله، نفّذ ما يلي:

1. أوقف تشغيل Mac
2. شغّله و_فورًا_ اضغط باستمرار على Command-R حتى ترى شاشة التحميل تظهر
3. اختر المستخدم وأدخل كلمة المرور إذا طُلب منك ذلك
4. بمجرد دخولك إلى شاشة الاسترداد، اختر **Utilities > Startup Security Utility** من شريط القوائم
5. أدخل كلمة المرور عند طلب المصادقة
6. اختر "No Security" من خيارات Secure Boot
7. اختر "Allow booting from external or removable media" من خيارات External Boot

#### بدء التثبيت

1. أدخل محرك USB
2. أعد تشغيل Mac و_فورًا_ اضغط باستمرار على Option حتى ترى شاشة أجهزة الإقلاع
3. اختر جهاز EFI Boot البرتقالي
4. تابع [التثبيت كالمعتاد](02-getting-started.md)

يكتشف المثبّت عتاد Mac ويطبق الإصلاحات اللازمة تلقائيًا: برامج تشغيل وبرامج ثابتة Broadcom Wi-Fi، وبرنامج تشغيل كاميرا FaceTime HD على الأجهزة المزودة بـ Broadcom 1570 (تُنزَّل برامجه الثابتة من Apple بمجرد اتصال Mac بالإنترنت، لأن المثبّت يعمل دون اتصال)، وبرنامج تشغيل لوحة مفاتيح SPI على طرازات MacBook التي تحتاج إليه، وإصلاح تعليق NVMe لتلك الطرازات نفسها.

### القيود المعروفة

يعمل أعضاء المجتمع باستمرار على حلول لهذه التحديات، لذا إذا كانت هذه الأمور تمثل مشكلة لك، انضم إلى #omarchy-on-other في [Discord](https://discord.gg/tXFUdasqhY) الخاص بنا وانظر ما إذا كانت هناك أي طرق محدّثة لحلها.

#### كاميرا FaceTime HD

يعلّق برنامج تشغيل الكاميرا الجهاز إذا حُمّل عند سبات Mac، لذا يُفرَّغ أولاً. لا يمكن تفريغه بينما تطبيق ما يبقي الكاميرا مفتوحة، لذا يُلغى السبات بإشعار يسمي التطبيق: أغلقه وسبت مرة أخرى. يشمل ذلك السبات تلقائيًا عند بطارية حرجة، وsuspend-then-hibernate، الذي يُرفض قبل أن يعلق. يُرفض التعليق العادي من قبل برنامج التشغيل نفسه بينما الكاميرا مفتوحة، دون إشعار.

تُنزَّل البرامج الثابتة للكاميرا من Apple، لذا تعمل الكاميرا فقط بمجرد اتصال Mac بالإنترنت. يبدأ التنزيل عند الإقلاع ويُعاد كل 15 دقيقة بينما تكون الشبكة هي المشكلة؛ إذا تغيّر ملف Apple، يتوقف وينتظر تحديث Omarchy. إذا لم تظهر الكاميرا، فإن `journalctl -u facetimehd-firmware-fetcher` يخبرك بالسبب، و`sudo systemctl restart facetimehd-firmware-fetcher` يحاول مرة أخرى، وإعادة التشغيل تحمّل برنامج التشغيل إذا انتهى التنزيل لكن الكاميرا لا تزال غير موجودة.

#### الأجهزة المزودة بشريحة T1

قُدّمت شريحة Apple T1 في أواخر عام 2016 واستُخدمت حصريًا في طرازات الجيل الأول من MacBook Pro المزودة بـ Touch Bar.
- MacBook Pro 13-inch (2016, two Thunderbolt 3 ports) – Model: A1706
- MacBook Pro 13-inch (2016, four Thunderbolt 3 ports) – Model: A1708
- MacBook Pro 15-inch (2016) – Model: A1707

#### المشاكل المعروفة

- Touch Bar لا يعمل
- الصوت لا يعمل

#### الأجهزة المزودة بشريحة T2

قُدّمت شريحة Apple T2 Security Chip في عام 2017. أُوقفت شريحة T2 مع الانتقال إلى Apple silicon (شرائح سلسلة M) بدءًا من عام 2020.

- iMac Pro (2017) – Model: A1862
- MacBook Pro 13-inch (2018, four Thunderbolt 3 ports) – Model: A1989
- MacBook Pro 15-inch (2018) – Model: A1990
- MacBook Air (Retina, 13-inch, 2018) – Model: A1932
- Mac mini (2018) – Model: A1998
- MacBook Pro 13-inch (2019, two Thunderbolt 3 ports) – Model: A2159
- MacBook Pro 13-inch (2019, four Thunderbolt 3 ports) – Model: A2178
- MacBook Pro 15-inch (2019) – Model: A1990
- iMac (Retina 5K, 27-inch, 2020) – Model: A2115 (iMac20,1 and iMac20,2)
- MacBook Pro 13-inch (2020, two Thunderbolt 3 ports) – Model: A2265
- MacBook Pro 15-inch (2020) – Model: A1990

على هذه الطرازات، يُعدّ المثبّت تلقائيًا نواة `linux-t2` المصححة، وتكوين صوت T2، والبرامج الثابتة Broadcom Wi-Fi/Bluetooth من Apple، والتحكم في المروحة عبر `t2fanrd`. يعمل Touch Bar على دعم Boot Camp-style المدمج في النواة.

#### iMac Retina 5K (2017)

لا يحتوي iMac مقاس 27 بوصة من عام 2017 على شريحة T2، لذا يُعدّه المثبّت مثل أجهزة Intel Macs الأخرى.

- iMac (Retina 5K, 27-inch, 2017) – Model: A1419

#### المشاكل المعروفة

- لا تعمل الشاشة بدقتها الأصلية 5120×2880: اللوحة عبارة عن بلاطتين، وبرنامج التشغيل القياسي يضيء واحدة فقط
- الصوت لا يعمل
- لا تأثير للتحكم في السطوع
- السكون يعلّق الجهاز؛ دورة الطاقة فقط تعيده

مصحح مجتمعي لهذا الطراز يصلح الشاشة والصوت والسطوع: [omarchy-imac18-3](https://github.com/ahmadtv/omarchy-imac18-3).
