# السمات

تُحدِّد السمة ألوان النظام بأكمله وخلفيته دفعة واحدة. يأتي Omarchy مع ثلاث وعشرين سمة جميلة. يمكنك الاختيار من بينها عبر _المظهر > السمة > اختيار_ في قائمة Omarchy (`Super + Space`) أو الانتقال مباشرة إلى منتقي السمات باستخدام `Super + Ctrl + T`.

تُنسِّق كل سمة سطح المكتب، والطرفية، وNeovim، وActivity Monitor (btop)، ومتصفحك (Chrome أو Chromium أو Edge أو Brave)، وصدفة Omarchy بأكملها: الشريط العلوي، والقائمة، والإشعارات، والنوافذ المنبثقة لمستوى الصوت والسطوع، وشاشة القفل. أما في Obsidian، فيجب عليك اختيار سمة Omarchy يدويًا عبر _المظهر > السمات_ داخل التطبيق.

تحتوي السمات على مجموعة من صور الخلفية يمكنك الاختيار من بينها باستخدام `Super + Ctrl + W`. راجع [الخلفيات](40-backgrounds.md) لإضافة صورك الخاصة.

يمكنك العثور على مزيد من السمات في [صفحة السمات الإضافية](https://omarchy.org/themes/) أو حتى [إنشاء سمتك الخاصة](43-making-your-own-theme.md).

### مؤشرات الفأرة

افتح _المظهر > المؤشرات > اختيار_ لمعاينة المجموعات بألوانك الحالية. **Kite**، الافتراضي، له مؤشر مطوي وحلقة دوّارة. يجمع **Arcade** بين الحواف المتدرجة والساعة الرملية المرسومة بالبكسل مع أيقونات Arcade. أما **Monolith** فهو الرصين: إسفين بلا ذيل، وحواف مستقيمة وزوايا حادة في كل مكان، وحلقة من الكتل للانتظار. وتتبع الثلاثة ألوانك عندما تغيّر السمات. اختر **Adwaita** للعودة إلى المؤشر القياسي.

تظهر سمات المؤشر التي تثبّتها بنفسك، من حزمة أو في `~/.local/share/icons`، في المنتقي نفسه مع معاينتها الخاصة. وتحتفظ بألوانها الخاصة.

يمكنك أيضًا تشغيل `omarchy cursors list` و`omarchy cursors current` و`omarchy cursors set Kite`. ثبّت مجموعة من مستودع Git ضمن _المظهر > المؤشرات > تثبيت_ أو باستخدام `omarchy cursors install <git-url>`. ولإزالة مجموعة، استخدم _المظهر > المؤشرات > إزالة_ أو `omarchy cursors remove <name>`. وتعيد إزالة المجموعة النشطة Kite.

يتغيّر مؤشر سطح المكتب فورًا. إذا كانت نافذة لا تزال تُظهر المؤشر السابق، فأغلق التطبيق وأعد فتحه من المشغّل. ويمكن لتطبيقات Qt وElectron وXWayland وFlatpak أن تحتفظ بالمؤشر الذي حمّلته عند بدء التشغيل. ويمكن لطرفية كنت قد فتحتها بالفعل أن تمرّر الاختيار السابق إلى عملياتها الفرعية.

### أيقونات التطبيقات

تُرسم الأيقونات في مشغّل التطبيقات وDock بألوان سمتك، لذا تتغيّر معها. وهي تأتي من مجموعة أيقونات تختارها بشكل منفصل عن السمة ضمن _المظهر > الأيقونات > اختيار_، من معاينات لكل مجموعة، بالطريقة نفسها التي تختار بها سمة:

- _Papercraft_ هو الافتراضي: كل ما يأتي مثبّتًا، مرسوم بأسلوب واحد. وتحتفظ التطبيقات المعروفة بشعارها، مثل Chrome وHEY وYouTube، بشكلها وتأخذ ألوان السمة.
- يرسم _Arcade_ التطبيقات نفسها كفن بكسل 8-bit، كما كانت ستفعل وحدة تحكم ألعاب قديمة.
- يُظهر _Original_ كل تطبيق بالأيقونة التي أعطاه إياها صانعه.

#### تثبيت مجموعات الأيقونات وإنشاؤها

يمكنك تثبيت مجموعة أيقونات أنشأها شخص آخر باستخدام _المظهر > الأيقونات > تثبيت_ (أو `omarchy icons install <git url>`)، وإزالتها مجددًا ضمن _المظهر > الأيقونات > إزالة_. ويجلب _المظهر > الأيقونات > تحديث_ أحدث إصدار من المجموعات التي ثبّتها.

لإنشاء مجموعتك الخاصة، ضع أيقوناتك في `~/.config/omarchy/icons/<name>/`، ملف واحد لكل تطبيق، مسمى على اسم سطر `Icon=` في ملف `.desktop` الخاص بالتطبيق (إدخال المشغّل الخاص به):

- يُعرض الملف الذي ينتهي بـ `.svg` كما هو.
- يُرسم الملف الذي ينتهي بـ `.svg.tpl` بألوان السمة: اكتب `{{ icon_main }}`، أو `{{ icon_mark }}`، أو `{{ icon_paper }}`، أو `{{ icon_body }}`، أو `{{ icon_edge }}`، أو `{{ icon_ink }}`، أو `{{ icon_shadow }}`، أو `{{ icon_red }}`، أو `{{ icon_orange }}` حيث يوضع لون.
- أضف `preview.png` لإظهار مجموعتك في المنتقي. وبدونه، يرسم Omarchy معاينة من أيقوناتك.

تُعد المجموعة الافتراضية في `/usr/share/omarchy/icons/papercraft/` مكانًا جيدًا للبدء منه. ولتغيير أيقونة واحدة من المجموعة الافتراضية، ضع نسختك في `~/.config/omarchy/icons/papercraft/`.

### الإقلاع وتسجيل الدخول

الشاشة التي تطلب كلمة مرور محرك الأقراص عند بدء تشغيل الكمبيوتر، وشاشة تسجيل الدخول، تتبعان السمة أيضًا. وفي كل مرة تبدّل فيها السمات، تأخذان خلفيتها ونصها ولونها المميز وألوانها الحمراء، وصورتها الخاصة بدلًا من شعار Omarchy إن كانت لديها واحدة، لذا لا يوجد تصميم منفصل لإلغاء القفل لتختاره. ويمكن أن تحتوي السمة أيضًا على صورة لشاشة إيقاف التشغيل. أما على أجهزة Mac المزودة بـ Apple Silicon، فتحتفظ شاشة كلمة مرور محرك الأقراص بمظهر Omarchy الافتراضي أيًا كانت السمة.

![شاشة كلمة مرور محرك الأقراص في ثلاث سمات، كل منها بشعار Omarchy وحقل كلمة المرور بألوان تلك السمة](images/themes-login.webp)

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
