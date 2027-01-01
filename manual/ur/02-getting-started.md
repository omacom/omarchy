# Omarchy انسٹال کرنا

Apple Silicon Mac پر، آپ اس کے بجائے macOS سے انسٹال کرتے ہیں، کسی ISO یا USB اسٹک کے بغیر۔ دیکھیں [Apple Silicon کے لیے Omarchy](05-mac-support.md#omarchy-for-apple-silicon)۔

دیگر supported مشینوں پر، Omarchy USB اسٹک سے انسٹال ہوتا ہے، تیز ترین جدید مشینوں پر محض چند سیکنڈ میں اور پرانے کمپیوٹر پر بھی 30 سیکنڈ سے زیادہ میں نہیں۔ انسٹالیشن ہمیشہ مکمل طور پر encrypted ہوتی ہے، اور full-disk انسٹال منتخب کردہ ڈرائیو کو صاف کر دیتا ہے، لہٰذا موجودہ ڈرائیو استعمال کرنے سے پہلے backup ضرور لے لیں!

1. اپنی مشین کے لیے [Omarchy ISO ڈاؤن لوڈ کریں](https://omarchy.org/) (نیچے دیکھیں [کون سی ISO](#which-iso))۔
2. اسے USB اسٹک پر ڈالیں۔ Windows پر [Rufus](https://rufus.ie/)، Mac پر [balenaEtcher](https://etcher.balena.io/)، یا Linux پر [caligula](https://github.com/ifd3f/caligula) استعمال کریں۔
3. اپنی UEFI سیٹنگز (وہ firmware اسکرین جسے پرانے PCs پر BIOS کہتے ہیں) میں **Secure Boot** بند کر دیں، لیکن **TPM 2.0** آن رہنے دیں۔ Omarchy Secure Boot کو support کرتا ہے، لیکن USB اسٹک خود ابھی اس کے آن ہوتے ہوئے شروع نہیں ہو سکتی، اس لیے Omarchy انسٹال ہو جانے کے بعد آپ [اسے سیٹ اپ کرتے ہیں](49-security.md#secure-boot)۔
4. اسٹک سے boot کریں۔
5. configuration کے سوالات کے جواب دیں، اور ان کی تصدیق اس طرح کریں:

   ![انسٹالر کا آپ کے جوابات کا review table، نیچے Yes اور "No, change it" کے ساتھ](images/install-config.webp)

6. اپنی انسٹالیشن کے لیے ایک ڈرائیو منتخب کریں، اور پیچھے بیٹھ کر انسٹالیشن کا شو دیکھیں۔

   ![انسٹالر یہ بتا رہا ہے کہ Omarchy 2.51 سیکنڈ میں انسٹال ہو گیا، ایک Reboot Now بٹن کے ساتھ](images/install-done.webp)

اب آپ Omarchy استعمال کرنے کے لیے تیار ہیں!

ابھی انسٹال کرنے کے لیے تیار نہیں؟ انسٹالر کی welcome اسکرین پر `Space` دبائیں اور اپنی ڈسکوں کو چھوئے بغیر مکمل Omarchy ڈیسک ٹاپ آزمائیں۔ اس سیشن کے لیے آپ کی مشین کا hardware اور drivers سیٹ اپ ہو جاتے ہیں، لہٰذا آپ Wi-Fi، آواز، themes اور apps کو اصل میں آزما سکتے ہیں۔

### کون سی ISO

تین ISOs ہیں، لہٰذا اپنی مشین کے لیے درست ایک منتخب کریں:

- PCs کے لیے **x86** جن میں Intel یا AMD پروسیسر ہو۔
- NVIDIA DGX Spark، ASUS اور Dell کے RTX Spark لیپ ٹاپس، اور Raspberry Pi 4 کے لیے **ARM**۔
- ان لیپ ٹاپس کے لیے **Snapdragon** جن میں Qualcomm Snapdragon پروسیسر ہو۔

mainland China میں، اس کے بجائے China edition کی ISOs [omarchy.cn](https://omarchy.cn/) سے ڈاؤن لوڈ کریں۔

### مکمل ڈسک یا dual boot

انسٹالر دو قسم کی انسٹالیشن پیش کرتا ہے:

- **full-disk انسٹال** پوری ڈرائیو کو اپنے قبضے میں لے لیتا ہے اور اسے صاف کر دیتا ہے۔
- **free-space انسٹال** Omarchy کو ڈرائیو کی غیر مختص جگہ میں ڈالتا ہے۔ اسی طرح آپ Windows یا کسی دوسرے OS کے ساتھ dual boot کرتے ہیں۔ آپ کو پہلے Windows میں BitLocker بند کرنا ہوگا۔ دیکھیں [dual-boot انسٹال](04-dual-boot-install.md)۔

### وائرڈ یا 2.4ghz کی بورڈ استعمال کریں!

full-disk encryption آپ کو startup پر Bluetooth کی بورڈ سے password درج نہیں کرنے دے گا، بالکل اسی طرح جیسے آپ PC پر BIOS میں داخل ہونے کے لیے Bluetooth کی بورڈ استعمال نہیں کر سکتے۔ آپ کو ایسا کی بورڈ چاہیے ہوگا جو یا تو 2.4ghz dongle استعمال کرتا ہو یا cable (جو latency کے لیے بھی ویسے بھی بہت بہتر ہے!)۔ مجھے ذاتی طور پر [Lofree Flow84](https://www.lofree.co/products/lofree-flow-the-smoothest-mechanical-keyboard) بہت پسند ہے!

### کسی دوسرے مالک کے لیے انسٹال کرنا

اگر آپ کسی اور کے لیے مشین سیٹ اپ کر رہے ہیں (خاندان کے کسی فرد، کسی نئے ملازم، کسی خریدار کے لیے)، تو آپ کو ان کی طرف سے ذاتی سوالات کے جواب نہیں دینے چاہئیں۔ انسٹالر کی بالکل پہلی اسکرین (keyboard selection) پر `Ctrl + C` دبائیں، اور Omarchy اس کے بجائے مشین کو کسی دوسرے مالک کے لیے تیار کرنے کی پیشکش کرے گا۔

system فوراً انسٹال ہو جاتا ہے، لیکن تمام ذاتی سیٹ اپ (keyboard layout، username، password) اس وقت تک مؤخر رہتا ہے جب تک مشین پہلی بار boot نہ ہو جائے۔ ڈرائیو اب بھی encrypted رہتی ہے، اور جو password نیا مالک اس پہلے boot پر منتخب کرتا ہے وہی encryption password بھی بن جاتا ہے۔

جس مشین کو آپ پہلے سے استعمال کر رہے ہیں اسے بھی reinstall کے بغیر حوالے کیا جا سکتا ہے۔ دیکھیں [کمپیوٹر ری سیٹ کرنا](49-security.md)۔

### بغیر نگرانی انسٹالیشنز

ISO مکمل طور پر خودبخود بھی انسٹال ہو سکتا ہے، بغیر کسی کی بورڈ اور بغیر کسی wizard کے، جب اس کی configuration دوسری ڈرائیو پر اسے سونپ دی جائے۔ Omarchy کو VMs اور fleet مشینوں کے لیے base image سمجھنے کا یہی طریقہ ہے۔ دیکھیں [بغیر نگرانی انسٹالیشنز](06-unattended-installs.md)۔

### Encryption

بغیر encryption کے انسٹال کرنے کا کوئی آپشن نہیں ہے۔ یہ کسی بھی ایسے کمپیوٹر کے لیے محفوظ، ذمہ دارانہ انتخاب ہے جو ممکنہ طور پر کھو سکتا ہے یا چوری ہو سکتا ہے۔ آپ نہیں چاہیں گے کہ آپ کے hardware تک رسائی رکھنے والا کوئی بھی شخص آپ کا data حاصل کر سکے!

ایسی مشین کے لیے جسے disk password لکھنے کے لیے کسی کے موجود ہوئے بغیر boot ہونا پڑے، جیسے کوئی remote مشین یا وہ مشین جو آپ نے کسی agent کے حوالے کر دی ہو، اس کے بجائے [Passwordless login](49-security.md#passwordless-login) آن کر دیں۔

### اگر آپ پھنس جائیں تو مدد

اگر آپ پھنس جائیں، تو آپ کو عموماً [community Discord](https://omarchy.org/discord) پر _#omarchy-help_ channel میں مدد کے لیے تیار کوئی نہ کوئی مل جائے گا۔
