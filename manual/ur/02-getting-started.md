# شروعات

Omarchy ایک ISO استعمال کر کے انسٹال کیا جاتا ہے۔ آپ full-disk install، جو پوری ڈرائیو کو اپنے قبضے میں لے لیتا ہے، یا free-space install، جو Omarchy کو ڈرائیو پر غیر مختص شدہ جگہ میں ڈالتا ہے، کے درمیان انتخاب کر سکتے ہیں — اسی طرح آپ Windows یا کسی دوسرے OS کے ساتھ ساتھ dual boot کرتے ہیں (دیکھیں [dual-boot install](50-dual-boot-install.md) — توجہ دیں کہ آپ کو پہلے Windows میں BitLocker بند کرنا ہوگا)۔ کسی بھی صورت میں، انسٹالیشن بطور ڈیفالٹ مکمل encryption پر ہوتی ہے، اور full-disk آپشن منتخب کردہ ڈرائیو کو صاف کر دے گا، لہٰذا کسی موجودہ ڈرائیو کو استعمال کرنے سے پہلے backup ضرور لے لیں!

Apple Silicon Mac پر، آپ اس کے بجائے macOS سے انسٹال کرتے ہیں، بغیر کسی ISO یا USB stick کے۔ دیکھیں [Apple Silicon کے لیے Omarchy](44-mac-support.md#omarchy-for-apple-silicon)۔

پہلے [Omarchy ISO ڈاؤن لوڈ کریں](https://omarchy.org/)، اسے ایک USB stick پر ڈالیں (Windows پر [Rufus](https://rufus.ie/)، Mac پر [balenaEtcher](https://etcher.balena.io/)، یا Linux پر [caligula](https://github.com/ifd3f/caligula) استعمال کریں)، اور stick سے boot کریں۔

_آپ کو BIOS میں Secure Boot اور/یا TPM بند کرنا ہوگا۔ Omarchy انسٹال کرنے کے قابل بننے کے لیے آپ کو یہ بند کرنے ہی ہوں گے۔ یہ Microsoft کی security اسکیمیں ہیں جو Windows اور Microsoft سے وابستہ Linux distributions کے لیے بنائی گئی ہیں۔_

پھر configuration کے سوالات کے جواب دیں، اور ان کی اس طرح تصدیق کریں:

 ![install-config](images/install-config.webp)

پھر اپنی انسٹالیشن کے لیے ایک ڈرائیو منتخب کریں، اور آرام سے بیٹھ کر انسٹالیشن کا شو دیکھیں۔ تیز ترین جدید مشینوں پر یہ ایک منٹ سے بھی کم میں مکمل ہو سکتا ہے، لیکن پرانے کمپیوٹر پر بھی اسے 5 منٹ سے زیادہ نہیں لگنا چاہیے۔

 ![install-done](images/install-done.webp)

اب آپ Omarchy کے لیے تیار ہیں!

### وائرڈ یا 2.4ghz keyboard استعمال کریں!

full-disk encryption آپ کو startup پر Bluetooth keyboard سے password درج نہیں کرنے دے گی۔ بالکل اسی طرح جیسے آپ PC پر BIOS میں داخل ہونے کے لیے Bluetooth keyboard استعمال نہیں کر سکتے۔ آپ کو ایسا keyboard درکار ہوگا جو یا تو 2.4ghz dongle استعمال کرتا ہو یا cable (جو ویسے بھی latency کے لیے کہیں بہتر ہے!)۔ مجھے ذاتی طور پر [Lofree Flow84](https://www.lofree.co/products/lofree-flow-the-smoothest-mechanical-keyboard) بہت پسند ہے!

### کسی دوسرے مالک کے لیے انسٹال کرنا

اگر آپ کسی اور کے لیے مشین ترتیب دے رہے ہیں — خاندان کے کسی فرد، کسی نئے ملازم، کسی خریدار کے لیے — تو آپ کو ان کی طرف سے ذاتی سوالات کے جواب نہیں دینے چاہئیں۔ installer کی بالکل پہلی اسکرین (keyboard کے انتخاب) پر `Ctrl + C` دبائیں، اور Omarchy اس کے بجائے مشین کو کسی دوسرے مالک کے لیے تیار کرنے کی پیشکش کرے گا۔ system فوراً انسٹال ہو جاتا ہے، لیکن تمام ذاتی setup — keyboard layout، username، password — اس وقت تک مؤخر کر دیا جاتا ہے جب تک مشین پہلی بار boot نہ ہو جائے۔ ڈرائیو پھر بھی بطور ڈیفالٹ encrypted رہتی ہے، اور جو password نیا مالک اس پہلے boot پر منتخب کرتا ہے وہی encryption password بھی بن جاتا ہے۔ (جس مشین کو آپ پہلے سے استعمال کر رہے ہیں اسے بھی بغیر reinstall کیے حوالے کیا جا سکتا ہے — دیکھیں [کمپیوٹر کو reset کرنا](48-security.md)۔)

### بغیر نگرانی کے انسٹالز

ISO مکمل طور پر خود بھی انسٹال ہو سکتا ہے — نہ keyboard، نہ wizard — جب اسے دوسری ڈرائیو پر اس کی configuration دے دی جائے۔ Omarchy کو VMs اور fleet مشینوں کے لیے base image کے طور پر استعمال کرنے کا یہی طریقہ ہے۔ دیکھیں [بغیر نگرانی کے انسٹالز](51-unattended-installs.md)۔

### Encryption

Omarchy ہمیشہ encryption کے ساتھ انسٹال ہوتا ہے۔ یہ ہر ایسے کمپیوٹر کے لیے محفوظ، ذمہ دارانہ انتخاب ہے جو ممکنہ طور پر گم یا چوری ہو سکتا ہے۔ آپ نہیں چاہیں گے کہ آپ کے hardware تک رسائی رکھنے والا کوئی بھی شخص آپ کے data تک پہنچ سکے!

ایسی مشین کے لیے جسے disk password لکھنے کے لیے وہاں کسی کے موجود ہوئے بغیر boot کرنا پڑے، جیسے کوئی remote مشین یا وہ جسے آپ نے کسی agent کے حوالے کر دیا ہو، اس کے بجائے [Passwordless login](48-security.md#passwordless-login) آن کر دیں۔

### زبان

Omarchy 50 زبانیں بولتا ہے — omarchy.org والا ہی مجموعہ — اور English بطور ڈیفالٹ ہے۔ تبدیل کرنے کے لیے، Omarchy menu کھولیں اور _Setup > Region > Language_ پر جائیں، یا terminal میں `omarchy language <code>` چلائیں (`omarchy language list` codes دکھاتا ہے)۔ menu، desktop، اور Omarchy کی اپنی notifications فوراً زبان بدل لیتی ہیں، اور اس کے بعد آپ جو بھی application کھولتے ہیں وہ بھی اسی کی پیروی کرتی ہے۔ جو apps پہلے سے کھلی تھیں وہ آپ کے انہیں دوبارہ شروع کرنے پر بدل جاتی ہیں۔

زبان برقرار رکھنے لیکن dates، times، numbers، money، units اور paper sizes کو کسی دوسرے خطے کے انداز میں لکھنے کے لیے (مثال کے طور پر English کے ساتھ یورپی dates اور 24-hour clock)، _Setup > Region > Formats_ کے تحت کوئی region منتخب کریں، جہاں ہر انتخاب ایک نمونہ دکھاتا ہے، یا `omarchy region formats <code>` چلائیں (`omarchy region formats list` codes دکھاتا ہے)۔ _Same as language_ زبان کے اپنے formats پر واپس لے جاتا ہے۔ زبان کی تبدیلی کی طرح، یہ اس کے بعد کھولی جانے والی apps تک پہنچتا ہے۔

Omarchy دو editions میں آتا ہے۔ China edition میں Omarchy کے China mirrors، اور mainland China میں کام کرنے والی apps مسدود apps کی جگہ پر، ان کے hotkeys کے ساتھ ہوتی ہیں؛ global edition باقی سب کچھ ہے۔ installer mainland China timezone کی بنیاد پر China edition منتخب کرتا ہے۔ تبدیل کرنے کے لیے، _Setup > Region > Edition_ کے تحت _China_ یا _Global_ منتخب کریں، یا `omarchy region set cn` یا `omarchy region set global` چلائیں۔ یہ edition کی apps اور hotkeys شامل کر دیتا ہے اور system کو فوراً اس کے mirrors سے update کر دیتا ہے؛ developer tools جیسے npm، pip اور Go آپ کے اگلے restart کے بعد اس کی پیروی کرتے ہیں۔ Apple Silicon پر، Asahi packages اب بھی GitHub سے آتے ہیں، لہٰذا وہاں update کرنے کے لیے GitHub تک رسائی ضروری ہے۔

### اگر آپ پھنس جائیں تو مدد

اگر آپ پھنس جائیں، تو آپ کو عام طور پر [کمیونٹی Discord](https://omarchy.org/discord) پر _#omarchy-help_ channel میں مدد کے لیے تیار کوئی نہ کوئی مل جائے گا۔
