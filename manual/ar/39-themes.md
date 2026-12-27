# السمات

تُحدّد السمة ألوان النظام بأكمله وخلفيته دفعة واحدة. يأتي Omarchy مع ثلاث وعشرين سمة جميلة. يمكنك الاختيار بينها عبر _المظهر > السمة > اختيار_ في قائمة Omarchy (`Super + Space`) أو الانتقال مباشرة إلى منتقي السمات باستخدام `Super + Ctrl + T`.

تُنسّق كل سمة سطح المكتب والطرفية وNeovim وشاشة مراقبة النشاط (btop) والمتصفح لديك (Chrome أو Chromium أو Edge أو Brave)، وكل واجهة Omarchy: الشريط العلوي والقائمة والإشعارات والنوافذ المنبثقة لمستوى الصوت والسطوع وشاشة القفل. بالنسبة إلى Obsidian، يجب عليك اختيار سمة Omarchy يدويًا عبر _المظهر > السمات_ داخل التطبيق.

تحتوي السمات على مجموعة من صور الخلفية يمكنك الاختيار بينها باستخدام `Super + Ctrl + W`. راجع [الخلفيات](40-backgrounds.md) لإضافة صورك الخاصة.

يمكنك العثور على مزيد من السمات على [صفحة السمات الإضافية](https://omarchy.org/themes/) أو حتى [صنع سمتك الخاصة](43-making-your-own-theme.md).

### مؤشرات الفأرة

افتح _المظهر > المؤشرات > اختيار_ لمعاينة المجموعات بألوانك الحالية. **Kite**، الافتراضي، له مؤشر مطوي وحلقة دوّارة. يجمع **Arcade** بين الحواف المدرّجة وساعة رملية من البكسلات مع أيقونات Arcade. أما **Monolith** فهو الرصين: إسفين بلا ذيل، وحواف مستقيمة وزوايا حادة في كل مكان، وحلقة من الكتل عند الانتظار. تتبع الثلاثة جميعًا ألوانك عندما تغيّر السمات. اختر **Adwaita** للعودة إلى المؤشر القياسي.

تظهر سمات المؤشر التي تُثبّتها بنفسك، من حزمة أو في `~/.local/share/icons`، في المنتقي نفسه مع معاينتها الخاصة. وتحتفظ بألوانها الخاصة.

يمكنك أيضًا تشغيل `omarchy cursors list` و`omarchy cursors current` و`omarchy cursors set Kite`. ثبّت مجموعة من مستودع Git ضمن _المظهر > المؤشرات > تثبيت_ أو باستخدام `omarchy cursors install <git-url>`. لإزالة مجموعة، استخدم _المظهر > المؤشرات > إزالة_ أو `omarchy cursors remove <name>`. تؤدي إزالة المجموعة النشطة إلى إعادة Kite.

يتغيّر مؤشر سطح المكتب على الفور. إذا كانت نافذة ما تزال تُظهر المؤشر السابق، فأغلق التطبيق وأعد فتحه من المشغّل. يمكن لتطبيقات Qt وElectron وXWayland وFlatpak أن تحتفظ بالمؤشر الذي حمّلته عند بدء التشغيل. ويمكن لطرفية سبق أن فتحتها أن تمرّر الاختيار السابق إلى العمليات التابعة لها.

### أيقونات التطبيقات

تُرسَم الأيقونات في مشغّل التطبيقات وشريط التطبيقات بألوان سمتك، لذا تتغيّر معها. وهي تأتي من مجموعة أيقونات تختارها بشكل منفصل عن السمة ضمن _المظهر > الأيقونات > اختيار_، من معاينات كل مجموعة، بالطريقة نفسها التي تختار بها سمة:

- _Papercraft_ هو الافتراضي: كل ما يأتي مُثبّتًا، مرسوم بأسلوب واحد. التطبيقات المعروفة بشعارها، مثل Chrome وHEY وYouTube، تحتفظ بشكلها وتأخذ ألوان السمة.
- _Arcade_ يرسم التطبيقات نفسها كفن بكسل 8-bit، كما كانت ستفعل وحدة تحكّم ألعاب قديمة.
- _Original_ يُظهر كل تطبيق بالأيقونة التي أعطاه صانعه إياها.

#### تثبيت مجموعات الأيقونات وصنعها

يمكنك تثبيت مجموعة أيقونات صنعها شخص آخر باستخدام _المظهر > الأيقونات > تثبيت_ (أو `omarchy icons install <git url>`)، وإزالتها مرة أخرى ضمن _المظهر > الأيقونات > إزالة_. ويقوم _المظهر > الأيقونات > تحديث_ بجلب أحدث إصدار من المجموعات التي ثبّتها.

لصنع مجموعتك الخاصة، ضع أيقوناتك في `~/.config/omarchy/icons/<name>/`، ملف واحد لكل تطبيق، مُسمّى وفق سطر `Icon=` في ملف `.desktop` الخاص بالتطبيق (إدخال المشغّل الخاص به):

- يُعرض الملف الذي ينتهي بـ `.svg` كما هو.
- يُرسَم الملف الذي ينتهي بـ `.svg.tpl` بألوان السمة: اكتب `{{ icon_main }}` أو `{{ icon_mark }}` أو `{{ icon_paper }}` أو `{{ icon_body }}` أو `{{ icon_edge }}` أو `{{ icon_ink }}` أو `{{ icon_shadow }}` أو `{{ icon_red }}` أو `{{ icon_orange }}` حيث يوضع لون.
- أضف `preview.png` لإظهار مجموعتك في المنتقي. وبدونه، يرسم Omarchy معاينة من أيقوناتك.

تُعدّ المجموعة الافتراضية في `/usr/share/omarchy/icons/papercraft/` مكانًا جيدًا للبدء منه. لتغيير أيقونة واحدة من المجموعة الافتراضية، ضع نسختك في `~/.config/omarchy/icons/papercraft/`.

### الإقلاع وتسجيل الدخول

تتبع الشاشة التي تطلب كلمة مرور القرص عند بدء تشغيل الحاسوب، وشاشة تسجيل الدخول، السمة أيضًا. في كل مرة تُبدّل فيها السمات، تأخذ خلفيتها ونصّها ولونها المميز وألوانها الحمراء، لذا لا يوجد تصميم منفصل لفتح القفل تختاره. على أجهزة Apple Silicon Macs، تحتفظ شاشة كلمة مرور القرص بالمظهر الافتراضي لدى Omarchy مهما كانت السمة.

![شاشة كلمة مرور القرص في ثلاث سمات، كل منها مع شعار Omarchy وحقل كلمة المرور بألوان تلك السمة](images/themes-login.webp)

### السمات

 ![tokyo-night](../themes/tokyo-night/preview.png)
_Tokyo Night_

 ![catppuccin](../themes/catppuccin/preview.png)
_Catppuccin_

 ![lumon](../themes/lumon/preview.png)
_Lumon_

 ![ethereal](../themes/ethereal/preview.png)
_Ethereal_

 ![everforest](../themes/everforest/preview.png)
_Everforest_

 ![gruvbox](../themes/gruvbox/preview.png)
_Gruvbox_

 ![miasma](../themes/miasma/preview.png)
_Miasma_

 ![hackerman](../themes/hackerman/preview.png)
_Hackerman_

 ![jade-horse](../themes/jade-horse/preview.png)
_Jade Horse_

 ![kanagawa](../themes/kanagawa/preview.png)
_Kanagawa_

 ![nord](../themes/nord/preview.png)
_Nord_

 ![matte-black](../themes/matte-black/preview.png)
_Matte Black_

 ![vantablack](../themes/vantablack/preview.png)
_Vantablack_

 ![ristretto](../themes/ristretto/preview.png)
_Ristretto_

 ![afterglow](../themes/afterglow/preview.png)
_Afterglow_

 ![flexoki-light](../themes/flexoki-light/preview.png)
_Flexoki Light_

 ![rose-pine](../themes/rose-pine/preview.png)
_Rose Pine_

 ![catppuccin-latte](../themes/catppuccin-latte/preview.png)
_Catppuccin Latte_

 ![white](../themes/white/preview.png)
_White_

 ![last-horizon](../themes/last-horizon/preview.png)
_Last Horizon_

 ![lupine](../themes/lupine/preview.png)
_Lupine_

 ![solitude](../themes/solitude/preview.png)
_Solitude_

 ![starship](../themes/starship/preview.png)
_Starship_
