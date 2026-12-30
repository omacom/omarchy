# گیمنگ

Omarchy صرف _pRoDUcTiVItY_ کے لیے نہیں ہے، یہ مزے کے لیے بھی ہے، اور گیمنگ سے زیادہ مزہ کس چیز میں ہے؟ Valve کے [Proton compatibility layer](https://en.wikipedia.org/wiki/Proton_(software)) پر شاندار کام کا شکریہ، جو Windows گیمز کو Linux پر چلنے دیتا ہے، اب یہاں دسیوں ہزار جدید گیمز کھیلے جا سکتے ہیں۔ اوہ، اور کیا آپ جانتے تھے کہ [Steam Deck](https://store.steampowered.com/steamdeck/) دراصل Arch چلاتا ہے!

ہر گیمنگ انسٹالر Omarchy مینو (`Super + Space`) میں _Install > Gaming_ کے تحت موجود ہے، اور _Remove > Gaming_ ان میں سے کسی کو بھی ختم کر دیتا ہے۔ انسٹال ہو جانے کے بعد، آپ ہر ایک کو وہیں اس کا نام لکھ کر شروع کرتے ہیں، بالکل کسی اور ایپ کی طرح۔

| انسٹالر | یہ کس لیے ہے | مشینیں |
| --- | --- | --- |
| [Steam](#steam) | آپ کی Steam لائبریری، جس میں Windows گیمز Proton کے ذریعے چلتی ہیں | سب |
| [Epic Games](#epic-games) | Epic Games Launcher، بشمول Fortnite | صرف x86 |
| [Battle.net](#battlenet) | Diablo، Starcraft، World of Warcraft | صرف x86 |
| [Lutris](#lutris-windows-games) | EA اور Ubisoft Connect جیسے اسٹورز کی Windows گیمز | صرف x86 |
| [Heroic Launcher](#heroic-launcher) | GOG، Amazon Prime Gaming، اور آپ کی Epic لائبریری | صرف x86 |
| [RetroArch](#retroarch) | کلاسک سسٹمز کی ایمولیشن | سب |
| [Minecraft](#minecraft) | Minecraft | صرف x86 |
| [Xbox Cloud Gaming](#xbox-cloud-gaming) | Microsoft کی جانب سے کلاؤڈ اسٹریمنگ | سب |
| [NVIDIA GeForce NOW](#nvidia-geforce-now) | NVIDIA کی جانب سے کلاؤڈ اسٹریمنگ | صرف x86 |
| [Moonlight](#moonlight-game-streaming-from-a-pc) | آپ کے اپنے گیمنگ PC سے اسٹریمنگ | سب |
| [Xbox Controllers](#xbox-controllers) | ان وائرلیس کنٹرولرز کے لیے حل جو pair نہیں ہوتے | سب |

جب کوئی گیم فوکس میں ہوتی ہے تو ماؤس کرسر راستے سے ہٹ جاتا ہے: چند سیکنڈ تک ساکن رہنے کے بعد یہ چھپ جاتا ہے، اور جب آپ ماؤس ہلاتے ہیں تو واپس آ جاتا ہے۔ یہ اس وقت کارآمد ہے جب آپ کنٹرولر سے کھیلتے ہیں۔

## Steam

_Install > Gaming > Steam_ کے ذریعے [Steam](https://store.steampowered.com/) انسٹال کریں۔

نوٹ کریں کہ Steam کو شروع ہونے میں 10-20 سیکنڈ لگ سکتے ہیں، اور یہ کوئی بصری اشارہ نہیں دے گا کہ یہ لوڈ ہو رہا ہے۔

![Omarchy پر چلتا ہوا Steam اسٹور](images/gaming-steam.webp)

## Epic Games

_Install > Gaming > Epic Games_ کے ذریعے [Epic Games Launcher](https://launcher.epicgames.com/) انسٹال کریں۔

### Fortnite

Fortnite، Omarchy پر Epic کے Linux beta میں چلتا ہے، Intel اور AMD PCs پر جن پر Secure Boot ترتیب دیا گیا ہو:

1. [Secure Boot](49-security.md#secure-boot) ترتیب دیں۔
2. Epic Games Launcher انسٹال کریں، سائن ان کریں، اور Fortnite انسٹال کریں۔
3. Fortnite شروع کریں اور Easy Anti-Cheat کے کسی بھی اشارے پر عمل کریں۔

ٹورنامنٹس ابھی Linux beta میں دستیاب نہیں ہیں۔ [Epic کے Linux beta FAQ](https://onlineservices.epicgames.com/news/eac-linux-v2-brings-fortnite-to-linux-in-beta) دیکھیں۔

## Battle.net

_Install > Gaming > Battle.net_ کے ذریعے [Battle.net](https://eu.shop.battle.net/en-us) انسٹال کریں۔ یہ آپ کو Diablo، Starcraft، اور World of Warcraft جیسے ٹائٹلز GE-Proton (Proton کی کمیونٹی ساخت) کے تحت چلنے والی اسٹینڈ الون انسٹال کے طور پر دیتا ہے، اس لیے نہ Steam، نہ Lutris، اور نہ Heroic کی ضرورت ہے۔

![Battle.net کے ذریعے چلتا ہوا StarCraft](images/gaming-starcraft.webp)

## Lutris (Windows گیمز)

_Install > Gaming > Lutris_ کے ذریعے [Lutris](https://lutris.net/) انسٹال کریں۔ Lutris، EA اور Ubisoft Connect جیسے اسٹورز کی Windows گیمز کھیلنے کا طریقہ ہے جن کا یہاں اپنا انسٹالر موجود نہیں ہے۔

انسٹالیشن تھوڑی اڑچن بھری ہے اور بعض اوقات ایسا لگتا ہے جیسے کچھ ہو ہی نہیں رہا۔ بس صبر کریں، یہ پس منظر میں کام کر رہا ہے۔

## Heroic Launcher

_Install > Gaming > Heroic Launcher_ کے ذریعے [Heroic Launcher](https://heroicgameslauncher.com/) انسٹال کریں۔ Heroic، GOG اور Amazon Prime Gaming کی گیمز کے لیے ایک اوپن سورس لانچر ہے، اور یہ آپ کی Epic Games لائبریری بھی چلا سکتا ہے۔

Lutris کی طرح، گیمز انسٹال کرتے وقت یہ سست اور اڑچن بھرا محسوس ہو سکتا ہے۔ اسے وقت دیں۔

## RetroArch

_Install > Gaming > RetroArch_ کے ذریعے [RetroArch](https://www.retroarch.com/) انسٹال کریں۔ یہ libretro cores (خود ایمولیٹرز) کے مکمل سیٹ کے ساتھ آتا ہے، اس لیے تمام کلاسک سسٹمز کا احاطہ ہو جاتا ہے۔

RetroArch اس بہترین ریٹرو انداز کے لیے خوبصورت CRT Royale shader کے ساتھ مکمل طور پر پہلے سے ترتیب دیا گیا ہے۔ اس کا مینو نیون گرڈ پر ایک pixel-art غروب آفتاب ہے، جو آپ کی موجودہ تھیم کے رنگوں میں بنایا گیا ہے، اور جب آپ اپنے ROMs اسکین کر لیتے ہیں تو ہر گیم کے ساتھ اس کی box art موجود ہوتی ہے۔ تھیمز بدلیں اور اگلی بار جب آپ RetroArch شروع کریں گے تو مینو اس کے مطابق ہو جائے گا۔

شروع کرنے کے لیے:

1. اپنی BIOS فائلیں `~/Games/bios` میں اور اپنے ROMs `~/Games/roms` میں ڈالیں۔
2. `Super + Space` دبا کر اور `retro` لکھ کر RetroArch شروع کریں۔
3. `~/Games/roms` ڈائریکٹری اسکین کریں اور آپ کھیلنے کے لیے تیار ہیں۔

آپ _Install > Gaming > RetroArch Game Launcher_ کے ذریعے کسی پسندیدہ گیم کو Omarchy مینو میں اس کی اپنی انٹری بھی دے سکتے ہیں، جو آپ کو ایک core اور ایک ROM منتخب کرنے دیتا ہے، اور `Super + Space` سے سیدھا گیم میں لے جاتا ہے۔

![CRT فلٹر کے ساتھ RetroArch میں چلتی ایک آرکیڈ گیم](images/gaming-retroarch.webp)

## Minecraft

_Install > Gaming > Minecraft_ کے ذریعے Minecraft انسٹال کریں۔

Steam کی طرح، لاگ ان کرنے یا شروع ہونے کے بعد اگلی اسکرین آنے میں کچھ وقت لگ سکتا ہے، اور انتظار کے دوران آپ کو کوئی اشارہ نہیں ملے گا۔

![Minecraft لانچر](images/gaming-minecraft.webp)

## Xbox Cloud Gaming

_Install > Gaming > Xbox Cloud Gaming_ کے ذریعے Xbox Cloud Gaming ویب ایپ انسٹال کریں۔ یہ سروس کے لیے "بس" ایک ویب ایپ ہے، لیکن یہ تیزی سے شروع ہوتی ہے اور 1080p پر بہترین چلتی ہے۔

جہاں یہ سروس دستیاب ہے، وہاں Fortnite ایک Microsoft اکاؤنٹ کے ساتھ مفت اسٹریم ہوتی ہے، اور cloud play والے Game Pass پلانز باقی کیٹلاگ کھول دیتے ہیں۔

![Xbox Cloud Gaming لائبریری](images/gaming-xbox-cloud.webp)

## NVIDIA GeForce NOW

_Install > Gaming > NVIDIA GeForce NOW_ کے ذریعے کلاؤڈ گیمنگ سروس [NVIDIA GeForce NOW](https://www.nvidia.com/en-us/geforce-now/) انسٹال کریں۔ ان ٹائٹلز کو کھیلنے کا ایک اور بہترین طریقہ جو Linux پر مقامی طور پر دستیاب نہیں ہیں۔

![NVIDIA GeForce NOW گیم لائبریری](images/gaming-geforce-now.webp)

## Moonlight (PC سے گیم اسٹریمنگ)

_Install > Gaming > Moonlight_ کے ذریعے [Moonlight client](https://github.com/moonlight-stream/moonlight-qt) انسٹال کریں، اور آپ [Sunshine](https://app.lizardbyte.dev/Sunshine/) چلانے والے Windows PC سے گیمز اسٹریم کر سکتے ہیں۔

اگر دونوں مشینیں وائرڈ ہوں تو اسٹریم مقامی محسوس ہوتی ہے۔ مقامی ریزولوشن، 120Hz، اور زیادہ سے زیادہ bitrate ترتیب دیں، اور آپ اپنے Omarchy ڈیسک ٹاپ سے Valorant یا Call of Duty جیسی صرف Windows گیمز کھیل سکتے ہیں۔

آپ `omarchy install service sunshine` چلا کر کسی Omarchy مشین کو میزبان بھی بنا سکتے ہیں، جو Sunshine انسٹال کرتا ہے اور آپ کے LAN اور Tailscale کے لیے Moonlight اسٹریمنگ پورٹس کھول دیتا ہے۔

## دو GPUs والے لیپ ٹاپ

کچھ گیمنگ لیپ ٹاپس، جیسے ASUS ROG Zephyrus G14، میں بجلی کی بچت کرنے والا integrated GPU اور گیمز کے لیے ایک dedicated GPU دونوں ہوتے ہیں۔ ان پر، Omarchy مینو میں _Trigger > Hardware_ (`Super + Ctrl + H`) کے تحت ایک سوئچ موجود ہے:

- _Switch to iGPU_ صرف integrated GPU استعمال کرتا ہے، اور dedicated GPU کو بند رکھتا ہے۔ یہ بیٹری لائف کے لیے ہے۔
- _Switch to dGPU_ hybrid mode پر واپس جاتا ہے، جہاں dedicated GPU گیمز کے لیے دستیاب ہوتا ہے۔

صرف وہی دکھایا جاتا ہے جس میں آپ اس وقت نہیں ہیں۔ اسے منتخب کرنے پر آپ سے تصدیق مانگی جاتی ہے، پھر ریبوٹ ہوتا ہے، کیونکہ یہ تبدیلی صرف نئے آغاز پر ہی اثر انداز ہوتی ہے۔ پہلی بار، یہ وہ `supergfxctl` ٹول بھی انسٹال کرتا ہے جو یہ تبدیلی کرتا ہے۔

ٹرمینل سے، `omarchy device gpu hybrid` بھی یہی کرتا ہے۔ ایک GPU والی مشین پر، یہ انٹری مینو میں بالکل موجود نہیں ہوتی۔

## Xbox Controllers

Xbox کنٹرولرز بس کام کرتے ہیں۔ ایک کو USB کیبل سے لگائیں، یا اسے Bluetooth (`Super + Ctrl + B`) پر pair کریں۔

اگر کوئی وائرلیس کنٹرولر pairing کے بعد چمکتا رہتا ہے تو، اگر وہاں موجود ہو تو _Install > Gaming > Xbox Controllers_ چلائیں، پھر کنٹرولر کو بھول جائیں اور اسے دوبارہ pair کریں۔ دوسرے Bluetooth آلات کو بھی دوبارہ pair کرنے کی ضرورت پڑ سکتی ہے۔

اگر آپ نے کوئی دوسرا کرنل انسٹال کیا ہے یا Omarchy کے کرنل کو اپڈیٹس سے روک رکھا ہے تو، _Install > Gaming > Xbox Controllers_ ایسی Bluetooth سپورٹ شامل کرتا ہے جو صرف [Secure Boot](49-security.md#secure-boot) بند ہونے پر کام کرتی ہے۔ دستخط شدہ ڈرائیور پر جانے کے لیے، صرف Omarchy کے کرنل پر واپس جائیں، اسے اپڈیٹ ہونے دیں، پھر `omarchy install gaming xbox-controllers` چلائیں۔
