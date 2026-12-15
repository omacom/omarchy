# تطبيقات الويب

تطبيق الويب هو موقع إلكتروني في نافذته الخاصة بدون إطار، وله مدخله الخاص في قائمة Omarchy وشبكة التطبيقات، وإذا أردت، مفتاح اختصار خاص به. يبدو كتطبيق، لكن تحته متصفحك. يأتي Omarchy مع مجموعة منها، ويمكنك إضافة أي موقع.

## إضافة تطبيقاتك الخاصة

أضف تطبيق ويب باستخدام _Install > Web App_ في قائمة Omarchy (`Super + Space`). سيطلب منك اسم التطبيق، وعنوان URL الخاص بالتطبيق، وعنوان URL للأيقونة، إذا لم يستطع جلب الأيقونة من الموقع نفسه. يمكنك الحصول على أيقونات PNG رائعة للعديد من تطبيقات الويب الشهيرة على [Dashboard Icons](https://dashboardicons.com).

سيصبح بعد ذلك متاحًا عبر قائمة Omarchy (`Super + Space`). لمنحه مفتاح اختصار، أو تغيير أحد المفاتيح الموجودة، انتقل إلى _Setup > Keyboard > Keybindings_.

إذا أردت إزالة تطبيق ويب، فما عليك سوى الانتقال إلى _Remove > Web App_ في قائمة Omarchy.

أمران يجب أن تعرفهما:

- من الأفضل تسجيل الدخول إلى جميع حساباتك باستخدام متصفح عادي قبل استخدام تطبيقات الويب. فالنافذة بدون إطار لا تعمل جيدًا مع 1Password، لذا من الأسهل أن تكون مسجل الدخول مسبقًا.
- عندما تكون داخل تطبيق ويب، يمكنك نسخ عنوان URL الحالي إلى الحافظة باستخدام `Alt + Shift + L`.

## تطبيقات الويب المثبتة افتراضيًا

| تطبيق الويب | مفتاح الاختصار | ما هو |
| --- | --- | --- |
| [HEY](https://www.hey.com/) Email | `Super + Shift + E` (`Super + Shift + Alt + E` لرسالة بريد إلكتروني جديدة) | خدمة بريد إلكتروني بديل رائع لمن سئموا Gmail أو Outlook أو Apple Mail. من صنع [37signals](https://37signals.com/)، حيث نشأ Omarchy |
| HEY Calendar | `Super + Shift + C` | التقويم الذي يأتي مع HEY |
| [Basecamp](https://basecamp.com/) | قائمة Omarchy | خدمة إدارة مشاريع تساعد الفرق الصغيرة على التحرك بسرعة أكبر، مع كل شيء في مكان واحد بدلًا من خليط مشتت من Trello وSlack وAsana وNotion أو أيًا كان. من صنع 37signals أيضًا |
| [ChatGPT](https://chatgpt.com) | `Super + Shift + A` | روبوت الدردشة بالذكاء الاصطناعي الأكثر شعبية في العالم |
| [Grok](https://grok.com) | `Super + Shift + Alt + A` | روبوت الدردشة من xAI |
| [WhatsApp](https://www.whatsapp.com/) | `Super + Shift + Alt + G` | إحدى أشهر خدمات المراسلة في العالم. تفتح مع إضافة WhatsApp Slim الخاصة بـ Omarchy، التي تجعلها تتبع سمتك وتطوي قائمة الدردشات عندما تكون النافذة ضيقة |
| Google Messages | `Super + Shift + Ctrl + G` | |
| Google Photos | `Super + Shift + P` | |
| Google Maps | `Super + Shift + S` | |
| Google Contacts | قائمة Omarchy | |
| X | `Super + Shift + X` (`Super + Shift + Alt + X` لمنشور جديد) | المكان الذي تظهر فيه الأخبار أولًا |
| [YouTube](https://youtube.com/) | `Super + Shift + Y` | منصة الفيديو الأكثر شعبية في العالم |
| [Netflix](https://www.netflix.com/) | قائمة Omarchy | مضمّنة في عمليات التثبيت الجديدة |
| [Zoom](https://zoom.us/) | قائمة Omarchy | نظام محادثات الفيديو الأكثر شعبية المستخدم في الولايات المتحدة. يغلّف Omarchy عميل الويب الخاص بـ Zoom، وتفتح روابط اجتماعات Zoom مباشرة فيه. يمكن عقد اجتماعات لمدة 40 دقيقة دون حساب مدفوع |
| [Discord](https://discord.com/) | قائمة Omarchy | حيث تتجمع معظم مجتمعات الألعاب والمصادر المفتوحة، بما في ذلك [مجتمع Omarchy الخاص](https://discord.gg/tXFUdasqhY) |

[Spotify](22-commercial-apps-services.md#spotify) هو تطبيق ويب أيضًا، على `Super + Shift + M`. تستبدل نسخة الصين بالخدمات التي لا تعمل في بر الصين الرئيسي خدمات محلية؛ راجع [تشغيل التطبيقات](10-hotkeys.md#launching-apps).

## تطبيقات Microsoft

اختر _Install > Service > Microsoft_ لإضافة Outlook وWord وExcel وPowerPoint وTeams وOneDrive كتطبيقات ويب. لكل تطبيق مشغّله الخاص ويفتح مباشرة، باستخدام عناوين URL التجارية لـ Microsoft 365 وملف متصفحك الحالي. تفتح في نفس النوافذ بدون إطار مثل تطبيقات ويب Omarchy الأخرى؛ ولا تثبّت عميل Teams for Linux المنفصل.

أزل الحزمة باستخدام _Remove > Services > Microsoft_، أو أزل تطبيقات فردية باستخدام _Remove > Web App_. يمكنك أيضًا تثبيت التطبيقات التي تريدها فقط عبر _Install > Web App_.

### سحابات Microsoft الأخرى وملفات العمل

للحصول على سحابة حكومية أو سيادية، حرّر عنوان URL على سطر `Exec=` في المشغّل ذي الصلة تحت `~/.local/share/applications/`، مثل `Microsoft Teams.desktop`، باستخدام عنوان URL الذي توفره مؤسستك. اكتب أي `%` حرفي في ذلك السطر على شكل `%%`. تسري التغييرات عند التشغيل التالي. تشغيل مثبّت الحزمة مرة أخرى يستبدل مشغّلاتها بعناوين URL الافتراضية.

لإبقاء تسجيلات دخول العمل منفصلة، أضف دليل بيانات متصفح إلى سطر `Exec=` في كل مشغّل:

```ini
Exec=omarchy-launch-webapp "https://teams.cloud.microsoft/" --user-data-dir=/absolute/path/to/work-browser-profile
```

استبدل الدليل المثال بمسار مطلق من اختيارك واستخدم نفس المسار للمشغّلات الستة كلها لمشاركة تسجيلات دخول العمل بينها. تستخدم تطبيقات الويب المتصفح المدعوم الذي اختاره Omarchy، وتعود إلى Chrome، ثم Chromium، عندما يكون المتصفح الافتراضي غير مدعوم.
