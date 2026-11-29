# أدوات التطوير

## محررات بديلة

تأتي Omarchy مع Plain كمحرر افتراضي في عمليات التثبيت الجديدة و[Neovim](https://neovim.io/) مثبتًا مسبقًا، ولكن إذا كنت تريد شيئًا أكثر انتشارًا وألفة، فيمكنك تشغيل قائمة Omarchy (`Super + Space`) والاطلاع على الخيارات ضمن _Install > Editor_. ستجد هناك VSCode وCursor وZed وSublime Text وHelix وVim وEmacs مدرجة. إذا لم تجد ما تبحث عنه، فتحقق من _Install > Package_، وانظر ما إذا كان موجودًا في إحدى حزم Arch (وإذا لم يكن كذلك، فجرّب _Install > AUR_ للتحقق من AUR).

المحرر الأصلي `vi` متاح أيضًا مباشرة. شغّل `vi filename` لتحرير ملف في الطرفية.

تُتاح مطابقة السمة لـ `VSCode` و`Cursor` و`VSCodium` و`Helix`.

يمكنك تعيين المحرر الافتراضي على مستوى النظام ضمن `Setup > Defaults > Editor`.

## البيئة

تدعم Omarchy إعداد مجموعة كبيرة كاملة من بيئات التطوير من خلال قسم _Install > Development_ في قائمة Omarchy (`Super + Space`). ستجد بالطبع _Ruby on Rails_، ولكن أيضًا بيئات التشغيل الرئيسية الثلاث كلها لـ JavaScript (Node.js وBun وDeno)، بالإضافة إلى أطر عمل PHP الشهيرة مثل Laravel وSymfony. أوه، وهناك أيضًا Go وRust وPython وJava وElixir (مع Phoenix) و.NET وOCaml وZig وClojure وScala. إنه اختيار واسع جدًا!

تُدار غالبية هذه البيئات بواسطة [Mise](https://mise.jdx.dev/). إنها أداة تتيح لك تثبيت وتشغيل إصدارات متعددة من لغة برمجة على الجهاز نفسه. إنها مثل rbenv أو rvm لـ Ruby أو virtualenv لـ Python، ولكنها تعمل مع مجموعة من البيئات المختلفة.

لتثبيت Ruby، على سبيل المثال، عليك تشغيل `mise use -g ruby`، وهو ما سيثبّت Ruby ويعيّنه كافتراضي عام في الوقت نفسه. أو، إذا كان مشروعك يحتوي على ملف .ruby-version، فيمكنك ببساطة تشغيل `mise i` في جذر ذلك المشروع.

## أدوات CLI المثبتة مسبقًا

تأتي `uv` وNode.js و`playwright-cli` (ليقود الوكلاء متصفحًا، باستخدام Chrome المثبت) مثبتة كحزم، ويبقيها `omarchy update` محدثة مع بقية النظام. و[Hunk](https://github.com/modem-dev/hunk) وأدوات CLI الخاصة بـ GitHub وBasecamp وCloudflare وHEY على بعد اختيار واحد ضمن _Install > CLI_، و[وكلاء البرمجة](17-ai.md) ضمن _Install > AI > CLI_.

يدير mise فقط بيئات التشغيل التي تعدّها من _Install > Development_؛ ولا تثبّت Omarchy أي شيء من خلاله من تلقاء نفسها. شغّل `omarchy update` لتحديثها مع بقية Omarchy؛ ويحدّث الاسم المستعار `mup` الأدوات التي يديرها mise فقط. لإضافة أداة أخرى إلى إعداداتك الخاصة، استخدم `mise use -g <tool>`.

## Docker

يكاد [Docker](https://www.docker.com/) لا يحتاج إلى أي تعريف. فهو يتيح لك تشغيل حاويات معزولة، وتثبّت Omarchy كل ما يلزم لتشغيله بشكل جيد، بما في ذلك Docker نفسه و[Docker Compose](https://docs.docker.com/compose/).

افتراضيًا، *لا* ينتمي المستخدم الخاص بك إلى مجموعة `docker`. فتلك المجموعة هي فعليًا صلاحية root دون كلمة مرور — يمكن لأي شيء فيها تشغيل `docker run -v /:/host` والاستيلاء على الجهاز — لذا فإن أي سكربت أو تبعية مارقة تعمل باسمك ستكون بخلاف ذلك على بعد أمر واحد من root. لذلك على سطر الأوامر تشغّل Docker باستخدام `sudo` (`sudo docker ps`، `sudo docker compose up`)، وتطلب الأدوات الرسومية التي تتحدث إلى الخدمة الخلفية — جهاز Windows VM — التفويض عندما تحتاج إليه. إذا كنت تريد استعادة راحة إعداد بلا مجموعة وتفهم المقايضة، ففعّلها من **Setup > Security > Sudoless Docker** (أو شغّل `omarchy-setup-security-sudoless-docker`)، وهو ما يضيفك إلى مجموعة `docker` بعد تحذير؛ عندها ستعمل `docker` العادية والاسم المستعار `d` دون `sudo` مرة أخرى.

يمكنك إعداد قواعد البيانات الشائعة للتطوير المحلي في Docker باستخدام _Install > Development > Docker DB_ في قائمة Omarchy.

## GitHub CLI

[GitHub CLI](https://cli.github.com/) هو `gh`، للعمل مع المستودعات والمشكلات وطلبات السحب من الطرفية. يثبّته _Setup > Git_ عندما تختار تسجيل الدخول إلى GitHub هناك: فهو يفتح صفحة الرمز المميز الجديدة في GitHub مع تعبئة اسم جهاز الكمبيوتر الخاص بك والنطاقات الصحيحة، لذا لن تحتاج إلا إلى إنشاء الرمز المميز ولصقه مرة أخرى. أو ثبّته منفردًا من _Install > CLI > GitHub_. بعد ذلك يستنسخ `gh repo clone org/repo` مستودعًا؛ شغّل `gh --help` لاستكشاف أوامره.

[Lazygit](https://github.com/jesseduffield/lazygit) مثبت مسبقًا للعمل مع Git نفسه.
