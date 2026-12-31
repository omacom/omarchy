# السمات

تضع السمة ألوان النظام بأكمله وخلفيته دفعة واحدة. يأتي Omarchy مع ثلاثين سمة جميلة. يمكنك الاختيار بينها عبر _Appearance > Theme > Choose_ في قائمة Omarchy (`Super + Space`) أو الانتقال مباشرة إلى منتقي السمات باستخدام `Super + Ctrl + T`.

تُنسّق كل سمة سطح المكتب والطرفية وNeovim وActivity Monitor (btop) ومتصفحك (Chrome أو Chromium أو Edge أو Brave)، وكل واجهة Omarchy: الشريط العلوي والقائمة والإشعارات ونوافذ الصوت والسطوع المنبثقة وشاشة القفل. أما في Obsidian، فيجب عليك اختيار سمة Omarchy يدويًا عبر _Appearance > Themes_ داخل التطبيق.

تحتوي السمات على مجموعة من صور الخلفية يمكنك الاختيار بينها باستخدام `Super + Ctrl + W`. راجع [الخلفيات](40-backgrounds.md) لإضافة خلفياتك الخاصة.

_Vintage Machines_ بطاقة قائمة بذاتها قرب النهاية. اضغط `Enter` لفتحها واختر من _Omarchy 95_ أو _Omadore 64_ أو _Omiga Workbench_ أو _Omac OS 9_ أو _Omac OS X_، وهي التي تحوّل سطح المكتب بأكمله إلى حاسوب آخر، بأيقوناتها ومؤشراتها وأشرطة عناوينها وشريطها وشاشة توقفها وشاشة قفلها الخاصة. يُرجعك `Escape` إلى الخلف.

تفتح البطاقة الأخيرة، _More themes_، السمات التي صنعها المجتمع على [themes.omarchy.org](https://themes.omarchy.org). اكتب للبحث، واضغط `Enter` لتثبيت السمة التي اخترتها والتبديل إليها. يجلب _Appearance > Theme > Update_ أحدث إصداراتها. يمكنك أيضًا [صنع سمتك الخاصة](43-making-your-own-theme.md).

### مؤشرات الفأرة

افتح _Appearance > Cursors > Choose_ لمعاينة المجموعات بألوانك الحالية. **Kite**، الافتراضية، لها مؤشر مطوي وحلقة دوّارة. تجمع **Arcade** بين الحواف المتدرجة وساعة رملية بالبكسل مع أيقونات Arcade. أما **Monolith** فهي الرصينة: إسفين بلا ذيل وحواف مستقيمة وزوايا حادة في كل مكان، وحلقة من الكتل للانتظار. تتبع الثلاث جميعها ألوانك عند تغيير السمات. اختر **Adwaita** للعودة إلى المؤشر القياسي.

تظهر سمات المؤشرات التي تثبّتها بنفسك، من حزمة أو في `~/.local/share/icons`، في المنتقي نفسه مع معاينتها الخاصة. وتحتفظ بألوانها الخاصة.

يمكنك أيضًا تشغيل `omarchy cursors list` و`omarchy cursors current` و`omarchy cursors set Kite`. ثبّت مجموعة من مستودع Git ضمن _Appearance > Cursors > Install_ أو باستخدام `omarchy cursors install <git-url>`. ولإزالة واحدة، استخدم _Appearance > Cursors > Remove_ أو `omarchy cursors remove <name>`. تؤدي إزالة المجموعة النشطة إلى إعادة Kite.

يتغير مؤشر سطح المكتب فورًا. إذا كانت نافذة ما تزال تُظهر المؤشر السابق، فأغلق التطبيق وأعد فتحه من المشغّل. يمكن لتطبيقات Qt وElectron وXWayland وFlatpak الاحتفاظ بالمؤشر الذي حمّلته عند بدء التشغيل. ويمكن لطرفية سبق أن فتحتها تمرير الاختيار السابق إلى عملياتها الفرعية.

### أيقونات التطبيقات

تُرسَم الأيقونات في مشغّل التطبيقات والرصيف بألوان سمتك، فتتغير معها. وهي تأتي من مجموعة أيقونات تختارها بشكل منفصل عن السمة ضمن _Appearance > Icons > Choose_، من معاينات كل مجموعة، بالطريقة نفسها التي تختار بها سمة:

- _Papercraft_ هي الافتراضية: كل ما يأتي مثبّتًا، مرسوم بأسلوب واحد. التطبيقات المعروفة بشعارها، مثل Chrome أو HEY أو YouTube، تحتفظ بشكلها وتكتسب ألوان السمة.
- _Arcade_ ترسم التطبيقات نفسها كفن بكسل 8-bit، كما كانت ستفعل وحدة تحكم ألعاب قديمة.
- _Cutout_ ترسمها كمطبوعات جريئة مقصوصة يدويًا بحافة ورقية. وهي المجموعة التي يأتي بها _Bound_.
- _Original_ تُظهر كل تطبيق بالأيقونة التي أعطاه إياها صانعه.

#### تثبيت مجموعات الأيقونات وإنشاؤها

يمكنك تثبيت مجموعة أيقونات صنعها شخص آخر باستخدام _Appearance > Icons > Install_ (أو `omarchy icons install <git url>`)، وإزالتها مجددًا ضمن _Appearance > Icons > Remove_. يجلب _Appearance > Icons > Update_ أحدث إصدار من المجموعات التي ثبّتها.

لصنع مجموعتك الخاصة، ضع أيقوناتك في `~/.config/omarchy/icons/<name>/`، ملفًا واحدًا لكل تطبيق، مسمّى وفق سطر `Icon=` في ملف `.desktop` الخاص بالتطبيق (إدخال المشغّل الخاص به):

- الملف الذي ينتهي بـ `.svg` يُعرض كما هو.
- الملف الذي ينتهي بـ `.svg.tpl` يُرسَم بألوان السمة: اكتب `{{ icon_main }}` أو `{{ icon_mark }}` أو `{{ icon_paper }}` أو `{{ icon_body }}` أو `{{ icon_edge }}` أو `{{ icon_ink }}` أو `{{ icon_shadow }}` أو `{{ icon_red }}` أو `{{ icon_orange }}` حيث يوضع اللون.
- أضف `preview.png` لإظهار مجموعتك في المنتقي. وبدونه، يرسم Omarchy معاينة من أيقوناتك.

المجموعة الافتراضية في `/usr/share/omarchy/icons/papercraft/` مكان جيد للبدء منه. لتغيير أيقونة واحدة من المجموعة الافتراضية، ضع نسختك في `~/.config/omarchy/icons/papercraft/`.

### الإقلاع وتسجيل الدخول

تتبع السمة أيضًا الشاشة التي تطلب كلمة مرور محرك الأقراص عند بدء تشغيل الحاسوب، وشاشة تسجيل الدخول. في كل مرة تبدّل فيها السمات، تكتسبان خلفيتها وألوان نصها ولونها المميز وألوانها الحمراء، وصورتها الخاصة بدلًا من شعار Omarchy إن كانت لها واحدة، فلا يوجد تصميم منفصل لفتح القفل تختاره. يمكن أن تحتوي السمة أيضًا على صورة لشاشة إيقاف التشغيل. على أجهزة Mac المزودة بـ Apple Silicon، تحتفظ شاشة كلمة مرور محرك الأقراص بمظهر Omarchy الافتراضي أيًا كانت السمة.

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

 ![bound](../themes/bound/preview.png)
_Bound_

 ![giants](../themes/giants/preview.png)
_Giants_
