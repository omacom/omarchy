# السمات

تضبط السمة ألوان النظام بأكمله وخلفيته في آنٍ واحد. يأتي Omarchy مع ثمانٍ وعشرين سمة جميلة. يمكنك الاختيار بينها عبر _المظهر > السمة > اختيار_ في قائمة Omarchy (`Super + Space`) أو الانتقال مباشرة إلى محدد السمات باستخدام `Super + Ctrl + T`.

تُطبِّق كل سمة أسلوبها على سطح المكتب، والطرفية، وNeovim، ومراقب النشاط (btop)، ومتصفحك (Chrome أو Chromium أو Edge أو Brave)، وعلى واجهة Omarchy بأكملها: الشريط العلوي، والقائمة، والإشعارات، والنوافذ المنبثقة لمستوى الصوت والسطوع، وشاشة القفل. أما في Obsidian، فعليك اختيار سمة Omarchy يدويًا عبر _المظهر > السمات_ داخل التطبيق.

لدى السمات مجموعة من صور الخلفية يمكنك الاختيار بينها باستخدام `Super + Ctrl + W`. راجع [الخلفيات](40-backgrounds.md) لإضافة صورك الخاصة.

تُعدّ _Vintage Machines_ بطاقة قائمة بذاتها قرب النهاية. اضغط `Enter` لفتحها واختر من _Omarchy 95_ أو _Omadore 64_ أو _Omiga Workbench_ أو _Omac OS 9_ أو _Omac OS X_، وهي تحوّل سطح المكتب بأكمله إلى كمبيوتر آخر، بأيقوناتها ومؤشراتها وأشرطة عناوينها وشريطها وشاشة توقفها الخاصة. يعود بك `Escape` إلى الخلف.

تفتح البطاقة الأخيرة، _More themes_، السمات التي صنعها المجتمع على [themes.omarchy.org](https://themes.omarchy.org). اكتب للبحث، واضغط `Enter` لتثبيت السمة التي اخترتها والتبديل إليها. يحصل _المظهر > السمة > تحديث_ على أحدث إصداراتها. يمكنك أيضًا [صنع سمتك الخاصة](43-making-your-own-theme.md).

### مؤشرات الماوس

افتح _المظهر > المؤشرات > اختيار_ لمعاينة المجموعات بألوانك الحالية. تتميز **Kite**، الافتراضية، بمؤشر مطوي وحلقة دوّارة. وتجمع **Arcade** بين الحواف المتدرجة وساعة رملية من البكسلات وأيقونات Arcade. أما **Monolith** فهي الرصينة: إسفين بلا ذيل، وحواف مستقيمة وزوايا حادة في كل مكان، وحلقة من الكتل للانتظار. تتبع الثلاث جميعها ألوانك عندما تغيّر السمات. اختر **Adwaita** للعودة إلى المؤشر القياسي.

تظهر سمات المؤشرات التي تثبّتها بنفسك، من حزمة أو داخل `~/.local/share/icons`، في المحدد نفسه مع معاينتها الخاصة. وتحتفظ بألوانها الخاصة.

يمكنك أيضًا تشغيل `omarchy cursors list` و`omarchy cursors current` و`omarchy cursors set Kite`. ثبّت مجموعة من مستودع Git ضمن _المظهر > المؤشرات > تثبيت_ أو باستخدام `omarchy cursors install <git-url>`. ولإزالة واحدة، استخدم _المظهر > المؤشرات > إزالة_ أو `omarchy cursors remove <name>`. وتعيد إزالة المجموعة النشطة Kite.

يتغيّر مؤشر سطح المكتب فورًا. وإذا كانت نافذة ما لا تزال تُظهر المؤشر السابق، فأغلق التطبيق وأعد فتحه من المشغّل. ويمكن لتطبيقات Qt وElectron وXWayland وFlatpak أن تحتفظ بالمؤشر الذي حمّلته عند بدء التشغيل. ويمكن لطرفية سبق أن فتحتها أن تمرر الاختيار السابق إلى عملياتها الفرعية.

### أيقونات التطبيقات

تُرسَم الأيقونات في مشغّل التطبيقات وشريط التطبيقات بألوان سمتك، لذا تتغيّر معها. وهي تأتي من مجموعة أيقونات تختارها بمعزل عن السمة ضمن _المظهر > الأيقونات > اختيار_، من معاينات كل مجموعة، بالطريقة نفسها التي تختار بها سمة:

- _Papercraft_ هي الافتراضية: كل ما يأتي مثبّتًا، مرسوم بأسلوب واحد. وتحتفظ التطبيقات المعروفة بشعارها، مثل Chrome وHEY وYouTube، بشكلها وتكتسب ألوان السمة.
- _Arcade_ ترسم التطبيقات نفسها كفن بكسل 8-bit، كما كانت ستفعل وحدة تحكم ألعاب قديمة.
- _Original_ تُظهر كل تطبيق بالأيقونة التي منحه إياها صانعه.

#### تثبيت مجموعات الأيقونات وصنعها

يمكنك تثبيت مجموعة أيقونات صنعها شخص آخر باستخدام _المظهر > الأيقونات > تثبيت_ (أو `omarchy icons install <git url>`)، وإزالتها مرة أخرى ضمن _المظهر > الأيقونات > إزالة_. ويجلب _المظهر > الأيقونات > تحديث_ أحدث إصدار من المجموعات التي ثبّتها.

لصنع مجموعتك الخاصة، ضع أيقوناتك في `~/.config/omarchy/icons/<name>/`، ملفًا واحدًا لكل تطبيق، مسمّى تسمية سطر `Icon=` في ملف `.desktop` الخاص بالتطبيق (إدخال المشغّل الخاص به):

- الملف الذي ينتهي بـ `.svg` يُعرَض كما هو.
- الملف الذي ينتهي بـ `.svg.tpl` يُرسَم بألوان السمة: اكتب `{{ icon_main }}` أو `{{ icon_mark }}` أو `{{ icon_paper }}` أو `{{ icon_body }}` أو `{{ icon_edge }}` أو `{{ icon_ink }}` أو `{{ icon_shadow }}` أو `{{ icon_red }}` أو `{{ icon_orange }}` حيث يوضع اللون.
- أضف `preview.png` لإظهار مجموعتك في المحدد. وبدونه، يرسم Omarchy معاينة من أيقوناتك.

تُعدّ المجموعة الافتراضية في `/usr/share/omarchy/icons/papercraft/` مكانًا جيدًا للبدء منه. ولتغيير أيقونة واحدة من المجموعة الافتراضية، ضع نسختك في `~/.config/omarchy/icons/papercraft/`.

### الإقلاع وتسجيل الدخول

تتبع الشاشة التي تطلب كلمة مرور محرك الأقراص عند بدء تشغيل الكمبيوتر، وشاشة تسجيل الدخول، السمة أيضًا. وفي كل مرة تبدّل فيها السمات، تكتسبان خلفيتها وألوان نصها وتمييزها وألوانها الحمراء، وصورتها الخاصة بدلًا من شعار Omarchy إذا كانت لديها واحدة، فلا توجد تصميمات منفصلة لفتح القفل لتختار بينها. ويمكن أن تكون للسمة أيضًا صورة لشاشة إيقاف التشغيل. وعلى أجهزة Apple Silicon Macs، تحتفظ شاشة كلمة مرور محرك الأقراص بمظهر Omarchy الافتراضي مهما كانت السمة.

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
