# تثبيت الإقلاع المزدوج

يمكنك تثبيت Omarchy على قسم واحد إلى جانب Windows أو عمليات تثبيت أخرى.

ما تزال طريقة التثبيت هذه تأتي مع تشفير LUKS للقسم افتراضيًا، لذا فهي فعليًا لا تختلف عن تثبيت القرص الكامل، وتتطلب ببساطة توفر مساحة فارغة على القرص.

## إتاحة مساحة على Windows

للتثبيت إلى جانب Windows، اكتب `disk management` في قائمة ابدأ وحدد خيار **Create and format hard disk partitions**.

 ![dual-boot-1](images/dual-boot-1.webp)

إذا كان Windows يستخدم BitLocker، فـ[أوقف تشغيله](#bitlocker) أولًا. ثم انقر بزر الماوس الأيمن على القسم واختر **Shrink Volume**.

![dual-boot-2](images/dual-boot-2.webp)

 أدخل مقدار المساحة التي تريد تقليص وحدة التخزين بها. لاحظ أن هذا سيكون حجم تثبيت Omarchy المستقبلي شاملًا قسم الإقلاع.

 ![dual-boot-3](images/dual-boot-3.webp)

عند الانتهاء، ينبغي أن ترى شيئًا كهذا، حيث قسم الـ 50GB هو المكان الذي سنثبت فيه Omarchy في هذا المثال.

 ![dual-boot-4](images/dual-boot-4.webp)

## تثبيت Omarchy

عملية تثبيت Omarchy هي فعليًا نفس العملية العادية. بعد تحديد القرص، ستُعطى خيار **Free space install**. حدد هذا الخيار لمنع مسح القرص الكامل.

 ![dual-boot-5](images/dual-boot-5.webp)

أكّد أن كل شيء يبدو جيدًا وانتظر حتى ينتهي التثبيت كالمعتاد.
 ![dual-boot-6](images/dual-boot-6.webp)

## اختيار نظام التشغيل عند الإقلاع

شغّل `omarchy-boot-backend` لمعرفة قائمة الإقلاع لديك:

- **`systemd-boot`:** يظهر Windows في القائمة من تلقاء نفسه. إذا لم تظهر القائمة، فاضغط مطولًا على `Space` أثناء بدء تشغيل الكمبيوتر. إذا لم يكن Windows مدرجًا، فاختر Windows Boot Manager من قائمة إقلاع الكمبيوتر نفسه بدلًا من ذلك.
- **`limine`:** شغّل `limine-scan` لإضافة Windows إلى القائمة. اضغط على أي مفتاح بمجرد بدء Limine لفتح القائمة.

## BitLocker

يتوقف المثبت إذا كان القرص ما يزال يستخدم BitLocker. في Windows، أوقف تشغيل BitLocker لكل محرك أقراص على ذلك القرص في **Control Panel > BitLocker Drive Encryption**، أو أوقف تشغيل **Settings > Privacy & security > Device encryption**. انتظر حتى ينتهي فك التشفير قبل تقليص وحدة التخزين. تعليق BitLocker ليس كافيًا.

 ![dual-boot-7](images/dual-boot-7.webp)

إذا أعدت تشغيل BitLocker لاحقًا، فـ[علّقه](48-security.md#windows-and-bitlocker) قبل إعداد Secure Boot.

## إعادة تثبيت Windows

إذا كان هذا الكمبيوتر قد شُحن مع Windows، فإن مفتاح المنتج الخاص به مخزن في البرنامج الثابت. شغّل `omarchy windows key` لطباعته، حتى تتمكن من تفعيل Windows مجددًا إذا أعدت تثبيته على هذا الجهاز في أي وقت.
