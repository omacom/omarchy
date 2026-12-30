# السمات

تمنح السمة ألوان النظام بأكمله وخلفيته دفعة واحدة. يأتي Omarchy مع ثلاثين سمة جميلة. يمكنك الاختيار بينها عبر _Appearance > Theme > Choose_ في قائمة Omarchy (`Super + Space`) أو الانتقال مباشرة إلى منتقي السمات باستخدام `Super + Ctrl + T`.

تُضفي كل سمة طابعها على سطح المكتب والطرفية وNeovim ومراقب النشاط (btop) ومتصفحك (Chrome أو Chromium أو Edge أو Brave) وواجهة Omarchy بأكملها: الشريط العلوي والقائمة والإشعارات والنوافذ المنبثقة لمستوى الصوت والسطوع وشاشة القفل. بالنسبة إلى Obsidian، يجب عليك اختيار سمة Omarchy يدويًا عبر _Appearance > Themes_ داخل التطبيق.

تحتوي السمات على مجموعة من صور الخلفية يمكنك الاختيار بينها باستخدام `Super + Ctrl + W`. راجع [الخلفيات](40-backgrounds.md) لإضافة صورك الخاصة.

_Vintage Machines_ بطاقة خاصة بها قرب النهاية. اضغط `Enter` لفتحها واختر من _Omarchy 95_ و_Omadore 64_ و_Omiga Workbench_ و_Omac OS 9_ و_Omac OS X_، والتي تحوّل سطح المكتب بأكمله إلى جهاز كمبيوتر آخر، بأيقوناته ومؤشراته وأشرطة عناوينه وشريطه وشاشة توقفه وشاشة قفله الخاصة. `Escape` يعيدك إلى الخلف.

البطاقة الأخيرة، _More themes_، تفتح السمات التي صنعها المجتمع على [themes.omarchy.org](https://themes.omarchy.org). اكتب للبحث، واضغط `Enter` لتثبيت السمة التي اخترتها والتبديل إليها. يجلب _Appearance > Theme > Update_ أحدث إصداراتها. يمكنك أيضًا [صنع سمتك الخاصة](43-making-your-own-theme.md).

### مؤشرات الماوس

افتح _Appearance > Cursors > Choose_ لمعاينة المجموعات بألوانك الحالية. **Kite**، وهو الافتراضي، له مؤشر مطوي وحلقة دوّارة. يجمع **Arcade** بين الحواف المتدرجة والساعة الرملية البكسلية وأيقونات Arcade. أما **Monolith** فهو الرصين: إسفين بلا ذيل وحواف مستقيمة وزوايا حادة في كل مكان وحلقة من الكتل للانتظار. تتبع المؤشرات الثلاثة ألوانك عندما تغيّر السمات. اختر **Adwaita** للعودة إلى المؤشر القياسي.

تظهر سمات المؤشر التي تثبّتها بنفسك، من حزمة أو في `~/.local/share/icons`، في المنتقي نفسه مع معاينتها الخاصة. وهي تحتفظ بألوانها الخاصة.

يمكنك أيضًا تشغيل `omarchy cursors list` و`omarchy cursors current` و`omarchy cursors set Kite`. ثبّت مجموعة من مستودع Git عبر _Appearance > Cursors > Install_ أو باستخدام `omarchy cursors install <git-url>`. لإزالة مجموعة، استخدم _Appearance > Cursors > Remove_ أو `omarchy cursors remove <name>`. إزالة المجموعة النشطة تعيد Kite.

يتغير مؤشر سطح المكتب فورًا. إذا كانت نافذة ما تزال تُظهر المؤشر السابق، فأغلق التطبيق وأعد فتحه من المشغّل. يمكن لتطبيقات Qt وElectron وXWayland وFlatpak الاحتفاظ بالمؤشر الذي حمّلته عند بدء التشغيل. ويمكن لطرفية كنت قد فتحتها بالفعل أن تمرّر الاختيار السابق إلى عملياتها الفرعية.

### أيقونات التطبيقات

تُرسم الأيقونات في مشغّل التطبيقات والرصيف بألوان سمتك، لذا تتغير معها. وهي تأتي من مجموعة أيقونات تختارها بشكل منفصل عن السمة عبر _Appearance > Icons > Choose_، من معاينات كل مجموعة، بالطريقة نفسها التي تختار بها سمة:

- _Papercraft_ هي الافتراضية: كل ما يأتي مثبّتًا، مرسومًا بأسلوب واحد. التطبيقات المعروفة بشعارها، مثل Chrome أو HEY أو YouTube، تحتفظ بشكلها وتكتسب ألوان السمة.
- _Arcade_ يرسم التطبيقات نفسها كفن بكسل 8-bit، كما كانت ستفعل وحدة تحكّم ألعاب قديمة.
- _Original_ يُظهر كل تطبيق بالأيقونة التي أعطاه إياها صانعه.

#### تثبيت مجموعات الأيقونات وصنعها

يمكنك تثبيت مجموعة أيقونات صنعها شخص آخر عبر _Appearance > Icons > Install_ (أو `omarchy icons install <git url>`)، وإزالتها مجددًا عبر _Appearance > Icons > Remove_. يجلب _Appearance > Icons > Update_ أحدث إصدار من المجموعات التي ثبّتها.

لصنع مجموعتك الخاصة، ضع أيقوناتك في `~/.config/omarchy/icons/<name>/`، ملفًا واحدًا لكل تطبيق، مسمّى على سطر `Icon=` في ملف `.desktop` الخاص بالتطبيق (إدخال المشغّل الخاص به):

- الملف الذي ينتهي بـ `.svg` يُعرض كما هو.
- الملف الذي ينتهي بـ `.svg.tpl` يُرسم بألوان السمة: اكتب `{{ icon_main }}` أو `{{ icon_mark }}` أو `{{ icon_paper }}` أو `{{ icon_body }}` أو `{{ icon_edge }}` أو `{{ icon_ink }}` أو `{{ icon_shadow }}` أو `{{ icon_red }}` أو `{{ icon_orange }}` حيث يوضع اللون.
- أضف `preview.png` لإظهار مجموعتك في المنتقي. وبدونه، يرسم Omarchy معاينة من أيقوناتك.

المجموعة الافتراضية في `/usr/share/omarchy/icons/papercraft/` مكان جيد للبدء منه. لتغيير أيقونة واحدة من المجموعة الافتراضية، ضع نسختك في `~/.config/omarchy/icons/papercraft/`.

### الإقلاع وتسجيل الدخول

الشاشة التي تطلب كلمة مرور محرك الأقراص عند بدء الكمبيوتر وشاشة تسجيل الدخول تتبعان السمة أيضًا. في كل مرة تبدّل فيها السمات، تلتقطان خلفيتها ونصها ولونها المميز ولونها الأحمر، وصورتها الخاصة بدلًا من شعار Omarchy إذا كانت لها واحدة، فلا يوجد تصميم منفصل لفتح القفل لتختاره. ويمكن أن تحتوي السمة أيضًا على صورة لشاشة إيقاف التشغيل. على أجهزة Apple Silicon Macs، تحتفظ شاشة كلمة مرور محرك الأقراص بمظهر Omarchy الافتراضي مهما كانت السمة.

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
