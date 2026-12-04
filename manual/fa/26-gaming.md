# بازی

Omarchy فقط برای _pRoDUcTiVItY_ نیست، برای تفریح هم هست، و چه چیزی از بازی کردن سرگرم‌کننده‌تر است؟ Omarchy با یک مجموعهٔ کامل از گزینه‌های بازی عرضه می‌شود — Steam و RetroArch برای بازی‌های بومی و رترو، Epic Games Launcher و Battle.net و Lutris و Heroic برای فروشگاه‌های غیر از Steam، Moonlight برای استریم از PC، Xbox Cloud Gaming + NVIDIA GeForce NOW برای بازی ابری، به‌علاوهٔ Minecraft همیشگی.

به لطف کار باورنکردنی Valve روی [لایهٔ سازگاری proton](https://en.wikipedia.org/wiki/Proton_(software))، حالا ده‌ها هزار بازی مدرن قابل‌بازی روی Linux وجود دارد. اوه، و می‌دانستید که [Steam Deck](https://store.steampowered.com/steamdeck/) در واقع Arch را اجرا می‌کند!

همهٔ نصب‌کننده‌های بازی زیر _نصب > بازی_ در منوی Omarchy (`Super + Space`) قرار دارند. اگر زمانی خواستید یکی را لغو کنید، از _حذف > بازی_ استفاده کنید. Epic Games و Minecraft و NVIDIA GeForce NOW و Battle.net و Lutris و Heroic فقط روی ماشین‌های x86 ارائه می‌شوند.

وقتی یک بازی در فوکوس است، نشانگر ماوس کنار می‌رود: پس از چند ثانیه بی‌حرکت ماندن پنهان می‌شود و وقتی ماوس را حرکت می‌دهید برمی‌گردد. وقتی با کنترلر بازی می‌کنید به کار می‌آید.

## Steam

[Steam](https://store.steampowered.com/) را با انتخاب _نصب > بازی > Steam_ از منوی Omarchy (`Super + Space`) نصب کنید.

پس از نصب آن، می‌توانید Steam را با `Super + Space` اجرا کنید.

توجه داشته باشید که Steam ممکن است 10-20 ثانیه طول بکشد تا راه‌اندازی شود و هیچ بازخورد بصری از در حال بارگیری بودن آن ارائه نمی‌کند.

 ![gaming-steam](images/gaming-steam.webp)

## Epic Games

[Epic Games Launcher](https://launcher.epicgames.com/) را با انتخاب _نصب > بازی > Epic Games_ از منوی Omarchy (`Super + Space`) نصب کنید.

### Fortnite

Fortnite روی Omarchy در نسخهٔ بتای Linux شرکت Epic، روی PCهای Intel و AMD که Secure Boot در آن‌ها راه‌اندازی شده است، اجرا می‌شود:

1. [Secure Boot](48-security.md#secure-boot) را راه‌اندازی کنید.
2. Epic Games Launcher را نصب کنید، وارد شوید و Fortnite را نصب کنید.
3. Fortnite را شروع کنید و هر درخواست Easy Anti-Cheat را دنبال کنید.

تورنمنت‌ها هنوز در نسخهٔ بتای Linux در دسترس نیستند. [پرسش‌های متداول نسخهٔ بتای Linux شرکت Epic](https://onlineservices.epicgames.com/news/eac-linux-v2-brings-fortnite-to-linux-in-beta) را ببینید.

## RetroArch

[RetroArch](https://www.retroarch.com/) را با انتخاب _نصب > بازی > RetroArch_ از منوی Omarchy (`Super + Space`) نصب کنید. این برنامه با مجموعهٔ کامل هسته‌های libretro عرضه می‌شود، پس همهٔ سیستم‌های کلاسیک پوشش داده شده‌اند.

RetroArch از پیش به‌طور کامل با شیدر زیبای CRT Royale برای آن ظاهر رتروی بی‌نقص پیکربندی شده است. منوی آن غروب خورشیدی با هنر پیکسلی روی یک شبکهٔ نئونی است که با رنگ‌های تم فعلی شما کشیده شده است، و وقتی ROMهای خود را اسکن کردید، کنار هر بازی تصویر جلد آن قرار می‌گیرد. تم‌ها را عوض کنید و منو دفعهٔ بعد که RetroArch را شروع می‌کنید از آن پیروی می‌کند.

برای شروع:

1. فایل‌های BIOS خود را در `~/Games/bios` و ROMهای خود را در `~/Games/roms` بگذارید.
2. RetroArch را با `Super + Space` و تایپ کردن `retro` اجرا کنید.
3. دایرکتوری `~/Games/roms` را اسکن کنید و آمادهٔ بازی هستید.

همچنین می‌توانید با _نصب > بازی > RetroArch Game Launcher_ به یک بازی موردعلاقه ورودی خودش را در اجراکنندهٔ برنامه بدهید؛ این به شما امکان می‌دهد یک هسته و یک ROM انتخاب کنید و مستقیم از `Super + Space` وارد بازی شوید.

 ![gaming-retroarch](images/gaming-retroarch.webp)

## Xbox Cloud Gaming

برنامهٔ وب Xbox Cloud Gaming را با انتخاب _نصب > بازی > Xbox Cloud Gaming_ از منوی Omarchy (`Super + Space`) نصب کنید. این «فقط» یک برنامهٔ وب برای این سرویس است، اما سریع شروع می‌شود و در 1080p عالی اجرا می‌شود.

جایی که این سرویس در دسترس است، Fortnite به‌صورت رایگان با یک حساب Microsoft استریم می‌شود و طرح‌های Game Pass دارای بازی ابری بقیهٔ کاتالوگ را باز می‌کنند.

 ![gaming-xbox-cloud](images/gaming-xbox-cloud.webp)

## NVIDIA GeForce Now

سرویس بازی ابری [NVIDIA GeForce NOW](https://www.nvidia.com/en-us/geforce-now/) را با انتخاب _نصب > بازی > NVIDIA GeForce NOW_ از منوی Omarchy (`Super + Space`) نصب کنید. راه عالی دیگری برای بازی کردن عناوینی که به‌صورت بومی روی Linux در دسترس نیستند.

 ![gaming-geforce-now](images/gaming-geforce-now.webp)

## Minecraft

Minecraft را با انتخاب _نصب > بازی > Minecraft_ از منوی Omarchy (`Super + Space`) نصب کنید.

مانند Steam، توجه داشته باشید که پس از ورود یا راه‌اندازی، ممکن است مدتی طول بکشد تا صفحهٔ بعدی ظاهر شود و در مدت انتظار هیچ بازخوردی دریافت نمی‌کنید.

 ![gaming-minecraft](images/gaming-minecraft.webp)

## کنترلرهای Xbox

کنترلرهای Xbox به‌راحتی کار می‌کنند. یکی را با کابل USB وصل کنید یا از طریق Bluetooth (`Super + Ctrl + B`) آن را جفت کنید.

اگر یک کنترلر بی‌سیم پس از جفت‌شدن همچنان چشمک می‌زند، اگر _نصب > بازی > کنترلرهای Xbox_ در آنجا وجود دارد آن را از منوی Omarchy (`Super + Space`) اجرا کنید، سپس کنترلر را فراموش کنید و دوباره آن را جفت کنید. شاید لازم باشد دستگاه‌های Bluetooth دیگر را هم دوباره جفت کنید.

اگر کرنل دیگری نصب کرده‌اید یا کرنل Omarchy را از به‌روزرسانی‌ها عقب نگه داشته‌اید، _نصب > بازی > کنترلرهای Xbox_ پشتیبانی Bluetooth را برای استفاده با Secure Boot خاموش اضافه می‌کند. برای تغییر به درایور امضاشده، فقط به کرنل Omarchy برگردید، بگذارید به‌روزرسانی شود، سپس `omarchy install gaming xbox-controllers` را اجرا کنید.

## Moonlight (استریم بازی از یک PC)

[کلاینت Moonlight](https://github.com/moonlight-stream/moonlight-qt) را با انتخاب _نصب > بازی > Moonlight_ از منوی Omarchy (`Super + Space`) نصب کنید، و می‌توانید بازی‌ها را از یک PC دارای Windows که [Sunshine](https://app.lizardbyte.dev/Sunshine/) را اجرا می‌کند استریم کنید.

اگر هر دو ماشین با سیم متصل باشند، استریم حس محلی بودن می‌دهد. وضوح بومی، 120Hz و حداکثر بیت‌ریت را تنظیم کنید و می‌توانید بازی‌های فقط-Windows مانند Valorant یا Call of Duty را از دسکتاپ Omarchy خود بازی کنید.

همچنین می‌توانید با اجرای `omarchy install service sunshine` یک ماشین Omarchy را به میزبان تبدیل کنید؛ این Sunshine را نصب می‌کند و پورت‌های استریم Moonlight را برای LAN و Tailscale شما باز می‌کند.

## Battle.net

[Battle.net](https://eu.shop.battle.net/en-us) را با انتخاب _نصب > بازی > Battle.net_ از منوی Omarchy (`Super + Space`) نصب کنید. این بازی‌هایی مانند Diablo و Starcraft و World of Warcraft را به‌صورت یک نصب مستقل که زیر GE-Proton اجرا می‌شود در اختیار شما می‌گذارد — نیازی به Steam یا Lutris یا Heroic نیست.

 ![gaming-starcraft](images/gaming-starcraft.webp)

## Lutris (بازی‌های Windows)

[Lutris](https://lutris.net/) را با انتخاب _نصب > بازی > Lutris_ از منوی Omarchy (`Super + Space`) نصب کنید. Lutris راه بازی کردن بازی‌های Windows از فروشگاه‌هایی مانند EA و Ubisoft Connect است که نصب‌کنندهٔ خودشان را در بالا ندارند.

نصب کمی ناجور است و گاهی به نظر می‌رسد هیچ اتفاقی نمی‌افتد — فقط صبور باشید، در پس‌زمینه در حال کار است.

## Heroic Launcher

[Heroic Launcher](https://heroicgameslauncher.com/) را با انتخاب _نصب > بازی > Heroic Launcher_ از منوی Omarchy (`Super + Space`) نصب کنید. Heroic یک اجراکنندهٔ متن‌باز برای بازی‌های GOG و Amazon Prime Gaming است و می‌تواند کتابخانهٔ Epic Games شما را هم اجرا کند.

مانند Lutris، هنگام نصب بازی‌ها می‌تواند کند و ناجور حس شود. به آن زمان بدهید.
