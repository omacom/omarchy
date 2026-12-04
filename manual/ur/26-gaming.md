# گیمنگ

Omarchy صرف _پیداواری صلاحیت_ کے لیے نہیں ہے، یہ مزے کے لیے بھی ہے، اور گیمنگ سے زیادہ مزے دار کیا ہو سکتا ہے؟ Omarchy گیمنگ کے اختیارات کے پورے سوٹ کے ساتھ آتا ہے — مقامی اور ریٹرو کھیل کے لیے Steam اور RetroArch، غیر Steam اسٹورز کے لیے Epic Games Launcher، Battle.net، Lutris، اور Heroic، PC اسٹریمنگ کے لیے Moonlight، کلاؤڈ کے لیے Xbox Cloud Gaming + NVIDIA GeForce NOW، اور اس کے ساتھ سدا بہار Minecraft۔

Valve کے [Proton compatibility layer](https://en.wikipedia.org/wiki/Proton_(software)) پر شاندار کام کی بدولت، اب Linux پر دسیوں ہزار جدید گیمز کھیلے جا سکتے ہیں۔ اوہ، اور کیا آپ جانتے تھے کہ [Steam Deck](https://store.steampowered.com/steamdeck/) دراصل Arch چلاتا ہے!

تمام گیمنگ انسٹالرز Omarchy مینو (`Super + Space`) میں _Install > Gaming_ کے تحت موجود ہیں۔ اگر آپ کبھی کسی ایک کو ختم کرنا چاہیں تو _Remove > Gaming_ استعمال کریں۔ Epic Games، Minecraft، NVIDIA GeForce NOW، Battle.net، Lutris، اور Heroic صرف x86 مشینوں پر پیش کیے جاتے ہیں۔

جب کسی گیم پر فوکس ہوتا ہے تو ماؤس کرسر راستے سے ہٹ جاتا ہے: چند سیکنڈ ساکن رہنے کے بعد یہ چھپ جاتا ہے، اور جب آپ ماؤس حرکت دیتے ہیں تو واپس آ جاتا ہے۔ جب آپ کنٹرولر سے کھیلتے ہیں تو یہ کارآمد ہوتا ہے۔

## Steam

Omarchy مینو (`Super + Space`) سے _Install > Gaming > Steam_ منتخب کر کے [Steam](https://store.steampowered.com/) انسٹال کریں۔

اسے انسٹال کرنے کے بعد، آپ `Super + Space` کے ساتھ Steam لانچ کر سکیں گے۔

نوٹ کریں کہ Steam شروع ہونے میں 10-20 سیکنڈ لگ سکتے ہیں، اور یہ کوئی بصری اشارہ نہیں دے گا کہ یہ لوڈ ہو رہا ہے۔

 ![gaming-steam](images/gaming-steam.webp)

## Epic Games

Omarchy مینو (`Super + Space`) سے _Install > Gaming > Epic Games_ منتخب کر کے [Epic Games Launcher](https://launcher.epicgames.com/) انسٹال کریں۔ یہ Epic کا اپنا مقامی Linux لانچر ہے، جو ابھی پریویو میں ہے، اور یہ پہلی بار جب کسی Windows گیم کو اس کی ضرورت ہوتی ہے تو خود ہی Proton سیٹ اپ کر دیتا ہے۔ وہ گیمز جو anti-cheat پر انحصار کرتی ہیں، جیسے Fortnite، ابھی Linux پر نہیں چلتیں۔

## RetroArch

Omarchy مینو (`Super + Space`) سے _Install > Gaming > RetroArch_ منتخب کر کے [RetroArch](https://www.retroarch.com/) انسٹال کریں۔ یہ libretro cores کے مکمل سیٹ کے ساتھ آتا ہے، اس لیے تمام کلاسک سسٹمز شامل ہیں۔

RetroArch اس بہترین ریٹرو انداز کے لیے خوبصورت CRT Royale shader کے ساتھ مکمل طور پر پہلے سے ترتیب دیا گیا ہے۔

شروع کرنے کے لیے:

1. اپنی BIOS فائلیں `~/Games/bios` میں اور اپنی ROMs `~/Games/roms` میں ڈالیں۔
2. `Super + Space` کے ساتھ RetroArch لانچ کریں اور `retro` ٹائپ کریں۔
3. `~/Games/roms` ڈائریکٹری اسکین کریں اور آپ کھیلنے کے لیے تیار ہیں۔

آپ کسی پسندیدہ گیم کو _Install > Gaming > RetroArch Game Launcher_ کے ساتھ ایپ لانچر میں اس کی اپنی انٹری بھی دے سکتے ہیں، جو آپ کو ایک core اور ایک ROM منتخب کرنے، اور `Super + Space` سے سیدھا گیم میں جانے دیتا ہے۔

 ![gaming-retroarch](images/gaming-retroarch.webp)

## Xbox Cloud Gaming

Omarchy مینو (`Super + Space`) سے _Install > Gaming > Xbox Cloud Gaming_ منتخب کر کے Xbox Cloud Gaming ویب ایپ انسٹال کریں۔ یہ سروس کے لیے "محض" ایک ویب ایپ ہے، لیکن یہ تیزی سے شروع ہوتی ہے اور 1080p پر بہترین چلتی ہے۔

اگر آپ کے پاس پہلے سے Xbox Game Pass ہے تو یہ Fortnite اور دوسرے ایسے ٹائٹلز کھیلنے کا ایک ٹھوس طریقہ ہے جنہیں آپ Linux پر مقامی طور پر نہیں چلا سکتے۔

 ![gaming-xbox-cloud](images/gaming-xbox-cloud.webp)

## NVIDIA GeForce Now

Omarchy مینو (`Super + Space`) سے _Install > Gaming > NVIDIA GeForce NOW_ منتخب کر کے کلاؤڈ گیمنگ سروس [NVIDIA GeForce NOW](https://www.nvidia.com/en-us/geforce-now/) انسٹال کریں۔ ان ٹائٹلز کو کھیلنے کا ایک اور بہترین طریقہ جو Linux پر مقامی طور پر دستیاب نہیں ہیں۔

 ![gaming-geforce-now](images/gaming-geforce-now.webp)

## Minecraft

Omarchy مینو (`Super + Space`) سے _Install > Gaming > Minecraft_ منتخب کر کے Minecraft انسٹال کریں۔

Steam کی طرح، نوٹ کریں کہ لاگ ان کرنے یا شروع ہونے کے بعد اگلی اسکرین آنے میں کچھ وقت لگ سکتا ہے، اور انتظار کے دوران آپ کو کوئی اشارہ نہیں ملے گا۔

 ![gaming-minecraft](images/gaming-minecraft.webp)

## Xbox Controllers

Omarchy مینو (`Super + Space`) سے _Install > Gaming > Xbox Controllers_ منتخب کر کے Bluetooth Xbox کنٹرولرز کے لیے سپورٹ انسٹال کریں۔ کنٹرولرز کو Bluetooth (`Super + Ctrl + B`) کے ذریعے جوڑیں اور وہ آپ کی تمام گیمز میں کام کریں گے۔ اگر آپ اپنے کنٹرولر کو صرف USB-C کیبل سے جوڑ رہے ہیں تو آپ کو اس کی ضرورت نہیں ہے۔

## Moonlight (PC سے گیم اسٹریمنگ)

Omarchy مینو (`Super + Space`) سے _Install > Gaming > Moonlight_ منتخب کر کے [Moonlight client](https://github.com/moonlight-stream/moonlight-qt) انسٹال کریں، اور آپ [Sunshine](https://app.lizardbyte.dev/Sunshine/) چلانے والے Windows PC سے گیمز اسٹریم کر سکتے ہیں۔

اگر آپ کی Omarchy مشین اور ریموٹ گیمنگ PC دونوں وائر سے منسلک ہوں تو تجربہ مقامی طور پر کھیلنے سے الگ پہچانا نہیں جا سکتا۔ ریزولوشن کو مقامی سطح تک بڑھائیں، ریفریش کو 120Hz پر سیٹ کریں، اور bitrate کو زیادہ سے زیادہ کر دیں — Linux پر Fortnite جیسے مسابقتی شوٹرز کھیلنے کا یہ بہترین طریقہ ہے۔

آپ `omarchy install service sunshine` چلا کر کسی Omarchy مشین کو ہوسٹ میں بھی بدل سکتے ہیں، جو Sunshine انسٹال کرتا ہے اور آپ کے LAN اور Tailscale کے لیے Moonlight اسٹریمنگ پورٹس کھول دیتا ہے۔

## Battle.net

Omarchy مینو (`Super + Space`) سے _Install > Gaming > Battle.net_ منتخب کر کے [Battle.net](https://eu.shop.battle.net/en-us) انسٹال کریں۔ یہ آپ کو Diablo، Starcraft، اور World of Warcraft جیسے ٹائٹلز GE-Proton کے تحت چلنے والی اسٹینڈ الون انسٹال کے طور پر دیتا ہے — Steam، Lutris، یا Heroic کی ضرورت نہیں۔

 ![gaming-starcraft](images/gaming-starcraft.webp)

## Lutris (Windows گیمز)

Omarchy مینو (`Super + Space`) سے _Install > Gaming > Lutris_ منتخب کر کے [Lutris](https://lutris.net/) انسٹال کریں۔ Lutris ان اسٹورز جیسے EA اور Ubisoft Connect سے Windows گیمز کھیلنے کا طریقہ ہے جن کا اوپر اپنا انسٹالر نہیں ہے۔

انسٹالیشن قدرے غیر ہموار ہے اور بعض اوقات ایسا لگتا ہے جیسے کچھ ہو ہی نہیں رہا — بس صبر کریں، یہ پس منظر میں کام کر رہا ہے۔

## Heroic Launcher

Omarchy مینو (`Super + Space`) سے _Install > Gaming > Heroic Launcher_ منتخب کر کے [Heroic Launcher](https://heroicgameslauncher.com/) انسٹال کریں۔ Heroic GOG اور Amazon Prime Gaming سے گیمز کے لیے ایک اوپن سورس لانچر ہے، اور یہ آپ کی Epic Games لائبریری بھی چلا سکتا ہے۔

Lutris کی طرح، گیمز انسٹال کرتے وقت یہ سست اور غیر ہموار محسوس ہو سکتا ہے۔ اسے وقت دیں۔
