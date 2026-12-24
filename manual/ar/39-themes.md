# السِّمات

تُحدِّد السِّمة ألوان النظام بأكمله وخلفيته دفعة واحدة. يأتي Omarchy مع ثلاث وعشرين سِمة جميلة. يمكنك الاختيار من بينها عبر _Appearance > Theme_ في قائمة Omarchy (`Super + Space`) أو الانتقال مباشرة إلى مُنتقي السِّمات باستخدام `Super + Ctrl + T`.

تُنسِّق كل سِمةٍ سطح المكتب والطرفية وNeovim وActivity Monitor (btop) ومتصفحك (Chrome أو Chromium أو Edge أو Brave) وواجهة Omarchy بأكملها: الشريط العلوي والقائمة والإشعارات والنوافذ المنبثقة لمستوى الصوت والسطوع وشاشة القفل. أما بالنسبة إلى Obsidian، فيجب عليك اختيار سِمة Omarchy يدويًا عبر _Appearance > Themes_ داخل التطبيق.

تحتوي السِّمات على مجموعة من صور الخلفية يمكنك التنقّل بينها باستخدام `Super + Ctrl + W`. راجع [الخلفيات](40-backgrounds.md) لإضافة خلفياتك الخاصة.

يمكنك العثور على المزيد من السِّمات في [صفحة السِّمات الإضافية](https://omarchy.org/themes/) أو حتى [صنع سِمتك الخاصة](43-making-your-own-theme.md).

### أيقونات التطبيقات

تُرسَم الأيقونات في مُشغِّل التطبيقات والرصيف بألوان سِمتك، لذا فهي تتغير معها. وهي تأتي من مجموعة أيقونات تختارها بشكل منفصل عن السِّمة ضمن _Appearance > Icons_، من معاينات لكل مجموعة، وبنفس الطريقة التي تختار بها السِّمة:

- _Papercraft_ هي الافتراضية: كل ما يأتي مُثبَّتًا، مرسوم بأسلوب واحد. التطبيقات المعروفة بشعارها، مثل Chrome أو HEY أو YouTube، تحتفظ بشكلها وتكتسب ألوان السِّمة.
- _Arcade_ ترسم التطبيقات نفسها على هيئة فن بكسل 8-bit، كما كانت ستفعل وحدة تحكّم ألعاب قديمة.
- _Original_ تُظهر كل تطبيق بالأيقونة التي أعطاها إياه صانعه.

#### تثبيت مجموعات الأيقونات وصنعها

يمكنك تثبيت مجموعة أيقونات صنعها شخص آخر باستخدام _Install > Style > Icons_ (أو `omarchy icons install <git url>`)، وإزالتها مرة أخرى ضمن _Remove > Icons_. يجلب _Update > Extra Icons_ أحدث إصدار من المجموعات التي ثبَّتها.

لصنع مجموعتك الخاصة، ضع أيقوناتك في `~/.config/omarchy/icons/<name>/`، ملفًا واحدًا لكل تطبيق، مُسمّى وفقًا لسطر `Icon=` في ملف `.desktop` الخاص بالتطبيق (إدخال المُشغِّل الخاص به):

- يُعرَض الملف الذي ينتهي بـ `.svg` كما هو.
- يُرسَم الملف الذي ينتهي بـ `.svg.tpl` بألوان السِّمة: اكتب `{{ icon_main }}` أو `{{ icon_mark }}` أو `{{ icon_paper }}` أو `{{ icon_body }}` أو `{{ icon_edge }}` أو `{{ icon_ink }}` أو `{{ icon_shadow }}` أو `{{ icon_red }}` أو `{{ icon_orange }}` حيث يوضع لون.
- أضف `preview.png` لعرض مجموعتك في المُنتقي. وبدونه، يرسم Omarchy معاينة من أيقوناتك.

المجموعة الافتراضية في `/usr/share/omarchy/icons/papercraft/` مكان جيّد للبدء منه. لتغيير أيقونة واحدة من المجموعة الافتراضية، ضع نسختك في `~/.config/omarchy/icons/papercraft/`.

### الإقلاع وتسجيل الدخول

الشاشة التي تطلب كلمة مرور القرص عند بدء تشغيل الكمبيوتر وشاشة تسجيل الدخول تتبعان السِّمة أيضًا. في كل مرة تُبدِّل فيها السِّمات، تكتسبان خلفيتها ونصّها ولون تمييزها وألوانها الحمراء، لذا لا يوجد تصميم منفصل لإلغاء القفل عليك اختياره. على أجهزة Apple Silicon Macs، تحتفظ شاشة كلمة مرور القرص بمظهر Omarchy الافتراضي مهما كانت السِّمة.

![شاشة كلمة مرور القرص في ثلاث سِمات، كل منها تحمل شعار Omarchy وحقل كلمة المرور بألوان تلك السِّمة](images/themes-login.webp)

### السِّمات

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
