# السمات

تحدد السمة ألوان النظام بأكمله وخلفيته في وقت واحد. يأتي Omarchy مزودًا بثلاث وعشرين سمة جميلة. يمكنك التبديل بينها عبر _المظهر > السمة > اختيار_ في قائمة Omarchy ‏(`Super + Space`) أو الانتقال مباشرة إلى منتقي السمات باستخدام `Super + Ctrl + T`.

تُنسّق كل سمة سطح المكتب، والطرفية، وNeovim، وActivity Monitor ‏(btop)، ومتصفحك (Chrome أو Chromium أو Edge أو Brave)، وصدفة Omarchy بأكملها: الشريط العلوي، والقائمة، والإشعارات، والنوافذ المنبثقة لمستوى الصوت والسطوع، وشاشة القفل. أما في Obsidian، فيجب عليك اختيار سمة Omarchy يدويًا عبر _المظهر > السمات_ داخل التطبيق.

تحتوي السمات على مجموعة من صور الخلفية يمكنك الاختيار بينها باستخدام `Super + Ctrl + W`. انظر [الخلفيات](40-backgrounds.md) لإضافة خلفياتك الخاصة.

تفتح البطاقة الأخيرة، _المزيد من السمات_، السمات التي صنعها المجتمع على [themes.omarchy.org](https://themes.omarchy.org). اكتب للبحث، واضغط `Enter` لتثبيت السمة التي اخترتها والتبديل إليها. يحصل _المظهر > السمة > تحديث_ على أحدث إصداراتها. يمكنك أيضًا [صنع سمتك الخاصة](43-making-your-own-theme.md).

### مؤشرات الفأرة

افتح _المظهر > المؤشرات > اختيار_ لمعاينة المجموعات بألوانك الحالية. **Kite**، وهي الافتراضية، لها مؤشر مطوي وحلقة دوّارة. تقرن **Arcade** الحواف المتدرجة والساعة الرملية ذات البكسلات مع أيقونات Arcade. أما **Monolith** فهي الرصينة: إسفين بلا ذيل، وحواف مستقيمة وزوايا حادة في كل مكان، وحلقة من الكتل عند الانتظار. وتتبع الثلاث كلها ألوانك عند تغيير السمات. اختر **Adwaita** للعودة إلى المؤشر القياسي.

تظهر سمات المؤشرات التي تثبّتها بنفسك، من حزمة أو داخل `~/.local/share/icons`، في المنتقي نفسه مع معاينتها الخاصة. وتحافظ على ألوانها الخاصة.

يمكنك أيضًا تشغيل `omarchy cursors list` و`omarchy cursors current` و`omarchy cursors set Kite`. ثبّت مجموعة من مستودع Git ضمن _المظهر > المؤشرات > تثبيت_ أو باستخدام `omarchy cursors install <git-url>`. ولإزالة واحدة، استخدم _المظهر > المؤشرات > إزالة_ أو `omarchy cursors remove <name>`. وتؤدي إزالة المجموعة النشطة إلى إعادة Kite.

يتغير مؤشر سطح المكتب فورًا. إذا كانت نافذة ما تزال تُظهر المؤشر السابق، فأغلق التطبيق وأعد فتحه من المشغّل. يمكن لتطبيقات Qt وElectron وXWayland وFlatpak الاحتفاظ بالمؤشر الذي حمّلته عند بدء التشغيل. ويمكن لطرفية سبق أن فتحتها أن تمرر الاختيار السابق إلى عملياتها الفرعية.

### أيقونات التطبيقات

تُرسَم الأيقونات في مشغّل التطبيقات والرصيف بألوان سمتك، لذا تتغير معها. وهي تأتي من مجموعة أيقونات تختارها بمعزل عن السمة ضمن _المظهر > الأيقونات > اختيار_، من معاينات لكل مجموعة، وبالطريقة نفسها التي تختار بها سمة:

- _Papercraft_ هي الافتراضية: كل ما يأتي مثبّتًا، مرسومًا بأسلوب واحد. تحتفظ التطبيقات المعروفة بشعارها، مثل Chrome وHEY وYouTube، بشكلها وتكتسب ألوان السمة.
- _Arcade_ ترسم التطبيقات نفسها كفن بكسل 8-bit، كما كانت ستفعل وحدة تحكم ألعاب قديمة.
- _Original_ تُظهر كل تطبيق بالأيقونة التي أعطاه إياها صانعه.

#### تثبيت مجموعات الأيقونات وصنعها

يمكنك تثبيت مجموعة أيقونات صنعها شخص آخر باستخدام _المظهر > الأيقونات > تثبيت_ (أو `omarchy icons install <git url>`)، وإزالتها مرة أخرى ضمن _المظهر > الأيقونات > إزالة_. يجلب _المظهر > الأيقونات > تحديث_ أحدث إصدار من المجموعات التي ثبّتها.

لتصنع مجموعتك الخاصة، ضع أيقوناتك في `~/.config/omarchy/icons/<name>/`، ملفًا واحدًا لكل تطبيق، مسمّى وفق سطر `Icon=` في ملف `.desktop` الخاص بالتطبيق (مدخله في المشغّل):

- يُعرض الملف الذي ينتهي بـ `.svg` كما هو.
- يُرسم الملف الذي ينتهي بـ `.svg.tpl` بألوان السمة: اكتب `{{ icon_main }}` أو `{{ icon_mark }}` أو `{{ icon_paper }}` أو `{{ icon_body }}` أو `{{ icon_edge }}` أو `{{ icon_ink }}` أو `{{ icon_shadow }}` أو `{{ icon_red }}` أو `{{ icon_orange }}` حيثما يأتي اللون.
- أضف `preview.png` لإظهار مجموعتك في المنتقي. وبدونها، يرسم Omarchy معاينة من أيقوناتك.

تُعدّ المجموعة الافتراضية في `/usr/share/omarchy/icons/papercraft/` مكانًا جيدًا لتبدأ منه. ولتغيير أيقونة واحدة من المجموعة الافتراضية، ضع نسختك في `~/.config/omarchy/icons/papercraft/`.

### الإقلاع وتسجيل الدخول

تتبع الشاشة التي تطلب كلمة مرور محرك الأقراص عند بدء تشغيل الحاسوب، وشاشة تسجيل الدخول، السمة أيضًا. في كل مرة تبدّل فيها السمات، تلتقط خلفيتها ونصها ولونها المميز وألوانها الحمراء، وصورتها الخاصة بدلًا من شعار Omarchy إن كان لها واحدة، لذا لا توجد طريقة منفصلة لفتح القفل لتختارها. يمكن أن تحتوي السمة أيضًا على صورة لشاشة إيقاف التشغيل. وعلى أجهزة Mac المزودة بـ Apple Silicon، تحتفظ شاشة كلمة مرور محرك الأقراص بالمظهر الافتراضي لـ Omarchy مهما كانت السمة.

![شاشة كلمة مرور محرك الأقراص في ثلاث سمات، في كل منها شعار Omarchy وحقل كلمة المرور بألوان تلك السمة](images/themes-login.webp)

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
