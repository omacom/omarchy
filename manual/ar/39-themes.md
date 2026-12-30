# السمات

تضع السمة ألوان النظام بأكمله وخلفيته دفعة واحدة. يأتي Omarchy مع ثمانٍ وعشرين سمة جميلة. يمكنك الاختيار بينها عبر _Appearance > Theme > Choose_ في قائمة Omarchy (`Super + Space`) أو الانتقال مباشرة إلى منتقي السمات باستخدام `Super + Ctrl + T`.

تُنسِّق كل سمة سطح المكتب والطرفية وNeovim وActivity Monitor (btop) ومتصفحك (Chrome أو Chromium أو Edge أو Brave) وصدفة Omarchy بأكملها: الشريط العلوي والقائمة والإشعارات والنوافذ المنبثقة لمستوى الصوت والسطوع وشاشة القفل. أما في Obsidian، فيجب عليك اختيار سمة Omarchy يدويًا عبر _Appearance > Themes_ داخل التطبيق.

للسمات مجموعة من صور الخلفية يمكنك الاختيار بينها باستخدام `Super + Ctrl + W`. راجع [الخلفيات](40-backgrounds.md) لإضافة خلفياتك الخاصة.

_Vintage Machines_ بطاقة خاصة بها قرب النهاية. اضغط `Enter` لفتحها والاختيار من _Omarchy 95_ و_Omadore 64_ و_Omiga Workbench_ و_Omac OS 9_ و_Omac OS X_، التي تحوّل سطح المكتب بأكمله إلى حاسوب آخر، بأيقوناتها ومؤشراتها وأشرطة عناوينها وشريطها وشاشة توقفها وشاشة قفلها الخاصة. `Escape` يُعيدك إلى الخلف.

البطاقة الأخيرة، _More themes_، تفتح السمات التي صنعها المجتمع على [themes.omarchy.org](https://themes.omarchy.org). اكتب للبحث، واضغط `Enter` لتثبيت السمة التي اخترتها والتبديل إليها. يجلب _Appearance > Theme > Update_ أحدث إصداراتها. يمكنك أيضًا [صنع سمتك الخاصة](43-making-your-own-theme.md).

### مؤشرات الفأرة

افتح _Appearance > Cursors > Choose_ لمعاينة المجموعات بألوانك الحالية. **Kite**، الافتراضية، لها مؤشر مطوي وحلقة دوّارة. تجمع **Arcade** بين الحواف المتدرجة وساعة رملية من البكسلات وأيقونات Arcade. أما **Monolith** فهي الرصينة: إسفين بلا ذيل وحواف مستقيمة وزوايا حادة في كل مكان، وحلقة من الكتل للانتظار. تتبع الثلاث كلها ألوانك عندما تغيّر السمات. اختر **Adwaita** للعودة إلى المؤشر القياسي.

سمات المؤشرات التي تثبّتها بنفسك، من حزمة أو في `~/.local/share/icons`، تظهر في المنتقي نفسه بمعاينتها الخاصة. وهي تحتفظ بألوانها الخاصة.

يمكنك أيضًا تشغيل `omarchy cursors list` و`omarchy cursors current` و`omarchy cursors set Kite`. ثبّت مجموعة من مستودع Git ضمن _Appearance > Cursors > Install_ أو باستخدام `omarchy cursors install <git-url>`. ولإزالة واحدة، استخدم _Appearance > Cursors > Remove_ أو `omarchy cursors remove <name>`. إزالة المجموعة النشطة تُعيد Kite.

يتغيّر مؤشر سطح المكتب فورًا. إذا كانت نافذة ما تزال تُظهر المؤشر السابق، فأغلق التطبيق وأعد فتحه من المشغّل. يمكن لتطبيقات Qt وElectron وXWayland وFlatpak أن تحتفظ بالمؤشر الذي حمّلته عند بدء التشغيل. ويمكن لطرفية سبق أن فتحتها أن تمرّر الاختيار السابق إلى أبنائها.

### أيقونات التطبيقات

تُرسَم الأيقونات في مشغّل التطبيقات والرصيف بألوان سمتك، لذا تتغيّر معها. وهي تأتي من مجموعة أيقونات تختارها منفصلة عن السمة ضمن _Appearance > Icons > Choose_، من معاينات كل مجموعة، بالطريقة نفسها التي تختار بها سمة:

- _Papercraft_ هي الافتراضية: كل ما يأتي مثبّتًا، مرسومًا بأسلوب واحد. التطبيقات المعروفة بشعارها، مثل Chrome أو HEY أو YouTube، تحتفظ بشكلها وتأخذ ألوان السمة.
- _Arcade_ ترسم التطبيقات نفسها كفن بكسل 8-bit، كما كانت ستفعل وحدة ألعاب قديمة.
- _Original_ تُظهر كل تطبيق بالأيقونة التي أعطاه إياها صانعه.

#### تثبيت مجموعات الأيقونات وصنعها

يمكنك تثبيت مجموعة أيقونات صنعها شخص آخر باستخدام _Appearance > Icons > Install_ (أو `omarchy icons install <git url>`)، وإزالتها مجددًا ضمن _Appearance > Icons > Remove_. يجلب _Appearance > Icons > Update_ أحدث إصدار من المجموعات التي ثبّتها.

لصنع مجموعتك الخاصة، ضع أيقوناتك في `~/.config/omarchy/icons/<name>/`، ملفًا واحدًا لكل تطبيق، مُسمّى على اسم سطر `Icon=` في ملف `.desktop` الخاص بالتطبيق (إدخال المشغّل الخاص به):

- يُعرَض الملف الذي ينتهي بـ `.svg` كما هو.
- يُرسَم الملف الذي ينتهي بـ `.svg.tpl` بألوان السمة: اكتب `{{ icon_main }}` أو `{{ icon_mark }}` أو `{{ icon_paper }}` أو `{{ icon_body }}` أو `{{ icon_edge }}` أو `{{ icon_ink }}` أو `{{ icon_shadow }}` أو `{{ icon_red }}` أو `{{ icon_orange }}` حيثما يوضع اللون.
- أضف `preview.png` لإظهار مجموعتك في المنتقي. وبدونه، يرسم Omarchy معاينة من أيقوناتك.

المجموعة الافتراضية في `/usr/share/omarchy/icons/papercraft/` مكان جيد للبدء منه. لتغيير أيقونة واحدة من المجموعة الافتراضية، ضع نسختك في `~/.config/omarchy/icons/papercraft/`.

### الإقلاع وتسجيل الدخول

الشاشة التي تطلب كلمة مرور القرص عند بدء تشغيل الحاسوب وشاشة تسجيل الدخول تتبعان السمة أيضًا. في كل مرة تبدّل فيها السمات، تلتقطان خلفيتها ونصها ولونها المميز وألوانها الحمراء، وصورتها الخاصة إن وُجدت بدلًا من شعار Omarchy، لذا لا يوجد تصميم منفصل لإلغاء القفل تختاره. يمكن أن يكون للسمة أيضًا صورة لشاشة إيقاف التشغيل. على أجهزة Apple Silicon Macs، تحتفظ شاشة كلمة مرور القرص بمظهر Omarchy الافتراضي مهما كانت السمة.

![شاشة كلمة مرور القرص في ثلاث سمات، كل منها بشعار Omarchy وحقل كلمة المرور بألوان تلك السمة](images/themes-login.webp)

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
