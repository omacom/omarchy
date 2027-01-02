# الإقلاع المزدوج مع Windows

يمكنك تثبيت Omarchy بجانب Windows (أو نظام تشغيل آخر) على القرص نفسه، والاختيار بينهما عند بدء تشغيل الكمبيوتر. لا يحتاج Omarchy إلا إلى مساحة غير مخصصة، تنشئها بتقليص قسم Windows. ويُشفَّر جانب Omarchy تمامًا كما في التثبيت على القرص الكامل، باستخدام LUKS، وهو تشفير الأقراص القياسي في Linux.

الأمر كله يتم في أربع خطوات:

1. أوقف [BitLocker](#bitlocker) في Windows، إذا كان مفعّلًا.
2. [وفّر مساحة](#making-space-on-windows) بتقليص قسم Windows.
3. [ثبّت Omarchy](#installing-omarchy) في المساحة الخالية.
4. [اختر نظام التشغيل](#choosing-your-os-at-boot) عند الإقلاع.

انسخ احتياطيًا كل ما لا يمكنك تحمّل فقدانه قبل أن تبدأ. تغيير حجم الأقسام إجراء روتيني، لكنه يظل عملية جراحية على قرصك.

## BitLocker

BitLocker هو تشفير الأقراص في Windows، ويتوقف مثبّت Omarchy إذا كان القرص ما يزال يستخدمه. لذا أوقفه أولًا:

1. في Windows، أوقف BitLocker لكل محرك أقراص على ذلك القرص في **Control Panel > BitLocker Drive Encryption**، أو أوقف **Settings > Privacy & security > Device encryption**.
2. انتظر حتى ينتهي من فك التشفير قبل أن تقلّص وحدة التخزين.

تعليق BitLocker لا يكفي هنا. (التعليق هو ما تفعله قبل [إعداد Secure Boot](49-security.md#windows-and-bitlocker)، وهو عمل مختلف.)

![إعدادات Windows مع إيقاف تشفير الجهاز](images/dual-boot-7.webp)

## توفير مساحة على Windows

1. اكتب `disk management` في قائمة Start واختر الخيار الخاص بـ **Create and format hard disk partitions**.

   ![البحث في قائمة Start في Windows عن "disk management"](images/dual-boot-1.webp)

2. انقر بزر الماوس الأيمن على قسم Windows واختر **Shrink Volume**.

   ![النقر بزر الماوس الأيمن على القسم C: في Disk Management واختيار Shrink Volume](images/dual-boot-2.webp)

3. أدخل المقدار الذي تريد تقليص وحدة التخزين به. سيكون هذا حجم تثبيت Omarchy المستقبلي، بما في ذلك قسم الإقلاع الخاص به.

   ![مربع حوار Shrink مع إدخال 51200 MB كمقدار التقليص](images/dual-boot-3.webp)

عندما تنتهي، من المفترض أن ترى شيئًا كهذا، حيث القسم الذي يبلغ 50GB هو المكان الذي سيُثبَّت فيه Omarchy في هذا المثال.

![Disk Management يعرض 50 GB من المساحة غير المخصصة بعد القسم C:](images/dual-boot-4.webp)

## تثبيت Omarchy

أقلع من وحدة USB الخاصة بـ Omarchy ومرّ عبر المثبّت كما في [تثبيت Omarchy](02-getting-started.md). الفرق الوحيد يأتي بعد اختيارك للقرص: يُعطى لك خيار **Free space install**. اختره لمنع المثبّت من مسح القرص الكامل.

![المثبّت مع اختيار "Free space install (alongside existing data)"](images/dual-boot-5.webp)

أكّد أن كل شيء يبدو جيدًا وانتظر حتى ينتهي التثبيت كالمعتاد.

![المثبّت يطلب تأكيد تثبيت Omarchy في الـ 50 GB من المساحة الخالية](images/dual-boot-6.webp)

## اختيار نظام التشغيل عند الإقلاع

تعتمد طريقة اختيارك بين Omarchy وWindows على محمّل الإقلاع لديك، وهو البرنامج الصغير الذي يبدأ نظام التشغيل. شغّل `omarchy boot backend` لترى أي واحد لديك:

| ما يطبعه | كيفية الوصول إلى Windows |
| --- | --- |
| `systemd-boot` | يظهر Windows في قائمة الإقلاع من تلقاء نفسه. إذا لم تظهر القائمة، فاضغط باستمرار على `Space` أثناء بدء تشغيل الكمبيوتر. إذا لم يكن Windows مدرجًا، فاختر Windows Boot Manager من قائمة إقلاع الكمبيوتر نفسه بدلًا من ذلك. |
| `limine` | شغّل `limine-scan` لإضافة Windows إلى القائمة. اضغط على أي مفتاح بمجرد أن يبدأ Limine لفتح القائمة. |

## إعادة تشغيل BitLocker

إذا أعدت تشغيل BitLocker لاحقًا، فابدأ Windows من قائمة إقلاع الكمبيوتر نفسه بدلًا من قائمة Omarchy. فعند بدئه من قائمة Omarchy، يطلب Windows مفتاح استرداد BitLocker الخاص به.

وإذا أعددت Secure Boot بعد ذلك، فـ [علّق BitLocker](49-security.md#windows-and-bitlocker) قبل أن تفعل.

## إعادة تثبيت Windows

إذا جاء هذا الكمبيوتر مع Windows، فإن مفتاح المنتج الخاص به مخزّن في البرنامج الثابت. شغّل `omarchy windows key` لطباعته، حتى تتمكن من تفعيل Windows مرة أخرى إذا أعدت تثبيته على هذا الجهاز في أي وقت.
