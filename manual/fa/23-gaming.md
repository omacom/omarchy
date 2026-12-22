# گیمینگ

Omarchy فقط برای _pRoDUcTiVItY_ نیست، برای تفریح هم هست، و چه چیزی از گیمینگ مفرح‌تر است؟ به لطف کار باورنکردنی Valve روی [لایه سازگاری Proton](https://en.wikipedia.org/wiki/Proton_(software))، که به بازی‌های Windows اجازه می‌دهد روی Linux اجرا شوند، حالا ده‌ها هزار بازی مدرن قابل‌بازی اینجا وجود دارد. اوه، و می‌دانستید که [Steam Deck](https://store.steampowered.com/steamdeck/) در واقع Arch را اجرا می‌کند!

هر نصب‌کننده گیمینگ زیر _Install > Gaming_ در منوی Omarchy (`Super + Space`) قرار دارد، و _Remove > Gaming_ هرکدام از آن‌ها را حذف می‌کند. بعد از نصب، هرکدام را مثل هر اپ دیگری با تایپ کردن نامش همان‌جا اجرا می‌کنید.

| نصب‌کننده | کاربردش | دستگاه‌ها |
| --- | --- | --- |
| [Steam](#steam) | کتابخانه Steam شما، با بازی‌های Windows که از طریق Proton اجرا می‌شوند | همه |
| [Epic Games](#epic-games) | لانچر Epic Games، از جمله Fortnite | فقط x86 |
| [Battle.net](#battlenet) | Diablo، Starcraft، World of Warcraft | فقط x86 |
| [Lutris](#lutris-windows-games) | بازی‌های Windows از فروشگاه‌هایی مثل EA و Ubisoft Connect | فقط x86 |
| [Heroic Launcher](#heroic-launcher) | GOG، Amazon Prime Gaming و کتابخانه Epic شما | فقط x86 |
| [RetroArch](#retroarch) | شبیه‌سازی سیستم‌های کلاسیک | همه |
| [Minecraft](#minecraft) | Minecraft | فقط x86 |
| [Xbox Cloud Gaming](#xbox-cloud-gaming) | استریم ابری از Microsoft | همه |
| [NVIDIA GeForce NOW](#nvidia-geforce-now) | استریم ابری از NVIDIA | فقط x86 |
| [Moonlight](#moonlight-game-streaming-from-a-pc) | استریم از رایانه گیمینگ خودتان | همه |
| [Gaming Tools](#gaming-tools) | MangoHud، Gamescope و GameMode | همه |
| [Xbox Controllers](#xbox-controllers) | راه‌حلی برای کنترلرهای بی‌سیمی که جفت نمی‌شوند | همه |

وقتی یک بازی در فوکوس است، نشانگر ماوس کنار می‌رود: بعد از چند ثانیه بی‌حرکت ماندن پنهان می‌شود و وقتی ماوس را حرکت می‌دهید برمی‌گردد. وقتی با کنترلر بازی می‌کنید حسابی به کار می‌آید.

## Steam

[Steam](https://store.steampowered.com/) را با _Install > Gaming > Steam_ نصب کنید.

توجه کنید که Steam ممکن است 10-20 ثانیه طول بکشد تا اجرا شود، و هیچ بازخورد بصری‌ای از در حال بارگذاری بودنش ارائه نمی‌دهد.

![فروشگاه Steam در حال اجرا روی Omarchy](images/gaming-steam.webp)

## Epic Games

[لانچر Epic Games](https://launcher.epicgames.com/) را با _Install > Gaming > Epic Games_ نصب کنید.

### Fortnite

Fortnite روی Omarchy در نسخه بتای لینوکس Epic اجرا می‌شود، روی رایانه‌های Intel و AMD که Secure Boot روی آن‌ها راه‌اندازی شده است:

1. [Secure Boot](49-security.md#secure-boot) را راه‌اندازی کنید.
2. لانچر Epic Games را نصب کنید، وارد شوید و Fortnite را نصب کنید.
3. Fortnite را اجرا کنید و هر درخواستی از Easy Anti-Cheat را دنبال کنید.

مسابقات هنوز در نسخه بتای لینوکس در دسترس نیستند. [پرسش‌های متداول نسخه بتای لینوکس Epic](https://onlineservices.epicgames.com/news/eac-linux-v2-brings-fortnite-to-linux-in-beta) را ببینید.

## Battle.net

[Battle.net](https://eu.shop.battle.net/en-us) را با _Install > Gaming > Battle.net_ نصب کنید. این به شما عناوینی مثل Diablo، Starcraft و World of Warcraft را به‌صورت یک نصب مستقل می‌دهد که زیر GE-Proton (یک بیلد جامعه‌کاربری از Proton) اجرا می‌شود، پس نیازی به Steam، Lutris یا Heroic نیست.

![StarCraft در حال اجرا از طریق Battle.net](images/gaming-starcraft.webp)

## Lutris (بازی‌های Windows)

[Lutris](https://lutris.net/) را با _Install > Gaming > Lutris_ نصب کنید. Lutris راه بازی کردن بازی‌های Windows از فروشگاه‌هایی مثل EA و Ubisoft Connect است که اینجا نصب‌کننده مخصوص خودشان را ندارند.

نصب کمی ناجور است و گاهی به نظر می‌رسد هیچ اتفاقی نمی‌افتد. فقط صبور باشید، در پس‌زمینه دارد کار می‌کند.

## Heroic Launcher

[Heroic Launcher](https://heroicgameslauncher.com/) را با _Install > Gaming > Heroic Launcher_ نصب کنید. Heroic یک لانچر متن‌باز برای بازی‌های GOG و Amazon Prime Gaming است و می‌تواند کتابخانه Epic Games شما را هم اجرا کند.

مثل Lutris، موقع نصب بازی‌ها ممکن است کند و ناجور حس شود. به آن وقت بدهید.

## RetroArch

[RetroArch](https://www.retroarch.com/) را با _Install > Gaming > RetroArch_ نصب کنید. با مجموعه کامل هسته‌های libretro (خود شبیه‌سازها) می‌آید، پس همه سیستم‌های کلاسیک پوشش داده شده‌اند.

RetroArch به‌طور کامل با شیدر زیبای CRT Royale از پیش پیکربندی شده است تا آن ظاهر رتروی بی‌نقص را بدهد. منوی آن غروبی پیکسل‌آرتی روی یک شبکه نئونی است که با رنگ‌های تم فعلی شما کشیده شده، با کاور بازی در کنار هر بازی وقتی ROMهایتان را اسکن کرده باشید. تم را عوض کنید و منو دفعه بعدی که RetroArch را اجرا می‌کنید از آن پیروی می‌کند.

برای شروع:

1. فایل‌های BIOS خود را در `~/Games/bios` و ROMهایتان را در `~/Games/roms` بیندازید.
2. با فشردن `Super + Space` و تایپ `retro`، RetroArch را اجرا کنید.
3. دایرکتوری `~/Games/roms` را اسکن کنید و آماده بازی هستید.

همچنین می‌توانید به یک بازی محبوبتان ورودی مخصوص خودش را در منوی Omarchy بدهید با _Install > Gaming > RetroArch Game Launcher_، که به شما اجازه می‌دهد یک هسته و یک ROM انتخاب کنید و مستقیم از `Super + Space` وارد بازی شوید.

![یک بازی آرکید در حال اجرا در RetroArch با فیلتر CRT](images/gaming-retroarch.webp)

## Minecraft

Minecraft را با _Install > Gaming > Minecraft_ نصب کنید.

مثل Steam، ممکن است بعد از وارد شدن یا اجرا شدن مدتی طول بکشد تا صفحه بعدی ظاهر شود، و در مدتی که منتظرید هیچ بازخوردی نخواهید گرفت.

![لانچر Minecraft](images/gaming-minecraft.webp)

## Xbox Cloud Gaming

وب‌اپ Xbox Cloud Gaming را با _Install > Gaming > Xbox Cloud Gaming_ نصب کنید. این «فقط» یک وب‌اپ برای این سرویس است، اما سریع اجرا می‌شود و در 1080p عالی کار می‌کند.

جایی که این سرویس در دسترس است، Fortnite با یک حساب Microsoft به‌صورت رایگان استریم می‌شود، و پلن‌های Game Pass با بازی ابری بقیه کاتالوگ را باز می‌کنند.

![کتابخانه Xbox Cloud Gaming](images/gaming-xbox-cloud.webp)

## NVIDIA GeForce NOW

سرویس بازی ابری [NVIDIA GeForce NOW](https://www.nvidia.com/en-us/geforce-now/) را با _Install > Gaming > NVIDIA GeForce NOW_ نصب کنید. یک راه عالی دیگر برای بازی کردن عناوینی که به‌صورت بومی روی Linux در دسترس نیستند.

![کتابخانه بازی NVIDIA GeForce NOW](images/gaming-geforce-now.webp)

## Moonlight (استریم بازی از یک رایانه)

[کلاینت Moonlight](https://github.com/moonlight-stream/moonlight-qt) را با _Install > Gaming > Moonlight_ نصب کنید، و می‌توانید بازی‌ها را از یک رایانه Windows که [Sunshine](https://app.lizardbyte.dev/Sunshine/) را اجرا می‌کند استریم کنید.

اگر هر دو دستگاه سیمی باشند، استریم مثل اجرای محلی حس می‌شود. وضوح بومی، 120Hz و حداکثر بیت‌ریت را تنظیم کنید، و می‌توانید بازی‌های فقط-Windows مثل Valorant یا Call of Duty را از دسکتاپ Omarchy خودتان بازی کنید.

همچنین می‌توانید با اجرای `omarchy install service sunshine` یک دستگاه Omarchy را به میزبان تبدیل کنید، که Sunshine را نصب می‌کند و پورت‌های استریم Moonlight را برای LAN و Tailscale شما باز می‌کند.

## Gaming Tools

MangoHud، Gamescope و GameMode را یک‌جا با _Install > Gaming > Gaming Tools_ نصب کنید. از آن‌ها در گزینه‌های اجرای یک بازی در Steam یا لانچر دیگری استفاده می‌کنید:

| گزینه اجرا | چه کاری انجام می‌دهد |
| --- | --- |
| `MANGOHUD=1 %command%` | یک اورلی با FPS و زمان فریم‌ها نشان می‌دهد |
| `gamemoderun %command%` | به بازی اولویت CPU می‌دهد |
| `gamescope -f -- %command%` | بازی را تمام‌صفحه در کامپوزیتور کوچک خودش اجرا می‌کند، جدا از دسکتاپ |

بعد از نصب از سیستم خارج شوید و دوباره وارد شوید تا GameMode بتواند افزایش‌های اولویتش را اعمال کند.

## لپ‌تاپ‌هایی با دو GPU

بعضی لپ‌تاپ‌های گیمینگ، مثل ASUS ROG Zephyrus G14، هم یک GPU مجتمع کم‌مصرف دارند و هم یک GPU اختصاصی برای بازی‌ها. روی آن‌ها، منوی Omarchy یک سوییچ زیر _Trigger > Hardware_ (`Super + Ctrl + H`) دارد:

- _Switch to iGPU_ فقط از GPU مجتمع استفاده می‌کند و GPU اختصاصی را خاموش نگه می‌دارد. این همان گزینه برای عمر باتری است.
- _Switch to dGPU_ به حالت هیبریدی برمی‌گردد، جایی که GPU اختصاصی برای بازی‌ها در دسترس است.

فقط آن گزینه‌ای نشان داده می‌شود که در حال حاضر در آن نیستید. انتخابش از شما تأیید می‌خواهد، بعد ریبوت می‌کند، چون تغییر فقط روی یک اجرای تازه اعمال می‌شود. بار اول، ابزار `supergfxctl` را هم که این جابه‌جایی را انجام می‌دهد نصب می‌کند.

از ترمینال، `omarchy device gpu hybrid` همان کار را می‌کند. روی دستگاهی با یک GPU، این ورودی اصلاً در منو نیست.

## Xbox Controllers

کنترلرهای Xbox همین‌طوری کار می‌کنند. یکی را با کابل USB وصل کنید، یا روی Bluetooth (`Super + Ctrl + B`) جفتش کنید.

اگر یک کنترلر بی‌سیم بعد از جفت شدن همچنان چشمک می‌زند، اگر _Install > Gaming > Xbox Controllers_ آنجا هست اجرایش کنید، بعد کنترلر را فراموش کنید و دوباره جفتش کنید. شاید لازم باشد دستگاه‌های Bluetooth دیگر را هم دوباره جفت کنید.

اگر کرنل دیگری نصب کرده‌اید یا کرنل Omarchy را از به‌روزرسانی‌ها نگه داشته‌اید، _Install > Gaming > Xbox Controllers_ پشتیبانی Bluetoothی اضافه می‌کند که فقط با خاموش بودن [Secure Boot](49-security.md#secure-boot) کار می‌کند. برای سوییچ به درایور امضاشده، فقط به کرنل Omarchy برگردید، بگذارید به‌روزرسانی شود، بعد `omarchy install gaming xbox-controllers` را اجرا کنید.
