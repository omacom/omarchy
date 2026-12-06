# گیمنگ

Omarchy صرف _پروڈکٹیوٹی_ کے لیے نہیں ہے، یہ مزے کے لیے بھی ہے، اور گیمنگ سے بڑھ کر مزہ کیا ہو سکتا ہے؟ Valve کی [Proton compatibility layer](https://en.wikipedia.org/wiki/Proton_(software)) پر شاندار محنت کی بدولت، جو Windows گیمز کو Linux پر چلنے دیتا ہے، اب یہاں دسیوں ہزار جدید گیمز کھیلے جا سکتے ہیں۔ اوہ، اور کیا آپ جانتے تھے کہ [Steam Deck](https://store.steampowered.com/steamdeck/) دراصل Arch چلاتا ہے!

ہر گیمنگ installer Omarchy مینو (`Super + Space`) میں _Install > Gaming_ کے تحت موجود ہے، اور _Remove > Gaming_ ان میں سے کسی کو بھی ختم کر دیتا ہے۔ انسٹال ہونے کے بعد، آپ ہر ایک کو وہاں اس کا نام لکھ کر شروع کرتے ہیں، بالکل کسی بھی دوسری ایپ کی طرح۔

| Installer | یہ کس لیے ہے | مشینیں |
| --- | --- | --- |
| [Steam](#steam) | آپ کی Steam لائبریری، Windows گیمز Proton کے ذریعے چلتے ہوئے | تمام |
| [Epic Games](#epic-games) | Epic Games Launcher، بشمول Fortnite | صرف x86 |
| [Battle.net](#battlenet) | Diablo، Starcraft، World of Warcraft | صرف x86 |
| [Lutris](#lutris-windows-games) | EA اور Ubisoft Connect جیسے اسٹورز سے Windows گیمز | صرف x86 |
| [Heroic Launcher](#heroic-launcher) | GOG، Amazon Prime Gaming، اور آپ کی Epic لائبریری | صرف x86 |
| [RetroArch](#retroarch) | کلاسک سسٹمز کی ایمولیشن | تمام |
| [Minecraft](#minecraft) | Minecraft | صرف x86 |
| [Xbox Cloud Gaming](#xbox-cloud-gaming) | Microsoft سے کلاؤڈ اسٹریمنگ | تمام |
| [NVIDIA GeForce NOW](#nvidia-geforce-now) | NVIDIA سے کلاؤڈ اسٹریمنگ | صرف x86 |
| [Moonlight](#moonlight-game-streaming-from-a-pc) | آپ کے اپنے گیمنگ PC سے اسٹریمنگ | تمام |
| [Gaming Tools](#gaming-tools) | MangoHud، Gamescope، اور GameMode | تمام |
| [Xbox Controllers](#xbox-controllers) | ان وائرلیس کنٹرولرز کے لیے حل جو pair نہ ہوں | تمام |

جب کسی گیم پر focus ہو تو mouse cursor راستے سے ہٹ جاتا ہے: یہ چند سیکنڈ ساکن رہنے کے بعد چھپ جاتا ہے، اور جب آپ mouse ہلاتے ہیں تو واپس آ جاتا ہے۔ جب آپ controller سے کھیلتے ہیں تو یہ کارآمد ہے۔

## Steam

[Steam](https://store.steampowered.com/) کو _Install > Gaming > Steam_ سے انسٹال کریں۔

نوٹ کریں کہ Steam کو شروع ہونے میں 10-20 سیکنڈ لگ سکتے ہیں، اور یہ کوئی بصری اشارہ نہیں دے گا کہ یہ لوڈ ہو رہا ہے۔

![Omarchy پر چلتا ہوا Steam اسٹور](images/gaming-steam.webp)

## Epic Games

[Epic Games Launcher](https://launcher.epicgames.com/) کو _Install > Gaming > Epic Games_ سے انسٹال کریں۔

### Fortnite

Fortnite Omarchy پر Epic کے Linux beta میں Intel اور AMD PCs پر چلتا ہے، بشرطیکہ Secure Boot سیٹ اپ ہو:

1. [Secure Boot](49-security.md#secure-boot) سیٹ اپ کریں۔
2. Epic Games Launcher انسٹال کریں، سائن ان کریں، اور Fortnite انسٹال کریں۔
3. Fortnite شروع کریں اور Easy Anti-Cheat کے کسی بھی prompts پر عمل کریں۔

Linux beta میں ابھی Tournaments دستیاب نہیں ہیں۔ [Epic کے Linux beta FAQ](https://onlineservices.epicgames.com/news/eac-linux-v2-brings-fortnite-to-linux-in-beta) دیکھیں۔

## Battle.net

[Battle.net](https://eu.shop.battle.net/en-us) کو _Install > Gaming > Battle.net_ سے انسٹال کریں۔ اس سے آپ کو Diablo، Starcraft، اور World of Warcraft جیسے titles ایک standalone انسٹال کے طور پر ملتے ہیں جو GE-Proton (Proton کی community build) کے تحت چلتا ہے، لہٰذا Steam، Lutris، یا Heroic کی ضرورت نہیں۔

![Battle.net کے ذریعے چلتا ہوا StarCraft](images/gaming-starcraft.webp)

## Lutris (Windows گیمز)

[Lutris](https://lutris.net/) کو _Install > Gaming > Lutris_ سے انسٹال کریں۔ Lutris EA اور Ubisoft Connect جیسے اسٹورز سے Windows گیمز کھیلنے کا طریقہ ہے جن کا یہاں اپنا installer موجود نہیں۔

انسٹالیشن تھوڑی جھٹکے دار ہے اور بعض اوقات ایسا لگتا ہے جیسے کچھ ہو ہی نہیں رہا۔ بس صبر کریں، یہ پس منظر میں کام کر رہا ہے۔

## Heroic Launcher

[Heroic Launcher](https://heroicgameslauncher.com/) کو _Install > Gaming > Heroic Launcher_ سے انسٹال کریں۔ Heroic GOG اور Amazon Prime Gaming سے گیمز کے لیے ایک open-source launcher ہے، اور یہ آپ کی Epic Games لائبریری بھی چلا سکتا ہے۔

Lutris کی طرح، گیمز انسٹال کرتے وقت یہ سست اور جھٹکے دار محسوس ہو سکتا ہے۔ اسے وقت دیں۔

## RetroArch

[RetroArch](https://www.retroarch.com/) کو _Install > Gaming > RetroArch_ سے انسٹال کریں۔ یہ libretro cores (خود emulators) کے مکمل سیٹ کے ساتھ آتا ہے، لہٰذا تمام کلاسک سسٹمز شامل ہیں۔

RetroArch اس خوبصورت CRT Royale shader کے ساتھ مکمل طور پر پہلے سے ترتیب شدہ آتا ہے تاکہ وہ بہترین ریٹرو لُک ملے۔ اس کا مینو neon grid پر pixel-art غروب آفتاب ہے، جو آپ کے موجودہ تھیم کے رنگوں میں بنایا گیا ہے، اور جب آپ اپنے ROMs اسکین کر لیتے ہیں تو ہر گیم کے ساتھ box art بھی موجود ہوتا ہے۔ تھیم بدل دیں اور اگلی بار جب آپ RetroArch شروع کریں گے تو مینو اسی کے مطابق ہو جائے گا۔

شروع کرنے کے لیے:

1. اپنی BIOS فائلیں `~/Games/bios` میں اور اپنے ROMs `~/Games/roms` میں ڈال دیں۔
2. `Super + Space` دبا کر اور `retro` لکھ کر RetroArch شروع کریں۔
3. `~/Games/roms` ڈائرکٹری اسکین کریں اور آپ کھیلنے کے لیے تیار ہیں۔

آپ _Install > Gaming > RetroArch Game Launcher_ کے ساتھ کسی پسندیدہ گیم کو Omarchy مینو میں اس کی اپنی entry بھی دے سکتے ہیں، جو آپ کو ایک core اور ایک ROM منتخب کرنے دیتا ہے، اور `Super + Space` سے سیدھا گیم میں پہنچا دیتا ہے۔

![CRT فلٹر کے ساتھ RetroArch میں چلتا ہوا ایک آرکیڈ گیم](images/gaming-retroarch.webp)

## Minecraft

Minecraft کو _Install > Gaming > Minecraft_ سے انسٹال کریں۔

Steam کی طرح، لاگ ان کرنے یا شروع ہونے کے بعد اگلی اسکرین آنے میں کچھ وقت لگ سکتا ہے، اور انتظار کے دوران آپ کو کوئی اشارہ نہیں ملے گا۔

![Minecraft لانچر](images/gaming-minecraft.webp)

## Xbox Cloud Gaming

Xbox Cloud Gaming web app کو _Install > Gaming > Xbox Cloud Gaming_ سے انسٹال کریں۔ یہ سروس کے لیے “محض” ایک web app ہے، لیکن یہ تیزی سے شروع ہوتا ہے اور 1080p پر بہترین چلتا ہے۔

جہاں یہ سروس دستیاب ہے، وہاں Fortnite Microsoft اکاؤنٹ کے ساتھ مفت اسٹریم ہوتا ہے، اور cloud play والے Game Pass plans باقی catalog بھی کھول دیتے ہیں۔

![Xbox Cloud Gaming لائبریری](images/gaming-xbox-cloud.webp)

## NVIDIA GeForce NOW

cloud-gaming سروس [NVIDIA GeForce NOW](https://www.nvidia.com/en-us/geforce-now/) کو _Install > Gaming > NVIDIA GeForce NOW_ سے انسٹال کریں۔ یہ ان titles کو کھیلنے کا ایک اور بہترین طریقہ ہے جو Linux پر مقامی طور پر دستیاب نہیں ہیں۔

![NVIDIA GeForce NOW گیم لائبریری](images/gaming-geforce-now.webp)

## Moonlight (PC سے گیم اسٹریمنگ)

[Moonlight client](https://github.com/moonlight-stream/moonlight-qt) کو _Install > Gaming > Moonlight_ سے انسٹال کریں، اور آپ [Sunshine](https://app.lizardbyte.dev/Sunshine/) چلانے والے Windows PC سے گیمز اسٹریم کر سکتے ہیں۔

اگر دونوں مشینیں wired ہیں تو اسٹریم مقامی جیسا محسوس ہوتا ہے۔ مقامی resolution، 120Hz، اور زیادہ سے زیادہ bitrate سیٹ کریں، اور آپ اپنے Omarchy ڈیسک ٹاپ سے Valorant یا Call of Duty جیسے صرف Windows گیمز کھیل سکتے ہیں۔

آپ `omarchy install service sunshine` چلا کر کسی Omarchy مشین کو host بھی بنا سکتے ہیں، جو Sunshine انسٹال کرتا ہے اور آپ کے LAN اور Tailscale کے لیے Moonlight اسٹریمنگ ports کھول دیتا ہے۔

## Gaming Tools

MangoHud، Gamescope، اور GameMode کو ایک ساتھ _Install > Gaming > Gaming Tools_ سے انسٹال کریں۔ آپ انہیں Steam یا کسی دوسرے launcher میں گیم کے launch options سے استعمال کرتے ہیں:

| Launch option | یہ کیا کرتا ہے |
| --- | --- |
| `MANGOHUD=1 %command%` | FPS اور frame times کے ساتھ overlay دکھاتا ہے |
| `gamemoderun %command%` | گیم کو CPU ترجیح دیتا ہے |
| `gamescope -f -- %command%` | گیم کو اس کے اپنے چھوٹے compositor میں مکمل اسکرین چلاتا ہے، ڈیسک ٹاپ سے الگ |

انسٹال کرنے کے بعد لاگ آؤٹ کر کے دوبارہ لاگ ان کریں تاکہ GameMode اپنی priority boosts لاگو کر سکے۔

## دو GPUs والے لیپ ٹاپ

کچھ گیمنگ لیپ ٹاپ، جیسے ASUS ROG Zephyrus G14، میں بجلی کی بچت کرنے والا integrated GPU اور گیمز کے لیے ایک dedicated GPU دونوں ہوتے ہیں۔ ان پر، Omarchy مینو میں _Trigger > Hardware_ (`Super + Ctrl + H`) کے تحت ایک switch موجود ہے:

- _Switch to iGPU_ صرف integrated GPU استعمال کرتا ہے، اور dedicated کو بند رکھتا ہے۔ یہی بیٹری کی زندگی کے لیے ہے۔
- _Switch to dGPU_ hybrid mode پر واپس جاتا ہے، جہاں dedicated GPU گیمز کے لیے دستیاب ہوتا ہے۔

صرف وہی دکھایا جاتا ہے جس میں آپ اس وقت نہیں ہیں۔ اسے منتخب کرنے پر آپ سے تصدیق مانگی جاتی ہے، پھر reboot ہوتا ہے، کیونکہ تبدیلی صرف تازہ آغاز پر ہی اثر کرتی ہے۔ پہلی بار، یہ switching کرنے والا `supergfxctl` ٹول بھی انسٹال کرتا ہے۔

terminal سے، `omarchy device gpu hybrid` بھی یہی کرتا ہے۔ ایک GPU والی مشین پر، یہ entry مینو میں بالکل موجود نہیں ہوتی۔

## Xbox Controllers

Xbox controllers بس کام کرتے ہیں۔ ایک کو USB کیبل سے لگائیں، یا اسے Bluetooth (`Super + Ctrl + B`) پر pair کریں۔

اگر pairing کے بعد wireless controller چمکتا رہے تو _Install > Gaming > Xbox Controllers_ چلائیں اگر وہ وہاں موجود ہو، پھر controller کو forget کر کے اسے دوبارہ pair کریں۔ دوسرے Bluetooth آلات کو بھی دوبارہ pairing کی ضرورت پڑ سکتی ہے۔

اگر آپ نے کوئی دوسرا kernel انسٹال کیا ہے یا Omarchy کے kernel کو updates سے روک رکھا ہے، تو _Install > Gaming > Xbox Controllers_ Bluetooth سپورٹ شامل کرتا ہے جو صرف [Secure Boot](49-security.md#secure-boot) بند ہونے پر کام کرتی ہے۔ signed driver پر جانے کے لیے، صرف Omarchy کے kernel پر واپس جائیں، اسے update ہونے دیں، پھر `omarchy install gaming xbox-controllers` چلائیں۔
