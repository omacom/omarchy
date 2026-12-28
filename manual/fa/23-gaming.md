# بازی

Omarchy فقط برای _pRoDUcTiVItY_ نیست، برای سرگرمی هم هست، و چه چیزی از بازی سرگرم‌کننده‌تر است؟ به لطف کار شگفت‌انگیز Valve روی [لایه سازگاری Proton](https://en.wikipedia.org/wiki/Proton_(software)) که اجازه می‌دهد بازی‌های Windows روی Linux اجرا شوند، حالا ده‌ها هزار بازی مدرن قابل‌بازی اینجا وجود دارد. اوه، و می‌دانستی که [Steam Deck](https://store.steampowered.com/steamdeck/) در واقع Arch را اجرا می‌کند؟

همه نصب‌کننده‌های بازی زیر بخش _نصب > بازی_ در منوی Omarchy (`Super + Space`) قرار دارند، و _حذف > بازی_ هر کدام از آن‌ها را لغو می‌کند. پس از نصب، هر کدام را مثل هر برنامه دیگری با تایپ کردن نامش همان‌جا اجرا می‌کنی.

| نصب‌کننده | برای چه کاری است | دستگاه‌ها |
| --- | --- | --- |
| [Steam](#steam) | کتابخانه Steam تو، با بازی‌های Windows که از طریق Proton اجرا می‌شوند | همه |
| [Epic Games](#epic-games) | Epic Games Launcher، از جمله Fortnite | فقط x86 |
| [Battle.net](#battlenet) | Diablo، Starcraft، World of Warcraft | فقط x86 |
| [Lutris](#lutris-windows-games) | بازی‌های Windows از فروشگاه‌هایی مثل EA و Ubisoft Connect | فقط x86 |
| [Heroic Launcher](#heroic-launcher) | GOG، Amazon Prime Gaming و کتابخانه Epic تو | فقط x86 |
| [RetroArch](#retroarch) | شبیه‌سازی سیستم‌های کلاسیک | همه |
| [Minecraft](#minecraft) | Minecraft | فقط x86 |
| [Xbox Cloud Gaming](#xbox-cloud-gaming) | استریم ابری از Microsoft | همه |
| [NVIDIA GeForce NOW](#nvidia-geforce-now) | استریم ابری از NVIDIA | فقط x86 |
| [Moonlight](#moonlight-game-streaming-from-a-pc) | استریم از رایانه بازی خودت | همه |
| [Xbox Controllers](#xbox-controllers) | راه‌حلی برای کنترلرهای بی‌سیمی که جفت نمی‌شوند | همه |

وقتی یک بازی فوکوس دارد، نشانگر ماوس کنار می‌رود: بعد از چند ثانیه بی‌حرکت ماندن پنهان می‌شود و وقتی ماوس را حرکت می‌دهی، برمی‌گردد. وقتی با کنترلر بازی می‌کنی، به درد می‌خورد.

## Steam

[Steam](https://store.steampowered.com/) را با _نصب > بازی > Steam_ نصب کن.

توجه کن که راه‌اندازی Steam می‌تواند 10-20 ثانیه طول بکشد و هیچ بازخورد دیداری‌ای از در حال بارگذاری بودنش ارائه نمی‌دهد.

![فروشگاه Steam در حال اجرا روی Omarchy](images/gaming-steam.webp)

## Epic Games

[Epic Games Launcher](https://launcher.epicgames.com/) را با _نصب > بازی > Epic Games_ نصب کن.

### Fortnite

Fortnite در بتای Linux اپیک، روی رایانه‌های Intel و AMD با Secure Boot راه‌اندازی‌شده، روی Omarchy اجرا می‌شود:

1. [Secure Boot](49-security.md#secure-boot) را راه‌اندازی کن.
2. Epic Games Launcher را نصب کن، وارد حسابت شو و Fortnite را نصب کن.
3. Fortnite را اجرا کن و هر دستور Easy Anti-Cheat را که می‌آید دنبال کن.

مسابقات هنوز در بتای Linux در دسترس نیستند. [پرسش‌های متداول بتای Linux اپیک](https://onlineservices.epicgames.com/news/eac-linux-v2-brings-fortnite-to-linux-in-beta) را ببین.

## Battle.net

[Battle.net](https://eu.shop.battle.net/en-us) را با _نصب > بازی > Battle.net_ نصب کن. این کار عناوینی مثل Diablo، Starcraft و World of Warcraft را به‌صورت یک نصب مستقل در اختیارت می‌گذارد که زیر GE-Proton (یک نسخه جامعه‌کاربری از Proton) اجرا می‌شود، پس نیازی به Steam، Lutris یا Heroic نیست.

![StarCraft در حال اجرا از طریق Battle.net](images/gaming-starcraft.webp)

## Lutris (بازی‌های Windows)

[Lutris](https://lutris.net/) را با _نصب > بازی > Lutris_ نصب کن. Lutris راه بازی کردن بازی‌های Windows از فروشگاه‌هایی مثل EA و Ubisoft Connect است که اینجا نصب‌کننده خودشان را ندارند.

نصب کمی ناجور است و گاهی به نظر می‌رسد هیچ اتفاقی نمی‌افتد. فقط صبور باش، در پس‌زمینه در حال کار است.

## Heroic Launcher

[Heroic Launcher](https://heroicgameslauncher.com/) را با _نصب > بازی > Heroic Launcher_ نصب کن. Heroic یک لانچر متن‌باز برای بازی‌های GOG و Amazon Prime Gaming است و می‌تواند کتابخانه Epic Games تو را هم اجرا کند.

مثل Lutris، هنگام نصب بازی‌ها می‌تواند کند و ناجور حس شود. به آن وقت بده.

## RetroArch

[RetroArch](https://www.retroarch.com/) را با _نصب > بازی > RetroArch_ نصب کن. این برنامه با مجموعه کامل هسته‌های libretro (خود شبیه‌سازها) می‌آید، پس همه سیستم‌های کلاسیک پوشش داده شده‌اند.

RetroArch از پیش به‌طور کامل با شیدر زیبای CRT Royale برای آن ظاهر رتروی بی‌نقص پیکربندی شده است. منوی آن یک غروب پیکسل‌آرت روی یک شبکه نئونی است که با رنگ‌های تم فعلی تو کشیده شده، و وقتی ROMهایت را اسکن کرده‌ای، کنار هر بازی تصویر جعبه آن قرار می‌گیرد. تم را عوض کن و منو دفعه بعدی که RetroArch را اجرا می‌کنی، از آن پیروی می‌کند.

برای شروع:

1. فایل‌های BIOS خودت را در `~/Games/bios` و ROMهایت را در `~/Games/roms` بینداز.
2. RetroArch را با فشردن `Super + Space` و تایپ کردن `retro` اجرا کن.
3. پوشه `~/Games/roms` را اسکن کن و آماده بازی هستی.

همچنین می‌توانی با _نصب > بازی > RetroArch Game Launcher_ به یک بازی موردعلاقه ورودی مخصوص خودش را در منوی Omarchy بدهی؛ این به تو اجازه می‌دهد یک هسته و یک ROM انتخاب کنی و مستقیم از `Super + Space` وارد بازی شوی.

![یک بازی آرکید در حال اجرا در RetroArch با فیلتر CRT](images/gaming-retroarch.webp)

## Minecraft

Minecraft را با _نصب > بازی > Minecraft_ نصب کن.

مثل Steam، بعد از ورود یا راه‌اندازی، ممکن است تا ظاهر شدن صفحه بعدی مدتی طول بکشد و در حالی که منتظری، هیچ بازخوردی دریافت نمی‌کنی.

![لانچر Minecraft](images/gaming-minecraft.webp)

## Xbox Cloud Gaming

برنامه وب Xbox Cloud Gaming را با _نصب > بازی > Xbox Cloud Gaming_ نصب کن. این «فقط» یک برنامه وب برای این سرویس است، اما سریع اجرا می‌شود و در 1080p عالی کار می‌کند.

هرجا این سرویس در دسترس باشد، Fortnite با یک حساب Microsoft به‌صورت رایگان استریم می‌شود و طرح‌های Game Pass با بازی ابری بقیه کاتالوگ را باز می‌کنند.

![کتابخانه Xbox Cloud Gaming](images/gaming-xbox-cloud.webp)

## NVIDIA GeForce NOW

سرویس بازی ابری [NVIDIA GeForce NOW](https://www.nvidia.com/en-us/geforce-now/) را با _نصب > بازی > NVIDIA GeForce NOW_ نصب کن. راه عالی دیگری برای بازی کردن عناوینی که به‌صورت بومی روی Linux در دسترس نیستند.

![کتابخانه بازی NVIDIA GeForce NOW](images/gaming-geforce-now.webp)

## Moonlight (استریم بازی از یک PC)

[کلاینت Moonlight](https://github.com/moonlight-stream/moonlight-qt) را با _نصب > بازی > Moonlight_ نصب کن تا بتوانی بازی‌ها را از یک رایانه Windows که [Sunshine](https://app.lizardbyte.dev/Sunshine/) را اجرا می‌کند، استریم کنی.

اگر هر دو دستگاه با سیم متصل باشند، استریم حس محلی بودن می‌دهد. وضوح بومی، 120Hz و حداکثر نرخ بیت را تنظیم کن تا بتوانی بازی‌های فقط Windows مثل Valorant یا Call of Duty را از دسکتاپ Omarchy خودت بازی کنی.

همچنین می‌توانی با اجرای `omarchy install service sunshine` یک دستگاه Omarchy را به میزبان تبدیل کنی؛ این کار Sunshine را نصب می‌کند و پورت‌های استریم Moonlight را برای LAN و Tailscale تو باز می‌کند.

## لپ‌تاپ‌هایی با دو GPU

بعضی لپ‌تاپ‌های بازی، مثل ASUS ROG Zephyrus G14، هم یک GPU مجتمع کم‌مصرف دارند و هم یک GPU اختصاصی برای بازی‌ها. در آن‌ها، منوی Omarchy یک کلید زیر _Trigger > Hardware_ دارد (`Super + Ctrl + H`):

- _رفتن به iGPU_ فقط از GPU مجتمع استفاده می‌کند و GPU اختصاصی را خاموش نگه می‌دارد. این همان گزینه‌ای است برای عمر باتری.
- _رفتن به dGPU_ به حالت ترکیبی برمی‌گردد، جایی که GPU اختصاصی برای بازی‌ها در دسترس است.

فقط گزینه‌ای نشان داده می‌شود که الان در آن نیستی. انتخاب آن از تو تأیید می‌خواهد و بعد راه‌اندازی مجدد می‌کند، چون این تغییر فقط در یک شروع تازه اعمال می‌شود. بار اول، ابزار `supergfxctl` را هم که این جابه‌جایی را انجام می‌دهد نصب می‌کند.

از ترمینال، `omarchy device gpu hybrid` همان کار را می‌کند. در دستگاهی با یک GPU، این ورودی اصلاً در منو نیست.

## Xbox Controllers

کنترلرهای Xbox بدون دردسر کار می‌کنند. یکی را با کابل USB وصل کن یا آن را از طریق Bluetooth جفت کن (`Super + Ctrl + B`).

اگر یک کنترلر بی‌سیم بعد از جفت شدن همچنان چشمک می‌زند، اگر _نصب > بازی > Xbox Controllers_ آنجا هست آن را اجرا کن، بعد کنترلر را فراموش کن و دوباره جفتش کن. شاید لازم باشد دستگاه‌های Bluetooth دیگر را هم دوباره جفت کنی.

اگر کرنل دیگری نصب کرده‌ای یا کرنل Omarchy را از به‌روزرسانی‌ها عقب نگه داشته‌ای، _نصب > بازی > Xbox Controllers_ پشتیبانی Bluetooth را اضافه می‌کند که فقط با [Secure Boot](49-security.md#secure-boot) خاموش کار می‌کند. برای رفتن به درایور امضاشده، فقط به کرنل Omarchy برگرد، بگذار به‌روز شود، بعد `omarchy install gaming xbox-controllers` را اجرا کن.
