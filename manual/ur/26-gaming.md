# گیمنگ

Omarchy صرف _pRoDUcTiVItY_ کے لیے نہیں ہے، یہ مزے کے لیے بھی ہے، اور گیمنگ سے زیادہ مزہ کس چیز میں ہے؟ Omarchy گیمنگ کے اختیارات کے ایک پورے سوٹ کے ساتھ آتا ہے — نیٹیو اور ریٹرو پلے کے لیے Steam اور RetroArch، نان-Steam اسٹورز کے لیے Epic Games Launcher، Battle.net، Lutris اور Heroic، PC اسٹریمنگ کے لیے Moonlight، کلاؤڈ کے لیے Xbox Cloud Gaming + NVIDIA GeForce NOW، اور اس کے ساتھ ہمیشہ مقبول Minecraft۔

Valve کی [proton compatibility layer](https://en.wikipedia.org/wiki/Proton_(software)) پر ناقابلِ یقین محنت کی بدولت، اب Linux پر دسیوں ہزار جدید گیمز کھیلے جا سکتے ہیں۔ اوہ، اور کیا آپ جانتے تھے کہ [Steam Deck](https://store.steampowered.com/steamdeck/) دراصل Arch چلاتا ہے!

تمام گیمنگ انسٹالرز Omarchy مینو (`Super + Space`) میں _Install > Gaming_ کے تحت موجود ہیں۔ اگر آپ کبھی کسی کو ختم کرنا چاہیں تو _Remove > Gaming_ استعمال کریں۔ Epic Games، Minecraft، NVIDIA GeForce NOW، Battle.net، Lutris اور Heroic صرف x86 مشینوں پر پیش کیے جاتے ہیں۔

جب کوئی گیم فوکس میں ہو تو ماؤس کرسر راستے سے ہٹ جاتا ہے: یہ چند سیکنڈز تک ساکن رہنے کے بعد چھپ جاتا ہے، اور جب آپ ماؤس ہلاتے ہیں تو واپس آ جاتا ہے۔ یہ اس وقت کارآمد ہے جب آپ کنٹرولر سے کھیلتے ہیں۔

## Steam

Omarchy مینو (`Super + Space`) سے _Install > Gaming > Steam_ منتخب کر کے [Steam](https://store.steampowered.com/) انسٹال کریں۔

اسے انسٹال کرنے کے بعد، آپ `Super + Space` سے Steam لانچ کر سکیں گے۔

نوٹ کریں کہ Steam کو شروع ہونے میں 10-20 سیکنڈ لگ سکتے ہیں، اور یہ کوئی بصری اشارہ نہیں دے گا کہ یہ لوڈ ہو رہا ہے۔

 ![gaming-steam](images/gaming-steam.webp)

## Epic Games

Omarchy مینو (`Super + Space`) سے _Install > Gaming > Epic Games_ منتخب کر کے [Epic Games Launcher](https://launcher.epicgames.com/) انسٹال کریں۔

### Fortnite

Fortnite، Omarchy پر Epic کے Linux بیٹا میں، Secure Boot سیٹ اپ کیے ہوئے Intel اور AMD PCs پر چلتا ہے:

1. [Secure Boot](48-security.md#secure-boot) سیٹ اپ کریں۔
2. Epic Games Launcher انسٹال کریں، سائن ان کریں، اور Fortnite انسٹال کریں۔
3. Fortnite شروع کریں اور Easy Anti-Cheat کے کسی بھی اشارے پر عمل کریں۔

ٹورنامنٹس ابھی Linux بیٹا میں دستیاب نہیں ہیں۔ [Epic کے Linux بیٹا FAQ](https://onlineservices.epicgames.com/news/eac-linux-v2-brings-fortnite-to-linux-in-beta) دیکھیں۔

## RetroArch

Omarchy مینو (`Super + Space`) سے _Install > Gaming > RetroArch_ منتخب کر کے [RetroArch](https://www.retroarch.com/) انسٹال کریں۔ یہ libretro cores کے مکمل سیٹ کے ساتھ آتا ہے، اس لیے تمام کلاسک سسٹمز شامل ہیں۔

RetroArch اس کامل ریٹرو لک کے لیے خوبصورت CRT Royale شیڈر کے ساتھ مکمل طور پر پہلے سے ترتیب دیا گیا ہے۔ اس کا مینو نیون گرڈ پر ایک pixel-art غروبِ آفتاب ہے، جو آپ کی موجودہ تھیم کے رنگوں میں بنایا گیا ہے، اور جب آپ اپنے ROMs اسکین کر لیتے ہیں تو ہر گیم کے ساتھ اس کا باکس آرٹ ہوتا ہے۔ تھیمز بدلیں اور اگلی بار جب آپ RetroArch شروع کریں گے تو مینو اس کے مطابق ہو جائے گا۔

شروع کرنے کے لیے:

1. اپنی BIOS فائلیں `~/Games/bios` میں اور اپنے ROMs `~/Games/roms` میں ڈالیں۔
2. `Super + Space` دبا کر اور `retro` ٹائپ کر کے RetroArch لانچ کریں۔
3. `~/Games/roms` ڈائرکٹری اسکین کریں اور آپ کھیلنے کے لیے تیار ہیں۔

آپ _Install > Gaming > RetroArch Game Launcher_ کے ساتھ کسی پسندیدہ گیم کو ایپ لانچر میں اس کی اپنی انٹری بھی دے سکتے ہیں، جو آپ کو ایک کور اور ایک ROM منتخب کرنے اور `Super + Space` سے سیدھا گیم میں جانے دیتا ہے۔

 ![gaming-retroarch](images/gaming-retroarch.webp)

## Xbox Cloud Gaming

Omarchy مینو (`Super + Space`) سے _Install > Gaming > Xbox Cloud Gaming_ منتخب کر کے Xbox Cloud Gaming ویب ایپ انسٹال کریں۔ یہ سروس کے لیے "بس" ایک ویب ایپ ہے، لیکن یہ تیزی سے شروع ہوتی ہے اور 1080p پر بہترین چلتی ہے۔

جہاں سروس دستیاب ہے، وہاں Fortnite ایک Microsoft اکاؤنٹ کے ساتھ مفت اسٹریم ہوتی ہے، اور کلاؤڈ پلے والے Game Pass پلانز باقی کیٹلاگ کھول دیتے ہیں۔

 ![gaming-xbox-cloud](images/gaming-xbox-cloud.webp)

## NVIDIA GeForce Now

Omarchy مینو (`Super + Space`) سے _Install > Gaming > NVIDIA GeForce NOW_ منتخب کر کے کلاؤڈ گیمنگ سروس [NVIDIA GeForce NOW](https://www.nvidia.com/en-us/geforce-now/) انسٹال کریں۔ یہ ان ٹائٹلز کو کھیلنے کا ایک اور بہترین طریقہ ہے جو Linux پر نیٹیو طور پر دستیاب نہیں ہیں۔

 ![gaming-geforce-now](images/gaming-geforce-now.webp)

## Minecraft

Omarchy مینو (`Super + Space`) سے _Install > Gaming > Minecraft_ منتخب کر کے Minecraft انسٹال کریں۔

Steam کی طرح، نوٹ کریں کہ لاگ ان کرنے یا شروع کرنے کے بعد اگلی اسکرین ظاہر ہونے میں کچھ وقت لگ سکتا ہے، اور انتظار کے دوران آپ کو کوئی اشارہ نہیں ملے گا۔

 ![gaming-minecraft](images/gaming-minecraft.webp)

## Xbox Controllers

Xbox کنٹرولرز بس کام کرتے ہیں۔ ایک کو USB کیبل سے لگائیں، یا اسے Bluetooth (`Super + Ctrl + B`) پر پیئر کریں۔

اگر پیئر کرنے کے بعد وائرلیس کنٹرولر جھپکتا رہے تو، اگر موجود ہو تو Omarchy مینو (`Super + Space`) سے _Install > Gaming > Xbox Controllers_ چلائیں، پھر کنٹرولر کو بھول جائیں اور اسے دوبارہ پیئر کریں۔ دیگر Bluetooth ڈیوائسز کو بھی دوبارہ پیئر کرنے کی ضرورت پڑ سکتی ہے۔

اگر آپ نے کوئی دوسرا کرنل انسٹال کیا ہے یا Omarchy کے کرنل کو اپڈیٹس سے روک رکھا ہے تو، _Install > Gaming > Xbox Controllers_، Secure Boot بند ہونے کے ساتھ استعمال کے لیے Bluetooth سپورٹ شامل کرتا ہے۔ دستخط شدہ ڈرائیور پر سوئچ کرنے کے لیے، صرف Omarchy کے کرنل پر واپس جائیں، اسے اپڈیٹ ہونے دیں، پھر `omarchy install gaming xbox-controllers` چلائیں۔

## Gaming Tools

Omarchy مینو (`Super + Space`) سے _Install > Gaming > Gaming Tools_ منتخب کر کے MangoHud، Gamescope اور GameMode ایک ساتھ انسٹال کریں۔ انہیں Steam یا کسی دوسرے لانچر میں گیم کے لانچ اختیارات سے استعمال کریں: `MANGOHUD=1 %command%` FPS اور فریم ٹائمز کے ساتھ ایک اوورلے دکھاتا ہے، `gamemoderun %command%` گیم کو CPU ترجیح دیتا ہے، اور `gamescope -f -- %command%` اسے اس کے اپنے micro-compositor میں چلاتا ہے۔ انسٹال کرنے کے بعد لاگ آؤٹ کر کے دوبارہ لاگ ان کریں تاکہ GameMode اپنی ترجیحی بڑھوتری لاگو کر سکے۔

## Moonlight (PC سے گیم اسٹریمنگ)

Omarchy مینو (`Super + Space`) سے _Install > Gaming > Moonlight_ منتخب کر کے [Moonlight client](https://github.com/moonlight-stream/moonlight-qt) انسٹال کریں، اور آپ [Sunshine](https://app.lizardbyte.dev/Sunshine/) چلانے والے Windows PC سے گیمز اسٹریم کر سکتے ہیں۔

اگر دونوں مشینیں وائرڈ ہیں تو اسٹریم مقامی جیسی محسوس ہوتی ہے۔ نیٹیو ریزولوشن، 120Hz اور زیادہ سے زیادہ بٹریٹ سیٹ کریں، اور آپ اپنے Omarchy ڈیسک ٹاپ سے Valorant یا Call of Duty جیسی صرف Windows والی گیمز کھیل سکتے ہیں۔

آپ `omarchy install service sunshine` چلا کر ایک Omarchy مشین کو ہوسٹ میں بھی بدل سکتے ہیں، جو Sunshine انسٹال کرتا ہے اور آپ کے LAN اور Tailscale کے لیے Moonlight اسٹریمنگ پورٹس کھولتا ہے۔

## Battle.net

Omarchy مینو (`Super + Space`) سے _Install > Gaming > Battle.net_ منتخب کر کے [Battle.net](https://eu.shop.battle.net/en-us) انسٹال کریں۔ یہ آپ کو Diablo، Starcraft اور World of Warcraft جیسے ٹائٹلز GE-Proton کے تحت چلنے والی ایک اسٹینڈ الون انسٹال کے طور پر دیتا ہے — کسی Steam، Lutris یا Heroic کی ضرورت نہیں۔

 ![gaming-starcraft](images/gaming-starcraft.webp)

## Lutris (Windows گیمز)

Omarchy مینو (`Super + Space`) سے _Install > Gaming > Lutris_ منتخب کر کے [Lutris](https://lutris.net/) انسٹال کریں۔ Lutris، EA اور Ubisoft Connect جیسے اسٹورز سے Windows گیمز کھیلنے کا طریقہ ہے جن کا اوپر اپنا انسٹالر نہیں ہے۔

انسٹالیشن تھوڑی خراب چلتی ہے اور کبھی کبھی لگتا ہے جیسے کچھ ہو ہی نہیں رہا — بس صبر کریں، یہ پس منظر میں کام کر رہا ہے۔

## Heroic Launcher

Omarchy مینو (`Super + Space`) سے _Install > Gaming > Heroic Launcher_ منتخب کر کے [Heroic Launcher](https://heroicgameslauncher.com/) انسٹال کریں۔ Heroic، GOG اور Amazon Prime Gaming کی گیمز کے لیے ایک اوپن سورس لانچر ہے، اور یہ آپ کی Epic Games لائبریری بھی چلا سکتا ہے۔

Lutris کی طرح، گیمز انسٹال کرتے وقت یہ سست اور خراب محسوس ہو سکتا ہے۔ اسے وقت دیں۔
