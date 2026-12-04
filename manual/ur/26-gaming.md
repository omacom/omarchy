# گیمنگ

Omarchy صرف _pRoDUcTiVItY_ کے لیے نہیں ہے، یہ مزے کے لیے بھی ہے، اور گیمنگ سے زیادہ مزہ کس چیز میں ہے؟ Omarchy گیمنگ کے اختیارات کے ایک مکمل سوٹ کے ساتھ آتا ہے — مقامی اور ریٹرو کھیل کے لیے Steam اور RetroArch، Epic Games Launcher، Battle.net، Lutris، اور غیر Steam اسٹورز کے لیے Heroic، PC اسٹریمنگ کے لیے Moonlight، کلاؤڈ کے لیے Xbox Cloud Gaming + NVIDIA GeForce NOW، اور اس کے ساتھ ہمیشہ مقبول Minecraft۔

Valve کی [proton مطابقت کی تہہ](https://en.wikipedia.org/wiki/Proton_(software)) پر ناقابل یقین کام کی بدولت، اب Linux پر دسیوں ہزار جدید گیمز کھیلے جا سکتے ہیں۔ اوہ، اور کیا آپ جانتے تھے کہ [Steam Deck](https://store.steampowered.com/steamdeck/) دراصل Arch چلاتا ہے!

تمام گیمنگ انسٹالرز Omarchy مینیو (`Super + Space`) میں _Install > Gaming_ کے تحت موجود ہیں۔ اگر آپ کبھی کسی کو ختم کرنا چاہیں تو _Remove > Gaming_ استعمال کریں۔ Epic Games، Minecraft، NVIDIA GeForce NOW، Battle.net، Lutris اور Heroic صرف x86 مشینوں پر پیش کیے جاتے ہیں۔

جب کسی گیم پر فوکس ہوتا ہے تو ماؤس کرسر راستے سے ہٹ جاتا ہے: یہ چند سیکنڈ تک ساکن رہنے کے بعد چھپ جاتا ہے، اور جب آپ ماؤس ہلاتے ہیں تو واپس آ جاتا ہے۔ کنٹرولر سے کھیلتے وقت یہ بہت کارآمد ہے۔

## Steam

Omarchy مینیو (`Super + Space`) سے _Install > Gaming > Steam_ منتخب کر کے [Steam](https://store.steampowered.com/) انسٹال کریں۔

اسے انسٹال کرنے کے بعد، آپ `Super + Space` کے ساتھ Steam شروع کر سکیں گے۔

نوٹ کریں کہ Steam کو شروع ہونے میں 10-20 سیکنڈ لگ سکتے ہیں، اور یہ کوئی بصری اشارہ نہیں دے گا کہ یہ لوڈ ہو رہا ہے۔

 ![gaming-steam](images/gaming-steam.webp)

## Epic Games

Omarchy مینیو (`Super + Space`) سے _Install > Gaming > Epic Games_ منتخب کر کے [Epic Games Launcher](https://launcher.epicgames.com/) انسٹال کریں۔

### Fortnite

Fortnite Omarchy پر Epic کے Linux بیٹا میں چلتا ہے، Intel اور AMD PCs پر جن پر Secure Boot سیٹ اپ ہو:

1. [Secure Boot](48-security.md#secure-boot) سیٹ اپ کریں۔
2. Epic Games Launcher انسٹال کریں، سائن ان کریں، اور Fortnite انسٹال کریں۔
3. Fortnite شروع کریں اور Easy Anti-Cheat کے کسی بھی اشارے پر عمل کریں۔

ٹورنامنٹس ابھی Linux بیٹا میں دستیاب نہیں ہیں۔ [Epic کے Linux بیٹا FAQ](https://onlineservices.epicgames.com/news/eac-linux-v2-brings-fortnite-to-linux-in-beta) دیکھیں۔

## RetroArch

Omarchy مینیو (`Super + Space`) سے _Install > Gaming > RetroArch_ منتخب کر کے [RetroArch](https://www.retroarch.com/) انسٹال کریں۔ یہ libretro cores کے مکمل سیٹ کے ساتھ آتا ہے، لہٰذا تمام کلاسک سسٹمز شامل ہیں۔

RetroArch اس بہترین ریٹرو لک کے لیے خوبصورت CRT Royale شیڈر کے ساتھ مکمل طور پر پہلے سے ترتیب دیا گیا ہے۔ اس کا مینیو آپ کے موجودہ تھیم کے رنگوں میں بنایا گیا ایک نیون گرڈ پر پکسل آرٹ غروب آفتاب ہے، اور جب آپ اپنی ROMs اسکین کر لیں تو ہر گیم کے ساتھ اس کا باکس آرٹ بھی موجود ہوتا ہے۔ تھیمز تبدیل کریں اور اگلی بار جب آپ RetroArch شروع کریں گے تو مینیو بھی اس کے ساتھ بدل جائے گا۔

شروع کرنے کے لیے:

1. اپنی BIOS فائلیں `~/Games/bios` میں اور اپنی ROMs `~/Games/roms` میں رکھیں۔
2. `Super + Space` کے ساتھ RetroArch شروع کریں اور `retro` لکھیں۔
3. `~/Games/roms` ڈائرکٹری اسکین کریں اور آپ کھیلنے کے لیے تیار ہیں۔

آپ _Install > Gaming > RetroArch Game Launcher_ کے ساتھ کسی پسندیدہ گیم کو ایپ لانچر میں اس کی اپنی انٹری بھی دے سکتے ہیں، جو آپ کو ایک core اور ایک ROM منتخب کرنے دیتا ہے، اور `Super + Space` سے سیدھا گیم میں لے جاتا ہے۔

 ![gaming-retroarch](images/gaming-retroarch.webp)

## Xbox Cloud Gaming

Omarchy مینیو (`Super + Space`) سے _Install > Gaming > Xbox Cloud Gaming_ منتخب کر کے Xbox Cloud Gaming ویب ایپ انسٹال کریں۔ یہ سروس کے لیے "بس" ایک ویب ایپ ہے، لیکن یہ تیزی سے شروع ہوتی ہے اور 1080p پر بہت اچھی چلتی ہے۔

جہاں یہ سروس دستیاب ہے، وہاں Fortnite ایک Microsoft اکاؤنٹ کے ساتھ مفت اسٹریم ہوتا ہے، اور کلاؤڈ پلے والے Game Pass پلانز باقی کیٹلاگ کو کھول دیتے ہیں۔

 ![gaming-xbox-cloud](images/gaming-xbox-cloud.webp)

## NVIDIA GeForce Now

Omarchy مینیو (`Super + Space`) سے _Install > Gaming > NVIDIA GeForce NOW_ منتخب کر کے کلاؤڈ گیمنگ سروس [NVIDIA GeForce NOW](https://www.nvidia.com/en-us/geforce-now/) انسٹال کریں۔ ان ٹائٹلز کو کھیلنے کا ایک اور بہترین طریقہ جو Linux پر مقامی طور پر دستیاب نہیں ہیں۔

 ![gaming-geforce-now](images/gaming-geforce-now.webp)

## Minecraft

Omarchy مینیو (`Super + Space`) سے _Install > Gaming > Minecraft_ منتخب کر کے Minecraft انسٹال کریں۔

Steam کی طرح، نوٹ کریں کہ لاگ ان کرنے یا شروع ہونے کے بعد اگلی اسکرین آنے میں کچھ وقت لگ سکتا ہے، اور انتظار کے دوران آپ کو کوئی اشارہ نہیں ملے گا۔

 ![gaming-minecraft](images/gaming-minecraft.webp)

## Xbox Controllers

Xbox کنٹرولرز بس کام کرتے ہیں۔ ایک کو USB کیبل سے لگائیں، یا اسے Bluetooth (`Super + Ctrl + B`) کے ذریعے جوڑیں۔

اگر کوئی وائرلیس کنٹرولر جوڑنے کے بعد چمکتا رہتا ہے تو، اگر موجود ہو تو Omarchy مینیو (`Super + Space`) سے _Install > Gaming > Xbox Controllers_ چلائیں، پھر کنٹرولر کو بھول جائیں اور اسے دوبارہ جوڑیں۔ دیگر Bluetooth آلات کو بھی دوبارہ جوڑنے کی ضرورت پڑ سکتی ہے۔

اگر آپ نے کوئی دوسرا kernel انسٹال کیا ہے یا Omarchy کے kernel کو اپ ڈیٹس سے روک رکھا ہے تو، _Install > Gaming > Xbox Controllers_ Secure Boot بند ہونے کے ساتھ استعمال کے لیے Bluetooth سپورٹ شامل کرتا ہے۔ دستخط شدہ ڈرائیور پر منتقل ہونے کے لیے، صرف Omarchy کے kernel پر واپس جائیں، اسے اپ ڈیٹ ہونے دیں، پھر `omarchy install gaming xbox-controllers` چلائیں۔

## Moonlight (PC سے گیم اسٹریمنگ)

Omarchy مینیو (`Super + Space`) سے _Install > Gaming > Moonlight_ منتخب کر کے [Moonlight client](https://github.com/moonlight-stream/moonlight-qt) انسٹال کریں، اور آپ [Sunshine](https://app.lizardbyte.dev/Sunshine/) چلانے والے Windows PC سے گیمز اسٹریم کر سکتے ہیں۔

اگر دونوں مشینیں وائرڈ ہوں تو اسٹریم مقامی جیسی محسوس ہوتی ہے۔ مقامی ریزولوشن، 120Hz، اور زیادہ سے زیادہ بٹ ریٹ سیٹ کریں، اور آپ اپنے Omarchy ڈیسک ٹاپ سے Valorant یا Call of Duty جیسی صرف Windows گیمز کھیل سکتے ہیں۔

آپ `omarchy install service sunshine` چلا کر ایک Omarchy مشین کو میزبان میں بھی تبدیل کر سکتے ہیں، جو Sunshine انسٹال کرتا ہے اور آپ کے LAN اور Tailscale کے لیے Moonlight اسٹریمنگ پورٹس کھول دیتا ہے۔

## Battle.net

Omarchy مینیو (`Super + Space`) سے _Install > Gaming > Battle.net_ منتخب کر کے [Battle.net](https://eu.shop.battle.net/en-us) انسٹال کریں۔ یہ آپ کو Diablo، Starcraft، اور World of Warcraft جیسے ٹائٹلز GE-Proton کے تحت چلنے والی اسٹینڈ الون انسٹال کے طور پر دیتا ہے — Steam، Lutris، یا Heroic کی کوئی ضرورت نہیں۔

 ![gaming-starcraft](images/gaming-starcraft.webp)

## Lutris (Windows گیمز)

Omarchy مینیو (`Super + Space`) سے _Install > Gaming > Lutris_ منتخب کر کے [Lutris](https://lutris.net/) انسٹال کریں۔ Lutris EA اور Ubisoft Connect جیسے اسٹورز سے Windows گیمز کھیلنے کا طریقہ ہے جن کا اوپر اپنا انسٹالر نہیں ہے۔

انسٹالیشن تھوڑی سی بے ڈھنگی ہے اور بعض اوقات ایسا لگتا ہے جیسے کچھ ہو ہی نہیں رہا — بس صبر کریں، یہ پس منظر میں کام کر رہا ہے۔

## Heroic Launcher

Omarchy مینیو (`Super + Space`) سے _Install > Gaming > Heroic Launcher_ منتخب کر کے [Heroic Launcher](https://heroicgameslauncher.com/) انسٹال کریں۔ Heroic GOG اور Amazon Prime Gaming کی گیمز کے لیے ایک اوپن سورس لانچر ہے، اور یہ آپ کی Epic Games لائبریری بھی چلا سکتا ہے۔

Lutris کی طرح، گیمز انسٹال کرتے وقت یہ سست اور بے ڈھنگا محسوس ہو سکتا ہے۔ اسے وقت دیں۔
