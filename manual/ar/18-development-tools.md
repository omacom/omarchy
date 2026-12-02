# أدوات التطوير

## محررات بديلة

يأتي Omarchy مع Plain كمحرر افتراضي في عمليات التثبيت الجديدة ومع [Neovim](https://neovim.io/) مثبتًا مسبقًا، ولكن إذا كنت تريد شيئًا أكثر شيوعًا وألفة، فيمكنك تشغيل قائمة Omarchy (`Super + Space`) والاطلاع على الخيارات ضمن _Install > Editor_. ستجد هناك VSCode وGrok Build (المعروف سابقًا باسم Cursor) وZed وSublime Text وHelix وVim وEmacs مدرجة. وإذا لم تجد ما تبحث عنه، فاطّلع على _Install > Package_، وتحقق مما إذا كان موجودًا في حزمة Arch (وإن لم يكن كذلك، فجرّب _Install > AUR_ للتحقق من AUR).

محرر `vi` الأصلي متاح أيضًا بشكل جاهز. شغّل `vi filename` لتحرير ملف في الطرفية.

تُتاح مطابقة السمات لـ `VSCode` و`Grok Build` و`VSCodium` و`Helix`.

يمكنك تعيين المحرر الافتراضي على مستوى النظام ضمن `Setup > Defaults > Editor`.

## البيئة

يدعم Omarchy إعداد مجموعة كاملة من بيئات التطوير من خلال قسم _Install > Development_ في قائمة Omarchy (`Super + Space`). ستجد بالطبع _Ruby on Rails_، ولكن أيضًا بيئات التشغيل الرئيسية الثلاث كلها لـ JavaScript (Node.js وBun وDeno)، بالإضافة إلى أطر عمل PHP الشائعة مثل Laravel وSymfony. أوه، وهناك أيضًا Go وRust وPython وJava وElixir (مع Phoenix) و.NET وOCaml وZig وClojure وScala. إنها مجموعة واسعة جدًا!

تتم إدارة غالبية هذه البيئات بواسطة [Mise](https://mise.jdx.dev/). إنها أداة تتيح لك تثبيت وتشغيل إصدارات متعددة من لغة برمجة على الجهاز نفسه. إنها تشبه rbenv أو rvm لـ Ruby أو virtualenv لـ Python، ولكنها تعمل مع مجموعة من البيئات المختلفة.

لتثبيت Ruby، على سبيل المثال، شغّل `mise use -g ruby`، وسيؤدي ذلك إلى تثبيت Ruby وتعيينه كإعداد افتراضي عام في آن واحد. أو، إذا كان مشروعك يحتوي على ملف .ruby-version، فيمكنك ببساطة تشغيل `mise i` في جذر ذلك المشروع.

## أدوات CLI المثبتة مسبقًا

تأتي `uv` وNode.js و`playwright-cli` (ليتمكن الوكلاء من التحكم في متصفح، باستخدام Chrome المثبت) مثبتة كحزم، ويُبقيها `omarchy update` محدثة مع بقية النظام. و[Hunk](https://github.com/modem-dev/hunk) وأدوات CLI الخاصة بـ GitHub وBasecamp وCloudflare وHEY على بُعد اختيار واحد ضمن _Install > CLI_، و[وكلاء البرمجة](17-ai.md) ضمن _Install > AI > CLI_.

لا يدير mise سوى بيئات التشغيل التي تعدّها من _Install > Development_؛ ولا يثبّت Omarchy أي شيء من خلاله من تلقاء نفسه. شغّل `omarchy update` لتحديثها مع بقية Omarchy؛ أما الاختصار `mup` فيحدّث الأدوات التي يديرها mise فقط. ولإضافة أداة أخرى إلى إعدادك الخاص، استخدم `mise use -g <tool>`.

## Docker

يكاد [Docker](https://www.docker.com/) لا يحتاج إلى أي مقدمة. فهو يتيح لك تشغيل حاويات معزولة، ويقوم Omarchy بتثبيت كل ما يلزم لتشغيله بشكل جيد، بما في ذلك Docker نفسه و[Docker Compose](https://docs.docker.com/compose/).

افتراضيًا، مستخدمك *ليس* في مجموعة `docker`. فهذه المجموعة هي فعليًا root بلا كلمة مرور — أي شيء فيها يمكنه تنفيذ `docker run -v /:/host` والسيطرة على الجهاز — لذا فإن أي نص برمجي مارق واحد أو أي تبعية واحدة تعمل باسمك ستكون لولا ذلك على بُعد أمر واحد من root. لهذا السبب على سطر الأوامر تشغّل Docker باستخدام `sudo` (`sudo docker ps` و`sudo docker compose up`)، أما الأدوات الرسومية التي تتحدث إلى الخدمة الخلفية — الـ Windows VM — فتطلب إذنًا عندما تحتاج إليه. وإذا أردت استعادة راحة الإعداد بلا مجموعة وتفهم المقايضة، فعّل ذلك من **Setup > Security > Sudoless Docker** (أو شغّل `omarchy-setup-security-sudoless-docker`)، والذي يضيفك إلى مجموعة `docker` بعد تحذير؛ وبعدها يعمل `docker` العادي والاختصار `d` من دون `sudo` مرة أخرى.

يمكنك إعداد قواعد البيانات الشائعة للتطوير المحلي في Docker باستخدام _Install > Development > Docker DB_ في قائمة Omarchy.

## GitHub CLI

إن [GitHub CLI](https://cli.github.com/) هو `gh`، للتعامل مع المستودعات والمشكلات وطلبات السحب من الطرفية. يقوم _Setup > Git_ بتثبيته عندما تختار تسجيل الدخول إلى GitHub هناك: فهو يفتح صفحة الرمز الجديد في GitHub مع تعبئة اسم جهاز الكمبيوتر الخاص بك والنطاقات الصحيحة، لذا ما عليك سوى إنشاء الرمز ولصقه مرة أخرى. أو ثبّته بمفرده من _Install > CLI > GitHub_. ثم يستنسخ `gh repo clone org/repo` مستودعًا؛ شغّل `gh --help` لاستكشاف أوامره.

[Lazygit](https://github.com/jesseduffield/lazygit) مثبت مسبقًا للتعامل مع Git نفسه.
