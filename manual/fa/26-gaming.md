# بازی

Omarchy فقط برای _pRoDUcTiVItY_ نیست، برای تفریح هم هست، و چه چیزی از بازی کردن سرگرم‌کننده‌تر است؟ Omarchy با مجموعه‌ای کامل از گزینه‌های بازی عرضه می‌شود — Steam و RetroArch برای بازی‌های بومی و رترو، Epic Games Launcher، Battle.net، Lutris و Heroic برای فروشگاه‌های غیر از Steam، Moonlight برای استریم از رایانه شخصی، Xbox Cloud Gaming + NVIDIA GeForce NOW برای فضای ابری، به‌علاوه Minecraft همیشگی.

به لطف کار شگفت‌انگیز Valve روی [لایه سازگاری Proton](https://en.wikipedia.org/wiki/Proton_(software))، اکنون ده‌ها هزار بازی مدرن قابل بازی روی Linux وجود دارد. اوه، و آیا می‌دانستید که [Steam Deck](https://store.steampowered.com/steamdeck/) واقعاً Arch را اجرا می‌کند!

همه نصب‌کننده‌های بازی در منوی Omarchy (`Super + Space`) زیر _Install > Gaming_ قرار دارند. اگر زمانی خواستید یکی را حذف کنید، از _Remove > Gaming_ استفاده کنید. Epic Games، Minecraft، NVIDIA GeForce NOW، Battle.net، Lutris و Heroic فقط روی ماشین‌های x86 ارائه می‌شوند.

## Steam

با انتخاب _Install > Gaming > Steam_ از منوی Omarchy (`Super + Space`)، [Steam](https://store.steampowered.com/) را نصب کنید.

پس از نصب آن، می‌توانید Steam را با `Super + Space` اجرا کنید.

توجه داشته باشید که Steam ممکن است 10-20 ثانیه طول بکشد تا راه‌اندازی شود و هیچ بازخورد بصری از در حال بارگذاری بودن آن ارائه نخواهد داد.

 ![gaming-steam](images/gaming-steam.webp)

## Epic Games

با انتخاب _Install > Gaming > Epic Games_ از منوی Omarchy (`Super + Space`)، [Epic Games Launcher](https://launcher.epicgames.com/) را نصب کنید. این لانچر بومی Linux متعلق به خود Epic است که هنوز در مرحله پیش‌نمایش قرار دارد و اولین باری که یک بازی Windows به آن نیاز داشته باشد، Proton را خودش راه‌اندازی می‌کند. بازی‌هایی که به ضدتقلب متکی هستند، مانند Fortnite، هنوز روی Linux اجرا نمی‌شوند.

## RetroArch

با انتخاب _Install > Gaming > RetroArch_ از منوی Omarchy (`Super + Space`)، [RetroArch](https://www.retroarch.com/) را نصب کنید. این برنامه با مجموعه کامل هسته‌های libretro عرضه می‌شود، بنابراین همه سیستم‌های کلاسیک پوشش داده شده‌اند.

RetroArch به‌طور کامل با سایه‌زن زیبای CRT Royale از پیش پیکربندی شده است تا آن ظاهر رتروی بی‌نقص را داشته باشید.

برای شروع:

1. فایل‌های BIOS خود را در `~/Games/bios` و ROMهای خود را در `~/Games/roms` قرار دهید.
2. RetroArch را با `Super + Space` اجرا کنید و `retro` را تایپ کنید.
3. پوشه `~/Games/roms` را اسکن کنید و آماده بازی هستید.

همچنین می‌توانید با _Install > Gaming > RetroArch Game Launcher_ برای یک بازی موردعلاقه ورودی مخصوص خودش را در لانچر برنامه‌ها بدهید؛ این به شما امکان می‌دهد یک هسته و یک ROM انتخاب کنید و مستقیماً از `Super + Space` وارد بازی شوید.

 ![gaming-retroarch](images/gaming-retroarch.webp)

## Xbox Cloud Gaming

برنامه وب Xbox Cloud Gaming را با انتخاب _Install > Gaming > Xbox Cloud Gaming_ از منوی Omarchy (`Super + Space`) نصب کنید. این «فقط» یک برنامه وب برای این سرویس است، اما سریع شروع به کار می‌کند و با کیفیت 1080p عالی اجرا می‌شود.

اگر از قبل Xbox Game Pass دارید، این راهی مطمئن برای بازی Fortnite و عناوین دیگری است که نمی‌توانید به صورت بومی روی Linux اجرا کنید.

 ![gaming-xbox-cloud](images/gaming-xbox-cloud.webp)

## NVIDIA GeForce Now

سرویس بازی ابری [NVIDIA GeForce NOW](https://www.nvidia.com/en-us/geforce-now/) را با انتخاب _Install > Gaming > NVIDIA GeForce NOW_ از منوی Omarchy (`Super + Space`) نصب کنید. راه عالی دیگری برای بازی عناوینی که به صورت بومی روی Linux در دسترس نیستند.

 ![gaming-geforce-now](images/gaming-geforce-now.webp)

## Minecraft

با انتخاب _Install > Gaming > Minecraft_ از منوی Omarchy (`Super + Space`)، Minecraft را نصب کنید.

مانند Steam، توجه داشته باشید که پس از ورود یا راه‌اندازی ممکن است مدتی طول بکشد تا صفحه بعدی ظاهر شود و در مدت انتظار هیچ بازخوردی دریافت نخواهید کرد.

 ![gaming-minecraft](images/gaming-minecraft.webp)

## Xbox Controllers

پشتیبانی از کنترلرهای Bluetooth ایکس‌باکس را با انتخاب _Install > Gaming > Xbox Controllers_ از منوی Omarchy (`Super + Space`) نصب کنید. کنترلرها را از طریق Bluetooth (`Super + Ctrl + B`) جفت کنید و در همه بازی‌های شما کار خواهند کرد. اگر فقط کنترلر خود را با کابل USB-C به صورت سیمی متصل می‌کنید، به این نیاز ندارید.

## Moonlight (استریم بازی از یک رایانه شخصی)

کلاینت [Moonlight](https://github.com/moonlight-stream/moonlight-qt) را با انتخاب _Install > Gaming > Moonlight_ از منوی Omarchy (`Super + Space`) نصب کنید و می‌توانید بازی‌ها را از یک رایانه شخصی Windows که [Sunshine](https://app.lizardbyte.dev/Sunshine/) را اجرا می‌کند، استریم کنید.

اگر هم ماشین Omarchy شما و هم رایانه شخصی بازی از راه دور به صورت سیمی متصل باشند، تجربه غیرقابل تشخیص از بازی محلی است. وضوح را تا حد بومی بالا ببرید، نرخ نوسازی را روی 120Hz تنظیم کنید و نرخ بیت را به حداکثر برسانید — این بهترین راه برای بازی شوترهای رقابتی مانند Fortnite روی Linux است.

همچنین می‌توانید با اجرای `omarchy install service sunshine` یک ماشین Omarchy را به میزبان تبدیل کنید؛ این کار Sunshine را نصب می‌کند و پورت‌های استریم Moonlight را برای LAN و Tailscale شما باز می‌کند.

## Battle.net

[Battle.net](https://eu.shop.battle.net/en-us) را با انتخاب _Install > Gaming > Battle.net_ از منوی Omarchy (`Super + Space`) نصب کنید. این به شما عناوینی مانند Diablo، Starcraft و World of Warcraft را به صورت یک نصب مستقل که تحت GE-Proton اجرا می‌شود می‌دهد — نیازی به Steam، Lutris یا Heroic نیست.

 ![gaming-starcraft](images/gaming-starcraft.webp)

## Lutris (بازی‌های Windows)

[Lutris](https://lutris.net/) را با انتخاب _Install > Gaming > Lutris_ از منوی Omarchy (`Super + Space`) نصب کنید. Lutris راهی برای بازی بازی‌های Windows از فروشگاه‌هایی مانند EA و Ubisoft Connect است که نصب‌کننده مخصوص خودشان را در بالا ندارند.

نصب کمی ناپایدار است و گاهی به نظر می‌رسد هیچ اتفاقی نمی‌افتد — فقط صبور باشید، در پس‌زمینه در حال کار است.

## Heroic Launcher

[Heroic Launcher](https://heroicgameslauncher.com/) را با انتخاب _Install > Gaming > Heroic Launcher_ از منوی Omarchy (`Super + Space`) نصب کنید. Heroic یک لانچر متن‌باز برای بازی‌های GOG و Amazon Prime Gaming است و می‌تواند کتابخانه Epic Games شما را نیز اجرا کند.

مانند Lutris، هنگام نصب بازی‌ها ممکن است کند و ناپایدار به نظر برسد. به آن زمان بدهید.
