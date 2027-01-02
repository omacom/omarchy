# السمات

تُحدّد السمة ألوان النظام بأكمله وخلفيته دفعة واحدة. يأتي Omarchy مع ثلاثين سمة جميلة. يمكنك الاختيار بينها عبر _المظهر > السمة > اختيار_ في قائمة Omarchy (`Super + Space`) أو الانتقال مباشرة إلى منتقي السمات باستخدام `Super + Ctrl + T`.

تُنسّق كل سمة سطح المكتب والطرفية وNeovim وActivity Monitor (btop) ومتصفحك (Chrome أو Chromium أو Edge أو Brave)، وواجهة Omarchy بأكملها: الشريط العلوي والقائمة والإشعارات والنوافذ المنبثقة للصوت والسطوع وشاشة القفل. أما في Obsidian، فيجب عليك اختيار سمة Omarchy يدويًا عبر _المظهر > السمات_ داخل التطبيق.

تحتوي السمات على مجموعة من صور الخلفية يمكنك الاختيار بينها باستخدام `Super + Ctrl + W`. راجع [الخلفيات](40-backgrounds.md) لإضافة صورك الخاصة.

_Vintage Machines_ بطاقة خاصة بها قرب النهاية. اضغط `Enter` لفتحها واختر من _Omarchy 95_ و_Omadore 64_ و_Omiga Workbench_ و_Omac OS 9_ و_Omac OS X_ و_Omarchy XP_، التي تُحوّل سطح المكتب بأكمله إلى كمبيوتر آخر، بأيقوناتها ومؤشراتها وأشرطة عناوينها وشريطها وشاشة توقفها وشاشة قفلها الخاصة. `Escape` يعود بك إلى الخلف.

البطاقة الأخيرة، _مزيد من السمات_، تفتح السمات التي صنعها المجتمع على [themes.omarchy.org](https://themes.omarchy.org). اكتب للبحث، واضغط `Enter` لتثبيت السمة التي اخترتها والتبديل إليها. _المظهر > السمة > تحديث_ يجلب أحدث إصداراتها. يمكنك أيضًا [صنع سمتك الخاصة](43-making-your-own-theme.md).

### مؤشرات الفأرة

افتح _المظهر > المؤشرات > اختيار_ لمعاينة المجموعات بألوانك الحالية. **Kite**، الافتراضية، لها مؤشر مطوي وحلقة دوّارة. **Arcade** تجمع بين الحواف المتدرجة وساعة رملية من البكسلات وأيقونات Arcade. **Monolith** هي الرصينة: إسفين بلا ذيل وحواف مستقيمة وزوايا حادة في كل مكان، وحلقة من الكتل للانتظار. الثلاث كلها تتبع ألوانك عندما تُغيّر السمات. اختر **Adwaita** للعودة إلى المؤشر القياسي.

سمات المؤشرات التي تُثبّتها بنفسك، من حزمة أو في `~/.local/share/icons`، تظهر في المنتقي نفسه مع معاينتها الخاصة. وتحتفظ بألوانها الخاصة.

يمكنك أيضًا تشغيل `omarchy cursors list` و`omarchy cursors current` و`omarchy cursors set Kite`. ثبّت مجموعة من مستودع Git ضمن _المظهر > المؤشرات > تثبيت_ أو باستخدام `omarchy cursors install <git-url>`. لإزالة واحدة، استخدم _المظهر > المؤشرات > إزالة_ أو `omarchy cursors remove <name>`. إزالة المجموعة النشطة تُعيد Kite.

يتغيّر مؤشر سطح المكتب فورًا. إذا كانت نافذة ما تزال تُظهر المؤشر السابق، فأغلق التطبيق وأعد فتحه من المُشغّل. تطبيقات Qt وElectron وXWayland وFlatpak يمكن أن تحتفظ بالمؤشر الذي حمّلته عند بدء التشغيل. والطرفية التي كانت مفتوحة لديك أصلًا يمكن أن تُمرّر الاختيار السابق إلى عملياتها الفرعية.

### أيقونات التطبيقات

الأيقونات في مُشغّل التطبيقات والرصيف مرسومة بألوان سمتك، لذا تتغيّر معها. وهي تأتي من مجموعة أيقونات تختارها بشكل منفصل عن السمة ضمن _المظهر > الأيقونات > اختيار_، من معاينات لكل مجموعة، بالطريقة نفسها التي تختار بها سمة:

- _Papercraft_ هي الافتراضية: كل ما يأتي مُثبّتًا، مرسوم بأسلوب واحد. التطبيقات المعروفة بشعارها، مثل Chrome وHEY وYouTube، تحتفظ بشكلها وتأخذ ألوان السمة.
- _Arcade_ ترسم التطبيقات نفسها كفن بكسل 8-bit، كما كانت وحدة تحكم ألعاب قديمة ستفعل.
- _Cutout_ ترسمها كمطبوعات جريئة مقصوصة يدويًا بحافة ورقية. وهي المجموعة التي تأتي بها _Bound_.
- _Original_ تُظهر كل تطبيق بالأيقونة التي أعطاه إياها صانعه.

#### تثبيت مجموعات الأيقونات وصنعها

يمكنك تثبيت مجموعة أيقونات صنعها شخص آخر باستخدام _المظهر > الأيقونات > تثبيت_ (أو `omarchy icons install <git url>`)، وإزالتها مرة أخرى ضمن _المظهر > الأيقونات > إزالة_. _المظهر > الأيقونات > تحديث_ يجلب أحدث إصدار من المجموعات التي ثبّتها.

لصنع مجموعتك الخاصة، ضع أيقوناتك في `~/.config/omarchy/icons/<name>/`، ملف واحد لكل تطبيق، مُسمّى على اسم سطر `Icon=` في ملف `.desktop` الخاص بالتطبيق (إدخال المُشغّل الخاص به):

- الملف الذي ينتهي بـ `.svg` يُعرض كما هو.
- الملف الذي ينتهي بـ `.svg.tpl` يُرسم بألوان السمة: اكتب `{{ icon_main }}` أو `{{ icon_mark }}` أو `{{ icon_paper }}` أو `{{ icon_body }}` أو `{{ icon_edge }}` أو `{{ icon_ink }}` أو `{{ icon_shadow }}` أو `{{ icon_red }}` أو `{{ icon_orange }}` حيث يوضع اللون.
- أضف `preview.png` لإظهار مجموعتك في المنتقي. وبدونها، يرسم Omarchy معاينة من أيقوناتك.

المجموعة الافتراضية في `/usr/share/omarchy/icons/papercraft/` مكان جيد للبدء منه. لتغيير أيقونة واحدة من المجموعة الافتراضية، ضع نسختك في `~/.config/omarchy/icons/papercraft/`.

### الإقلاع وتسجيل الدخول

الشاشة التي تطلب كلمة مرور القرص عند بدء تشغيل الكمبيوتر، وشاشة تسجيل الدخول، تتبعان السمة أيضًا. في كل مرة تُبدّل فيها السمات، تأخذان خلفيتها وألوان نصها وتمييزها وأحمرها، وصورتها الخاصة بدلًا من شعار Omarchy إذا كانت لديها واحدة، لذا لا يوجد تصميم منفصل لفتح القفل تختاره. ويمكن أن تحتوي السمة أيضًا على صورة لشاشة إيقاف التشغيل. على أجهزة Mac المزودة بـ Apple Silicon، تحتفظ شاشة كلمة مرور القرص بمظهر Omarchy الافتراضي مهما كانت السمة.

![شاشة كلمة مرور القرص في ثلاث سمات، في كل منها شعار Omarchy وحقل كلمة المرور بألوان تلك السمة](images/themes-login.webp)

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

 ![bound](../themes/bound/preview.png)
_Bound_

 ![giants](../themes/giants/preview.png)
_Giants_
