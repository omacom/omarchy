# گیمنگ

Omarchy صرف _pRoDUcTiVItY_ کے لیے نہیں ہے، یہ مزے کے لیے بھی ہے، اور گیمنگ سے بڑھ کر مزہ کیا ہو سکتا ہے؟ Omarchy گیمنگ کے اختیارات کے پورے مجموعے کے ساتھ آتا ہے — مقامی اور ریٹرو کھیل کے لیے Steam اور RetroArch، Epic Games Launcher، Battle.net، Lutris، اور Heroic غیر Steam اسٹورز کے لیے، PC اسٹریمنگ کے لیے Moonlight، کلاؤڈ کے لیے Xbox Cloud Gaming + NVIDIA GeForce NOW، اور اس کے علاوہ ہمیشہ مقبول Minecraft۔

Valve کی [proton مطابقت والی تہہ](https://en.wikipedia.org/wiki/Proton_(software)) پر ناقابل یقین محنت کی بدولت، اب Linux پر دسیوں ہزار جدید گیمز کھیلے جا سکتے ہیں۔ اوہ، اور کیا آپ جانتے تھے کہ [Steam Deck](https://store.steampowered.com/steamdeck/) دراصل Arch چلاتا ہے!

تمام گیمنگ انسٹالرز Omarchy مینو (`Super + Space`) میں _Install > Gaming_ کے تحت موجود ہیں۔ اگر آپ کبھی کسی کو ختم کرنا چاہیں تو _Remove > Gaming_ استعمال کریں۔ Epic Games، Minecraft، NVIDIA GeForce NOW، Battle.net، Lutris، اور Heroic صرف x86 مشینوں پر پیش کیے جاتے ہیں۔

جب کوئی گیم فوکس میں ہوتی ہے تو mouse cursor راستے سے ہٹ جاتا ہے: یہ چند سیکنڈ تک ساکن رہنے کے بعد چھپ جاتا ہے، اور جب آپ mouse حرکت دیتے ہیں تو واپس آ جاتا ہے۔ یہ اس وقت کارآمد ہے جب آپ controller کے ساتھ کھیلتے ہیں۔

## Steam

Omarchy مینو (`Super + Space`) سے _Install > Gaming > Steam_ منتخب کر کے [Steam](https://store.steampowered.com/) انسٹال کریں۔

اسے انسٹال کرنے کے بعد، آپ `Super + Space` کے ساتھ Steam شروع کر سکیں گے۔

نوٹ کریں کہ Steam کو شروع ہونے میں 10-20 سیکنڈ لگ سکتے ہیں، اور یہ کوئی بصری اشارہ نہیں دے گا کہ یہ لوڈ ہو رہا ہے۔

 ![gaming-steam](images/gaming-steam.webp)

## Epic Games

Omarchy مینو (`Super + Space`) سے _Install > Gaming > Epic Games_ منتخب کر کے [Epic Games Launcher](https://launcher.epicgames.com/) انسٹال کریں۔ یہ Epic کا اپنا مقامی Linux لانچر ہے، ابھی preview میں ہے، اور پہلی بار جب کسی Windows گیم کو اس کی ضرورت پڑتی ہے تو یہ خود ہی Proton ترتیب دیتا ہے۔ وہ گیمز جو anti-cheat پر انحصار کرتی ہیں، جیسے Fortnite، ابھی Linux پر نہیں چلتیں۔

## RetroArch

Omarchy مینو (`Super + Space`) سے _Install > Gaming > RetroArch_ منتخب کر کے [RetroArch](https://www.retroarch.com/) انسٹال کریں۔ یہ libretro cores کے مکمل مجموعے کے ساتھ آتا ہے، اس لیے تمام کلاسک سسٹمز کا احاطہ کیا گیا ہے۔

RetroArch اس بہترین ریٹرو انداز کے لیے خوبصورت CRT Royale shader کے ساتھ مکمل طور پر پہلے سے ترتیب دیا گیا ہے۔ اس کا مینو آپ کے موجودہ تھیم کے رنگوں میں بنایا گیا ایک pixel-art غروب آفتاب ہے جو neon grid پر پھیلا ہوا ہے، اور جب آپ اپنے ROMs اسکین کر لیں تو ہر گیم کے ساتھ اس کی box art بھی دکھائی دیتی ہے۔ تھیمز تبدیل کریں اور اگلی بار جب آپ RetroArch شروع کریں گے تو مینو اس کے مطابق ہو جائے گا۔

شروع کرنے کے لیے:

1. اپنی BIOS فائلیں `~/Games/bios` میں اور اپنے ROMs `~/Games/roms` میں رکھیں۔
2. `Super + Space` کے ساتھ RetroArch شروع کریں اور `retro` لکھیں۔
3. `~/Games/roms` ڈائرکٹری اسکین کریں اور آپ کھیلنے کے لیے تیار ہیں۔

آپ _Install > Gaming > RetroArch Game Launcher_ کے ساتھ کسی پسندیدہ گیم کو app launcher میں اس کی اپنی انٹری بھی دے سکتے ہیں، جو آپ کو ایک core اور ایک ROM منتخب کرنے دیتا ہے، اور `Super + Space` سے سیدھا گیم میں لے جاتا ہے۔

 ![gaming-retroarch](images/gaming-retroarch.webp)

## Xbox Cloud Gaming

Omarchy مینو (`Super + Space`) سے _Install > Gaming > Xbox Cloud Gaming_ منتخب کر کے Xbox Cloud Gaming web app انسٹال کریں۔ یہ سروس کے لیے «صرف» ایک web app ہے، لیکن یہ تیزی سے شروع ہوتی ہے اور 1080p پر بہترین چلتی ہے۔

اگر آپ کے پاس پہلے سے Xbox Game Pass ہے، تو یہ Fortnite اور دوسرے ایسے ٹائٹلز کھیلنے کا ایک مضبوط طریقہ ہے جنہیں آپ Linux پر مقامی طور پر نہیں چلا سکتے۔

 ![gaming-xbox-cloud](images/gaming-xbox-cloud.webp)

## NVIDIA GeForce Now

Omarchy مینو (`Super + Space`) سے _Install > Gaming > NVIDIA GeForce NOW_ منتخب کر کے کلاؤڈ گیمنگ سروس [NVIDIA GeForce NOW](https://www.nvidia.com/en-us/geforce-now/) انسٹال کریں۔ یہ ان ٹائٹلز کو کھیلنے کا ایک اور بہترین طریقہ ہے جو Linux پر مقامی طور پر دستیاب نہیں ہیں۔

 ![gaming-geforce-now](images/gaming-geforce-now.webp)

## Minecraft

Omarchy مینو (`Super + Space`) سے _Install > Gaming > Minecraft_ منتخب کر کے Minecraft انسٹال کریں۔

Steam کی طرح، نوٹ کریں کہ لاگ ان کرنے یا شروع کرنے کے بعد اگلی اسکرین آنے میں کچھ وقت لگ سکتا ہے، اور انتظار کے دوران آپ کو کوئی اشارہ نہیں ملے گا۔

 ![gaming-minecraft](images/gaming-minecraft.webp)

## Xbox Controllers

Omarchy مینو (`Super + Space`) سے _Install > Gaming > Xbox Controllers_ منتخب کر کے Bluetooth Xbox controllers کے لیے سپورٹ انسٹال کریں۔ Bluetooth (`Super + Ctrl + B`) کے ذریعے controllers جوڑیں اور وہ آپ کی تمام گیمز میں کام کریں گے۔ اگر آپ اپنے controller کو USB-C کیبل کے ساتھ براہ راست جوڑ رہے ہیں تو آپ کو اس کی ضرورت نہیں ہے۔

## Moonlight (PC سے گیم اسٹریمنگ)

Omarchy مینو (`Super + Space`) سے _Install > Gaming > Moonlight_ منتخب کر کے [Moonlight client](https://github.com/moonlight-stream/moonlight-qt) انسٹال کریں، اور آپ [Sunshine](https://app.lizardbyte.dev/Sunshine/) چلانے والے Windows PC سے گیمز اسٹریم کر سکتے ہیں۔

اگر آپ کی Omarchy مشین اور ریموٹ گیمنگ PC دونوں تار کے ذریعے جڑے ہوں، تو تجربہ مقامی طور پر کھیلنے سے الگ پہچانا نہیں جا سکتا۔ resolution کو مقامی سطح تک بڑھائیں، refresh کو 120Hz پر سیٹ کریں، اور bitrate کو زیادہ سے زیادہ کر دیں — یہ Linux پر Fortnite جیسے مسابقتی shooters کھیلنے کا بہترین طریقہ ہے۔

آپ `omarchy install service sunshine` چلا کر کسی Omarchy مشین کو host میں بھی تبدیل کر سکتے ہیں، جو Sunshine انسٹال کرتا ہے اور آپ کے LAN اور Tailscale کے لیے Moonlight اسٹریمنگ ports کھول دیتا ہے۔

## Battle.net

Omarchy مینو (`Super + Space`) سے _Install > Gaming > Battle.net_ منتخب کر کے [Battle.net](https://eu.shop.battle.net/en-us) انسٹال کریں۔ یہ آپ کو Diablo، Starcraft، اور World of Warcraft جیسے ٹائٹلز GE-Proton کے تحت چلنے والی ایک الگ انسٹال کے طور پر دیتا ہے — کسی Steam، Lutris، یا Heroic کی ضرورت نہیں۔

 ![gaming-starcraft](images/gaming-starcraft.webp)

## Lutris (Windows گیمز)

Omarchy مینو (`Super + Space`) سے _Install > Gaming > Lutris_ منتخب کر کے [Lutris](https://lutris.net/) انسٹال کریں۔ Lutris EA اور Ubisoft Connect جیسے اسٹورز سے Windows گیمز کھیلنے کا طریقہ ہے جن کا اوپر اپنا کوئی انسٹالر نہیں ہے۔

انسٹالیشن تھوڑی بے ترتیب ہوتی ہے اور کبھی کبھی ایسا لگتا ہے جیسے کچھ ہو ہی نہیں رہا — بس صبر کریں، یہ پس منظر میں کام کر رہا ہے۔

## Heroic Launcher

Omarchy مینو (`Super + Space`) سے _Install > Gaming > Heroic Launcher_ منتخب کر کے [Heroic Launcher](https://heroicgameslauncher.com/) انسٹال کریں۔ Heroic GOG اور Amazon Prime Gaming کی گیمز کے لیے ایک open-source لانچر ہے، اور یہ آپ کی Epic Games لائبریری بھی چلا سکتا ہے۔

Lutris کی طرح، گیمز انسٹال کرتے وقت یہ سست اور بے ترتیب محسوس ہو سکتا ہے۔ اسے وقت دیں۔
