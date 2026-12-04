# بازی

Omarchy فقط برای _بهره‌وری_ نیست، برای تفریح هم هست، و چه چیزی از بازی مفرح‌تر است؟ Omarchy با مجموعهٔ کاملی از گزینه‌های بازی عرضه می‌شود — Steam و RetroArch برای بازی‌های بومی و رترو، Epic Games Launcher، Battle.net، Lutris و Heroic برای فروشگاه‌هایی غیر از Steam، Moonlight برای استریم از رایانه، Xbox Cloud Gaming + NVIDIA GeForce NOW برای فضای ابری، به‌علاوهٔ Minecraft همیشگی.

به لطف کار باورنکردنی Valve روی [لایهٔ سازگاری Proton](https://en.wikipedia.org/wiki/Proton_(software))، حالا ده‌ها هزار بازی مدرن قابل‌بازی روی لینوکس وجود دارد. آه، و می‌دانستید که [Steam Deck](https://store.steampowered.com/steamdeck/) در واقع Arch را اجرا می‌کند!

همهٔ نصب‌کننده‌های بازی زیر _نصب > بازی_ در منوی Omarchy (`Super + Space`) قرار دارند. اگر زمانی خواستید یکی را لغو کنید، از _حذف > بازی_ استفاده کنید. Epic Games، Minecraft، NVIDIA GeForce NOW، Battle.net، Lutris و Heroic فقط روی دستگاه‌های x86 عرضه می‌شوند.

درحالی‌که یک بازی در焦点 است، نشانگر ماوس کنار می‌رود: پس از چند ثانیه بی‌حرکت ماندن پنهان می‌شود و وقتی ماوس را حرکت می‌دهید برمی‌گردد. وقتی با کنترلر بازی می‌کنید به کار می‌آید.

## Steam

[Steam](https://store.steampowered.com/) را با انتخاب _نصب > بازی > Steam_ از منوی Omarchy (`Super + Space`) نصب کنید.

پس از نصب آن، می‌توانید Steam را با `Super + Space` اجرا کنید.

توجه کنید که شروع شدن Steam ممکن است 10-20 ثانیه طول بکشد و هیچ بازخورد بصری از در حال بارگذاری بودن آن ارائه نمی‌دهد.

 ![gaming-steam](images/gaming-steam.webp)

## Epic Games

[Epic Games Launcher](https://launcher.epicgames.com/) را با انتخاب _نصب > بازی > Epic Games_ از منوی Omarchy (`Super + Space`) نصب کنید.

### Fortnite

Fortnite روی Omarchy در نسخهٔ بتای لینوکس Epic، روی رایانه‌های Intel و AMD با Secure Boot راه‌اندازی‌شده اجرا می‌شود:

1. [Secure Boot](48-security.md#secure-boot) را راه‌اندازی کنید.
2. Epic Games Launcher را نصب کنید، وارد شوید و Fortnite را نصب کنید.
3. Fortnite را شروع کنید و هر پیام Easy Anti-Cheat را دنبال کنید.

مسابقات هنوز در نسخهٔ بتای لینوکس در دسترس نیستند. [پرسش‌های متداول نسخهٔ بتای لینوکس Epic](https://onlineservices.epicgames.com/news/eac-linux-v2-brings-fortnite-to-linux-in-beta) را ببینید.

## RetroArch

[RetroArch](https://www.retroarch.com/) را با انتخاب _نصب > بازی > RetroArch_ از منوی Omarchy (`Super + Space`) نصب کنید. همراه با مجموعهٔ کامل هسته‌های libretro عرضه می‌شود، پس همهٔ سیستم‌های کلاسیک پوشش داده شده‌اند.

RetroArch از پیش به‌طور کامل با شیدر زیبای CRT Royale برای آن ظاهر رتروی بی‌نقص پیکربندی شده است. منوی آن غروب خورشید پیکسل‌آرتی روی یک شبکهٔ نئونی است که با رنگ‌های تم فعلی شما کشیده شده است، با تصویر جعبه در کنار هر بازی، پس از اینکه ROMهایتان را اسکن کردید. تم‌ها را عوض کنید و دفعهٔ بعد که RetroArch را شروع می‌کنید، منو هم دنبالش می‌آید.

برای شروع:

1. فایل‌های BIOS خود را در `~/Games/bios` و ROMهای خود را در `~/Games/roms` بریزید.
2. RetroArch را با `Super + Space` اجرا کنید و `retro` را تایپ کنید.
3. پوشهٔ `~/Games/roms` را اسکن کنید و آمادهٔ بازی هستید.

همچنین می‌توانید با _نصب > بازی > RetroArch Game Launcher_ به یک بازی موردعلاقه ورودی مخصوص خودش را در لانچر برنامه بدهید، که به شما اجازه می‌دهد یک هسته و یک ROM انتخاب کنید و مستقیم از `Super + Space` وارد بازی شوید.

 ![gaming-retroarch](images/gaming-retroarch.webp)

## Xbox Cloud Gaming

وب‌اپ Xbox Cloud Gaming را با انتخاب _نصب > بازی > Xbox Cloud Gaming_ از منوی Omarchy (`Super + Space`) نصب کنید. این «فقط» یک وب‌اپ برای این سرویس است، اما سریع شروع می‌شود و در 1080p عالی اجرا می‌شود.

جایی که این سرویس در دسترس است، Fortnite با یک حساب Microsoft به‌صورت رایگان استریم می‌شود و طرح‌های Game Pass با قابلیت بازی ابری بقیهٔ کاتالوگ را باز می‌کنند.

 ![gaming-xbox-cloud](images/gaming-xbox-cloud.webp)

## NVIDIA GeForce Now

سرویس بازی ابری [NVIDIA GeForce NOW](https://www.nvidia.com/en-us/geforce-now/) را با انتخاب _نصب > بازی > NVIDIA GeForce NOW_ از منوی Omarchy (`Super + Space`) نصب کنید. راه عالی دیگری برای بازی کردن عنوان‌هایی که به‌صورت بومی روی لینوکس در دسترس نیستند.

 ![gaming-geforce-now](images/gaming-geforce-now.webp)

## Minecraft

Minecraft را با انتخاب _نصب > بازی > Minecraft_ از منوی Omarchy (`Super + Space`) نصب کنید.

مانند Steam، توجه کنید که پس از ورود یا شروع، ممکن است مدتی طول بکشد تا صفحهٔ بعدی ظاهر شود و درحالی‌که منتظر هستید هیچ بازخوردی دریافت نمی‌کنید.

 ![gaming-minecraft](images/gaming-minecraft.webp)

## Xbox Controllers

کنترلرهای Xbox به‌راحتی کار می‌کنند. یکی را با کابل USB وصل کنید، یا آن را از طریق Bluetooth (`Super + Ctrl + B`) جفت کنید.

اگر یک کنترلر بی‌سیم پس از جفت شدن همچنان چشمک می‌زند، اگر _نصب > بازی > Xbox Controllers_ در منوی Omarchy (`Super + Space`) وجود دارد آن را اجرا کنید، سپس کنترلر را فراموش کنید و دوباره آن را جفت کنید. ممکن است لازم باشد دستگاه‌های Bluetooth دیگر را هم دوباره جفت کنید.

اگر کرنل دیگری نصب کرده‌اید یا کرنل Omarchy را از به‌روزرسانی‌ها عقب نگه داشته‌اید، _نصب > بازی > Xbox Controllers_ پشتیبانی Bluetooth را برای استفاده با Secure Boot خاموش اضافه می‌کند. برای تغییر به درایور امضاشده، فقط به کرنل Omarchy برگردید، اجازه دهید به‌روزرسانی شود، سپس `omarchy install gaming xbox-controllers` را اجرا کنید.

## Gaming Tools

MangoHud، Gamescope و GameMode را یکجا با انتخاب _نصب > بازی > Gaming Tools_ از منوی Omarchy (`Super + Space`) نصب کنید. آن‌ها را از گزینه‌های اجرای یک بازی در Steam یا لانچر دیگری استفاده کنید: `MANGOHUD=1 %command%` یک روکش با FPS و زمان فریم نشان می‌دهد، `gamemoderun %command%` به بازی اولویت CPU می‌دهد و `gamescope -f -- %command%` آن را در میکروکامپوزیتور مخصوص خودش اجرا می‌کند. پس از نصب از سیستم خارج شوید و دوباره وارد شوید تا GameMode بتواند تقویت‌های اولویت خود را اعمال کند.

## Moonlight (استریم بازی از رایانه)

[کلاینت Moonlight](https://github.com/moonlight-stream/moonlight-qt) را با انتخاب _نصب > بازی > Moonlight_ از منوی Omarchy (`Super + Space`) نصب کنید، و می‌توانید بازی‌ها را از یک رایانهٔ Windows که [Sunshine](https://app.lizardbyte.dev/Sunshine/) را اجرا می‌کند استریم کنید.

اگر هر دو دستگاه سیمی باشند، استریم حس محلی بودن می‌دهد. وضوح بومی، 120Hz و حداکثر بیت‌ریت را تنظیم کنید و می‌توانید بازی‌های فقط-Windows مانند Valorant یا Call of Duty را از دسکتاپ Omarchy خود بازی کنید.

همچنین می‌توانید با اجرای `omarchy install service sunshine` یک دستگاه Omarchy را به میزبان تبدیل کنید، که Sunshine را نصب می‌کند و پورت‌های استریم Moonlight را برای LAN و Tailscale شما باز می‌کند.

## Battle.net

[Battle.net](https://eu.shop.battle.net/en-us) را با انتخاب _نصب > بازی > Battle.net_ از منوی Omarchy (`Super + Space`) نصب کنید. این به شما عنوان‌هایی مانند Diablo، Starcraft و World of Warcraft را به‌صورت نصبی مستقل در حال اجرا تحت GE-Proton می‌دهد — بدون نیاز به Steam، Lutris یا Heroic.

 ![gaming-starcraft](images/gaming-starcraft.webp)

## Lutris (بازی‌های Windows)

[Lutris](https://lutris.net/) را با انتخاب _نصب > بازی > Lutris_ از منوی Omarchy (`Super + Space`) نصب کنید. Lutris راه بازی کردن بازی‌های Windows از فروشگاه‌هایی مانند EA و Ubisoft Connect است که نصب‌کنندهٔ مخصوص خودشان را در بالا ندارند.

نصب کمی ناجور است و گاهی به نظر می‌رسد هیچ اتفاقی نمی‌افتد — فقط صبور باشید، در پس‌زمینه در حال کار است.

## Heroic Launcher

[Heroic Launcher](https://heroicgameslauncher.com/) را با انتخاب _نصب > بازی > Heroic Launcher_ از منوی Omarchy (`Super + Space`) نصب کنید. Heroic یک لانچر متن‌باز برای بازی‌های GOG و Amazon Prime Gaming است و می‌تواند کتابخانهٔ Epic Games شما را هم اجرا کند.

مانند Lutris، هنگام نصب بازی‌ها ممکن است کند و ناجور حس شود. به آن زمان بدهید.
